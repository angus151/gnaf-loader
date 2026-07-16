#!/usr/bin/env python

"""
Minimal SQL Server entry point for gnaf-loader.

This script is intentionally separate from the Postgres/PostGIS loader because
the existing SQL pipeline is Postgres-specific. It provides a local MSSQL
execution path for SQL Server compatible scripts in mssql-scripts/.
"""

import argparse
import os
import shutil
import subprocess
import sys
from collections import OrderedDict
from datetime import datetime
from pathlib import Path


def list_available_scripts(script_dir):
    return sorted([f for f in os.listdir(script_dir) if f.lower().endswith(".sql")])


PIPELINE_PARTS = OrderedDict([
    (
        "part1",
        [
            "01-02-create-schemas.sql",
        ],
    ),
    (
        "part2",
        [
            "01-01-drop-tables.sql",
            "01-03-raw-gnaf-create-tables.sql",
            "01-04-raw-gnaf-fix-missing-geocodes.sql",
            "01-05-raw-gnaf-create-indexes.sql",
        ],
    ),
    (
        "part3",
        [
            "02-01-drop-admin-bdy-views.sql",
            "02-02a-prep-admin-bdys-tables.sql",
            "02-02c-prep-census-2016-bdys-tables.sql",
            "02-02d-prep-census-2021-bdys-tables.sql",
            "02-03-create-admin-bdy-analysis-tables_template.sql",
        ],
    ),
    (
        "part4",
        [
            "03-01-reference-create-tables.sql",
            "03-02-reference-populate-localities.sql",
            "03-03-reference-populate-locality-aliases.sql",
            "03-04-reference-populate-locality-neighbours.sql",
            "03-05-reference-populate-streets.sql",
            "03-06-reference-populate-street-aliases.sql",
            "03-07-reference-populate-addresses-1.sql",
            "03-08-reference-populate-address-alias-lookup.sql",
            "03-09-reference-populate-address-secondary-lookup.sql",
            "03-10-reference-split-melbourne.sql",
            "03-11-reference-finalise-localities.sql",
            "03-12-reference-populate-addresses-2.sql",
            "03-13-reference-derived-postcode-bdys.sql",
            "03-13a-create-postcode-analysis-table.sql",
            "03-14-reference-create-indexes.sql",
        ],
    ),
    (
        "part5",
        [
            "04-01a-bdy-tag-create-table-template.sql",
            "04-01b-bdy-tag-template.sql",
            "04-06-bdy-tags-for-alias-addresses.sql",
            "04-07-create-bdy-tag-view.sql",
        ],
    ),
    (
        "part6",
        [
            "xx_qa_table_counts.sql",
        ],
    ),
])

DEFAULT_STATES = ["ACT", "NSW", "NT", "OT", "QLD", "SA", "TAS", "VIC", "WA"]
PIPELINE_PART_CHOICES = list(PIPELINE_PARTS.keys())


def parse_args():
    parser = argparse.ArgumentParser(
        description="Run SQL Server compatible gnaf-loader scripts against a local MSSQL instance."
    )

    parser.add_argument("--host", default=os.getenv("MSSQL_HOST", ".\\"), help="SQL Server host")
    parser.add_argument("--port", default=os.getenv("MSSQL_PORT"), help="Optional SQL Server TCP port")
    parser.add_argument(
        "--instance",
        default=os.getenv("MSSQL_INSTANCE"),
        help="Optional SQL Server instance name (for example, SQLEXPRESS)",
    )
    parser.add_argument("--db", default=os.getenv("MSSQL_DB", "geoscape"), help="SQL Server database")
    parser.add_argument(
        "--sqlcmd-path",
        default=os.getenv("SQLCMD_PATH", "sqlcmd"),
        help="Path to sqlcmd executable (defaults to sqlcmd on PATH)",
    )
    parser.add_argument(
        "--trust-server-certificate",
        action="store_true",
        help="Set TrustServerCertificate=yes in the ODBC connection string",
    )
    parser.add_argument(
        "--scripts",
        nargs="+",
        default=None,
        help="Script file names in mssql-scripts/ to execute in order (overrides pipeline mode)",
    )
    parser.add_argument(
        "--step",
        choices=PIPELINE_PART_CHOICES,
        help="Run one pipeline part only (part1..part6) and exit",
    )
    parser.add_argument(
        "--raw-fk",
        action="store_true",
        help="Include raw primary/foreign key step (01-06) in pipeline mode",
    )
    parser.add_argument(
        "--no-boundary-tag",
        action="store_true",
        help="Skip boundary tagging step (part5) in pipeline mode",
    )
    parser.add_argument(
        "--skip-qa",
        action="store_true",
        help="Skip QA count step (part6) in pipeline mode",
    )
    parser.add_argument(
        "--list-scripts",
        action="store_true",
        help="List available scripts in mssql-scripts and exit",
    )
    parser.add_argument(
        "--import-raw",
        action="store_true",
        help="Import raw GNAF/admin source files into SQL Server before running pipeline scripts",
    )
    parser.add_argument(
        "--import-only",
        action="store_true",
        help="Run raw import phase only, then exit",
    )
    parser.add_argument(
        "--skip-to-admin-import",
        action="store_true",
        help="Skip the entire GNAF import phase (schema/drop/create/fix/index/fk) and jump to admin boundary import",
    )
    parser.add_argument(
        "--gnaf-tables-path",
        default=os.getenv("GNAF_TABLES_PATH"),
        help="Path to source GNAF PSV files",
    )
    parser.add_argument(
        "--admin-bdys-path",
        default=os.getenv("ADMIN_BDYS_PATH"),
        help="Path to source admin boundary Shapefiles/DBFs",
    )
    parser.add_argument(
        "--local-server-dir",
        default=os.getenv("LOCAL_SERVER_DIR"),
        help="Local SQL Server path matching --gnaf-tables-path (if SQL Server cannot read source path directly)",
    )
    parser.add_argument(
        "--ogr2ogr-path",
        default=os.getenv("OGR2OGR_PATH", "ogr2ogr"),
        help="Path to ogr2ogr executable for admin boundary import",
    )
    parser.add_argument(
        "--states",
        nargs="+",
        choices=DEFAULT_STATES,
        default=DEFAULT_STATES,
        help="State list used when discovering raw source files",
    )

    return parser.parse_args()


def run_script_with_sqlcmd(sqlcmd_path, server, db_name, trust_server_certificate, script_path):
    cmd = [
        sqlcmd_path,
        "-S",
        server,
        "-d",
        db_name,
        "-E",
        "-b",
        "-i",
        script_path,
    ]

    if trust_server_certificate:
        cmd.append("-C")

    try:
        result = subprocess.run(cmd, capture_output=True, text=True, check=False)
    except FileNotFoundError:
        return 1, "", (
            f"sqlcmd was not found: {sqlcmd_path}\n"
            "Install SQL Server command line tools, or provide --sqlcmd-path with the full executable path."
        )

    return result.returncode, result.stdout, result.stderr


def run_query_with_sqlcmd(sqlcmd_path, server, db_name, trust_server_certificate, query_text):
    cmd = [
        sqlcmd_path,
        "-S",
        server,
        "-d",
        db_name,
        "-E",
        "-b",
        "-Q",
        query_text,
    ]

    if trust_server_certificate:
        cmd.append("-C")

    try:
        result = subprocess.run(cmd, capture_output=True, text=True, check=False)
    except FileNotFoundError:
        return 1, "", (
            f"sqlcmd was not found: {sqlcmd_path}\n"
            "Install SQL Server command line tools, or provide --sqlcmd-path with the full executable path."
        )
    return result.returncode, result.stdout, result.stderr


def sql_literal(text):
    return text.replace("'", "''")


def table_exists(sqlcmd_path, server, db_name, trust_server_certificate, qualified_table_name):
    query = (
        "SET NOCOUNT ON; "
        f"IF OBJECT_ID('{qualified_table_name}', 'U') IS NULL "
        "BEGIN RAISERROR('MISSING_TABLE', 16, 1); END"
    )
    code, _, _ = run_query_with_sqlcmd(sqlcmd_path, server, db_name, trust_server_certificate, query)
    return code == 0


def collect_gnaf_psv_files(gnaf_tables_path, states):
    if not gnaf_tables_path:
        return []

    roots = []
    for prefix in ["authority_code"] + [s.lower() for s in states]:
        roots.append(prefix)

    matches = []
    for root, _, files in os.walk(gnaf_tables_path):
        for file_name in files:
            lower = file_name.lower()
            if not lower.endswith(".psv"):
                continue

            for prefix in roots:
                prefix_with_sep = f"{prefix}_"
                if lower.startswith(prefix_with_sep):
                    table_name = lower.replace(prefix_with_sep, "", 1).replace("_psv", "").replace(".psv", "")
                    matches.append((prefix, table_name, os.path.join(root, file_name)))
                    break

    matches.sort(key=lambda item: item[2].lower())
    return matches


def map_to_server_visible_path(source_file_path, source_root, server_root_override):
    source_resolved = Path(source_file_path).resolve()
    root_resolved = Path(source_root).resolve()

    try:
        rel = source_resolved.relative_to(root_resolved)
    except ValueError:
        return str(source_resolved)

    if server_root_override:
        return str(Path(server_root_override).joinpath(rel))

    return str(source_resolved)


def import_raw_gnaf_with_bulk_insert(args, server):
    if not args.gnaf_tables_path:
        print("Skipping raw GNAF import (no --gnaf-tables-path provided).")
        return 0

    gnaf_tables_path = os.path.abspath(args.gnaf_tables_path)
    if not os.path.isdir(gnaf_tables_path):
        print(f"Raw GNAF path does not exist: {gnaf_tables_path}")
        return 1

    psv_files = collect_gnaf_psv_files(gnaf_tables_path, args.states)
    if not psv_files:
        print("No raw GNAF PSV files found for selected states.")
        return 1

    print(f"Discovered {len(psv_files)} raw GNAF PSV files.")

    loaded_count = 0
    skipped_count = 0

    for _, table_name, source_file in psv_files:
        qualified_table = f"raw_gnaf.{table_name}"

        if not table_exists(
            args.sqlcmd_path,
            server,
            args.db,
            args.trust_server_certificate,
            qualified_table,
        ):
            skipped_count += 1
            print(f"Skipping {source_file} (target table missing: {qualified_table})")
            continue

        server_visible_path = map_to_server_visible_path(source_file, gnaf_tables_path, args.local_server_dir)
        server_visible_path = server_visible_path.replace("/", "\\")

        query = (
            "SET NOCOUNT ON; "
            f"BULK INSERT {qualified_table} "
            f"FROM '{sql_literal(server_visible_path)}' "
            "WITH ("
            "FIRSTROW = 2, "
            "FIELDTERMINATOR = '|', "
            "ROWTERMINATOR = '0x0d0a', "
            "TABLOCK, "
            "CODEPAGE = '65001'"
            ");"
        )

        code, stdout, stderr = run_query_with_sqlcmd(
            args.sqlcmd_path,
            server,
            args.db,
            args.trust_server_certificate,
            query,
        )

        if code != 0:
            print(f"BULK INSERT failed for {source_file}")
            if stdout.strip():
                print(stdout)
            if stderr.strip():
                print(stderr)
            return 1

        loaded_count += 1

    print(f"Raw GNAF import complete. Loaded: {loaded_count}, skipped: {skipped_count}")
    return 0


def run_part4_reference_tables(args, server, script_dir, available_scripts):
    print("")
    start_time = datetime.now()
    print(f"Part 4 of 6 : Start create reference tables : {start_time}")

    scripts_to_run = build_pipeline_scripts(args, available_scripts, start_part="part4", end_part="part4")
    code = run_scripts_in_order(args, server, script_dir, scripts_to_run)
    if code != 0:
        return code

    print(f"Part 4 of 6 : Reference tables created! : {datetime.now() - start_time}")
    return 0


def run_part5_boundary_tagging(args, server, script_dir, available_scripts):
    print("")

    if args.no_boundary_tag:
        print("Part 5 of 6 : Addresses NOT boundary tagged")
        return 0

    start_time = datetime.now()
    print(f"Part 5 of 6 : Start boundary tagging addresses : {start_time}")

    scripts_to_run = build_pipeline_scripts(args, available_scripts, start_part="part5", end_part="part5")
    code = run_scripts_in_order(args, server, script_dir, scripts_to_run)
    if code != 0:
        return code

    print(f"Part 5 of 6 : Addresses boundary tagged : {datetime.now() - start_time}")
    return 0


def run_part6_qa(args, server, script_dir, available_scripts):
    print("")

    if args.skip_qa:
        print("Part 6 of 6 : QA row counts NOT run")
        return 0

    start_time = datetime.now()
    print(f"Part 6 of 6 : Start row counts : {start_time}")

    scripts_to_run = build_pipeline_scripts(args, available_scripts, start_part="part6", end_part="part6")
    code = run_scripts_in_order(args, server, script_dir, scripts_to_run)
    if code != 0:
        return code

    print(f"Part 6 of 6 : Got row counts : {datetime.now() - start_time}")
    return 0


def collect_admin_boundary_files(admin_bdys_path, states):
    if not admin_bdys_path:
        return []

    state_prefixes = [s.lower() for s in states] + ["authority_code"]
    create_list = []
    append_list = []
    seen_tables = set()

    for root, _, files in os.walk(admin_bdys_path):
        for file_name in files:
            lower = file_name.lower()
            matched_state = None

            for state in state_prefixes:
                if lower.startswith(f"{state}_"):
                    matched_state = state
                    break

            if matched_state is None:
                continue

            is_shp = lower.endswith(".shp")
            is_dbf = lower.endswith(".dbf") and not lower.endswith("_polygon_shp.dbf") and not lower.endswith("_point_shp.dbf")
            if not (is_shp or is_dbf):
                continue

            if "town points" in os.path.join(root, file_name).lower() and lower.endswith("_locality_shp.dbf"):
                continue

            table_name = (
                lower.replace(f"{matched_state}_", "aus_", 1)
                .replace(".dbf", "")
                .replace(".shp", "")
                .replace("_shp", "")
            )

            file_info = {
                "file_path": os.path.join(root, file_name),
                "table_name": table_name,
                "overwrite": table_name not in seen_tables,
            }

            if file_info["overwrite"]:
                seen_tables.add(table_name)
                create_list.append(file_info)
            else:
                append_list.append(file_info)

    create_list.sort(key=lambda item: item["file_path"].lower())
    append_list.sort(key=lambda item: item["file_path"].lower())
    return create_list + append_list


def resolve_ogr2ogr_executable(ogr2ogr_path):
    if not ogr2ogr_path:
        return None

    candidate = os.path.abspath(ogr2ogr_path)

    if os.path.isdir(candidate):
        for name in ["ogr2ogr.exe", "ogr2ogr.cmd", "ogr2ogr.bat", "ogr2ogr"]:
            exe_path = os.path.join(candidate, name)
            if os.path.isfile(exe_path):
                return exe_path
        return None

    if os.path.isfile(candidate):
        return candidate

    # Treat as command name or PATH-resolvable executable.
    resolved = shutil.which(ogr2ogr_path)
    return resolved


def prepend_path_entries(existing_path, entries):
    current_entries = [p for p in existing_path.split(os.pathsep) if p] if existing_path else []
    normalized_current = {os.path.normcase(os.path.abspath(p)): p for p in current_entries}

    ordered = []
    seen = set()

    for entry in entries:
        if not entry:
            continue
        if not os.path.isdir(entry):
            continue
        norm = os.path.normcase(os.path.abspath(entry))
        if norm in seen:
            continue
        seen.add(norm)
        ordered.append(entry)

    for entry in current_entries:
        norm = os.path.normcase(os.path.abspath(entry))
        if norm in seen:
            continue
        seen.add(norm)
        ordered.append(entry)

    return os.pathsep.join(ordered)


def build_ogr2ogr_env(ogr2ogr_executable):
    env = os.environ.copy()

    exe_dir = os.path.dirname(os.path.abspath(ogr2ogr_executable))
    gdal_root = os.path.dirname(exe_dir) if os.path.basename(exe_dir).lower() == "apps" else exe_dir
    parent_of_gdal_root = os.path.dirname(gdal_root)

    env["PATH"] = prepend_path_entries(
        env.get("PATH", ""),
        [
            exe_dir,
            gdal_root,
            parent_of_gdal_root,
        ],
    )

    driver_dirs = [
        os.path.join(gdal_root, "plugins"),
        os.path.join(gdal_root, "plugins-optional"),
        os.path.join(gdal_root, "plugins-external"),
    ]
    existing_driver_dirs = [d for d in driver_dirs if os.path.isdir(d)]
    if existing_driver_dirs:
        env["GDAL_DRIVER_PATH"] = os.pathsep.join(existing_driver_dirs)

    data_candidates = [
        os.path.join(gdal_root, "data"),
        os.path.join(parent_of_gdal_root, "data"),
        os.path.join(parent_of_gdal_root, "share", "gdal"),
    ]
    if not env.get("GDAL_DATA"):
        for candidate in data_candidates:
            if os.path.isdir(candidate):
                env["GDAL_DATA"] = candidate
                break

    proj_candidates = [
        os.path.join(parent_of_gdal_root, "share", "proj"),
        os.path.join(parent_of_gdal_root, "proj"),
        os.path.join(gdal_root, "proj"),
    ]
    if not env.get("PROJ_LIB"):
        for candidate in proj_candidates:
            if os.path.isfile(os.path.join(candidate, "proj.db")):
                env["PROJ_LIB"] = candidate
                break

    return env


def import_raw_admin_boundaries_with_ogr2ogr(args, server):
    if not args.admin_bdys_path:
        print("Skipping raw admin boundary import (no --admin-bdys-path provided).")
        return 0

    admin_bdys_path = os.path.abspath(args.admin_bdys_path)
    if not os.path.isdir(admin_bdys_path):
        print(f"Raw admin boundary path does not exist: {admin_bdys_path}")
        return 1

    files_to_import = collect_admin_boundary_files(admin_bdys_path, args.states)
    if not files_to_import:
        print("No admin boundary Shapefile/DBF files found for selected states.")
        return 1

    ogr2ogr_executable = resolve_ogr2ogr_executable(args.ogr2ogr_path)
    if not ogr2ogr_executable:
        print(f"Could not find ogr2ogr from: {args.ogr2ogr_path}")
        print("Provide --ogr2ogr-path as either the ogr2ogr executable path or a folder containing ogr2ogr.exe.")
        return 1

    conn = f"MSSQL:server={server};database={args.db};trusted_connection=yes"
    ogr_env = build_ogr2ogr_env(ogr2ogr_executable)

    print(f"Discovered {len(files_to_import)} admin boundary files.")
    print(f"Using ogr2ogr at: {ogr2ogr_executable}")

    probe = subprocess.run(
        [ogr2ogr_executable, "--version"],
        capture_output=True,
        text=True,
        check=False,
        env=ogr_env,
    )
    if probe.returncode != 0:
        print("ogr2ogr preflight failed before import started.")
        if probe.stdout.strip():
            print(probe.stdout)
        if probe.stderr.strip():
            print(probe.stderr)
        if not probe.stdout.strip() and not probe.stderr.strip():
            print("No output from ogr2ogr preflight; GDAL runtime dependencies may be missing from PATH.")
        return 1

    for item in files_to_import:
        file_path = item["file_path"]
        table_name = item["table_name"]
        overwrite_or_append = "-overwrite" if item["overwrite"] else "-append"

        cmd = [
            ogr2ogr_executable,
            "-f",
            "MSSQLSpatial",
            conn,
            file_path,
            "-nln",
            table_name,
            "-lco",
            "SCHEMA=raw_admin_bdys",
            overwrite_or_append,
            "-skipfailures",
        ]

        try:
            result = subprocess.run(cmd, capture_output=True, text=True, check=False, env=ogr_env)
        except FileNotFoundError:
            print(f"ogr2ogr was not found: {ogr2ogr_executable}")
            print("Install GDAL/ogr2ogr or provide --ogr2ogr-path with the full executable path.")
            return 1
        except PermissionError:
            print(f"Permission denied while launching ogr2ogr: {ogr2ogr_executable}")
            print("If --ogr2ogr-path is a directory, pass the exact ogr2ogr.exe path or a folder containing it.")
            return 1

        if result.returncode != 0:
            print(f"ogr2ogr failed for {file_path}")
            if result.stdout.strip():
                print(result.stdout)
            if result.stderr.strip():
                print(result.stderr)
            if not result.stdout.strip() and not result.stderr.strip():
                print("ogr2ogr returned a non-zero exit code with no output.")
                print("Check GDAL build supports MSSQLSpatial and that SQL Server spatial types are enabled.")
            return 1

    print("Raw admin boundary import complete.")
    return 0


def run_named_script(args, server, script_dir, script_name):
    script_path = os.path.join(script_dir, script_name)
    if not os.path.isfile(script_path):
        print(f"Required MSSQL script is missing: {script_name}")
        return 1

    print(f"Running {script_name}...")
    exit_code, stdout, stderr = run_script_with_sqlcmd(
        args.sqlcmd_path,
        server,
        args.db,
        args.trust_server_certificate,
        script_path,
    )

    if stdout.strip():
        print(stdout)
    if stderr.strip():
        print(stderr)
    if exit_code != 0:
        print(f"sqlcmd failed on {script_name} with exit code {exit_code}")

    return exit_code


def run_raw_import_phase(args, server, script_dir, available_scripts):
    print("Raw import phase enabled.")

    if args.skip_to_admin_import:
        print("Skipping full raw GNAF phase (--skip-to-admin-import).")
        code = import_raw_admin_boundaries_with_ogr2ogr(args, server)
        if code != 0:
            return code
    else:
        # Ensure schemas and raw GNAF tables exist.
        for script_name in [
            "01-02-create-schemas.sql",
            "01-01-drop-tables.sql",
            "01-03-raw-gnaf-create-tables.sql",
        ]:
            code = run_named_script(args, server, script_dir, script_name)
            if code != 0:
                return code

        code = import_raw_gnaf_with_bulk_insert(args, server)
        if code != 0:
            return code

    if not args.skip_to_admin_import:
        # Keep parity with the Postgres flow by fixing geocodes and indexing after GNAF load.
        for script_name in [
            "01-04-raw-gnaf-fix-missing-geocodes.sql",
            "01-05-raw-gnaf-create-indexes.sql",
        ]:
            code = run_named_script(args, server, script_dir, script_name)
            if code != 0:
                return code

        if args.raw_fk:
            code = run_named_script(args, server, script_dir, "01-06-raw-gnaf-create-primary-foreign-keys.sql")
            if code != 0:
                return code

    if not args.skip_to_admin_import:
        code = import_raw_admin_boundaries_with_ogr2ogr(args, server)
        if code != 0:
            return code

    if not args.import_only:
        print("")
        part3_start = datetime.now()
        print(f"Part 3 of 6 : Start raw admin boundary prep : {part3_start}")

        part3_scripts = build_pipeline_scripts(args, available_scripts, start_part="part3", end_part="part3")
        code = run_scripts_in_order(args, server, script_dir, part3_scripts)
        if code != 0:
            return code

        print(f"Part 3 of 6 : Raw admin boundaries loaded! : {datetime.now() - part3_start}")

        code = run_part4_reference_tables(args, server, script_dir, available_scripts)
        if code != 0:
            return code

        code = run_part5_boundary_tagging(args, server, script_dir, available_scripts)
        if code != 0:
            return code

        code = run_part6_qa(args, server, script_dir, available_scripts)
        if code != 0:
            return code

        return 0

    return 0


def build_pipeline_scripts(args, available_scripts, start_part=None, end_part=None):
    scripts = []
    start_collecting = start_part is None

    for part, part_scripts in PIPELINE_PARTS.items():
        if part == start_part:
            start_collecting = True

        if not start_collecting:
            continue

        if part == "part5" and args.no_boundary_tag:
            continue
        if part == "part6" and args.skip_qa:
            continue
        scripts.extend(part_scripts)

        if end_part is not None and part == end_part:
            break

    if args.raw_fk:
        scripts.append("01-06-raw-gnaf-create-primary-foreign-keys.sql")

    # Keep only scripts that actually exist in the workspace.
    existing = set(available_scripts)
    return [s for s in scripts if s in existing]


def run_scripts_in_order(args, server, script_dir, scripts_to_run):
    missing = [name for name in scripts_to_run if not os.path.isfile(os.path.join(script_dir, name))]
    if missing:
        print(f"Missing MSSQL script files: {', '.join(missing)}")
        return 1

    for script_name in scripts_to_run:
        code = run_named_script(args, server, script_dir, script_name)
        if code != 0:
            return code

    return 0


def check_required_raw_tables(sqlcmd_path, server, db_name, trust_server_certificate):
    # These tables are required for the migrated admin/reference steps.
    required = [
        "raw_admin_bdys.aus_localities",
        "raw_admin_bdys.aus_state",
        "raw_admin_bdys.aus_state_polygon",
        "raw_admin_bdys.aus_comm_electoral",
        "raw_admin_bdys.aus_comm_electoral_polygon",
        "raw_gnaf.address_detail",
        "raw_gnaf.locality",
        "raw_gnaf.street_locality",
    ]

    missing = []
    for table_name in required:
        schema_name, object_name = table_name.split(".", 1)
        q = (
            "SET NOCOUNT ON; "
            f"IF OBJECT_ID('{schema_name}.{object_name}', 'U') IS NULL "
            "BEGIN RAISERROR('MISSING', 16, 1); END"
        )
        code, _, _ = run_query_with_sqlcmd(sqlcmd_path, server, db_name, trust_server_certificate, q)
        if code != 0:
            missing.append(table_name)

    return missing


def list_tables_in_schema(sqlcmd_path, server, db_name, trust_server_certificate, schema_name):
    query = (
        "SET NOCOUNT ON; "
        "SELECT TABLE_NAME "
        "FROM INFORMATION_SCHEMA.TABLES "
        f"WHERE TABLE_SCHEMA = '{sql_literal(schema_name)}' "
        "AND TABLE_TYPE = 'BASE TABLE' "
        "ORDER BY TABLE_NAME;"
    )

    code, stdout, _ = run_query_with_sqlcmd(sqlcmd_path, server, db_name, trust_server_certificate, query)
    if code != 0:
        return []

    tables = []
    for line in stdout.splitlines():
        candidate = line.strip()
        if not candidate:
            continue
        if candidate.upper() == "TABLE_NAME":
            continue
        if set(candidate) == {"-"}:
            continue
        if candidate.endswith("rows affected)"):
            continue
        tables.append(candidate)

    return tables


def main():
    args = parse_args()

    base_dir = os.path.dirname(os.path.realpath(__file__))
    script_dir = os.path.join(base_dir, "mssql-scripts")

    available_scripts = list_available_scripts(script_dir)

    if args.list_scripts:
        for name in available_scripts:
            print(name)
        return 0

    if args.instance:
        server = f"{args.host}\\{args.instance}"
    else:
        if args.port:
            server = f"{args.host},{args.port}"
        else:
            server = f"{args.host}"

    print(f"Using sqlcmd at: {args.sqlcmd_path}")
    print(f"Target SQL Server: {server}; database: {args.db}")

    if args.import_only and not args.import_raw:
        print("--import-only requires --import-raw")
        return 1

    if args.skip_to_admin_import and not args.import_raw:
        print("--skip-to-admin-import requires --import-raw")
        return 1

    if args.import_raw and not args.gnaf_tables_path and not args.admin_bdys_path:
        print("--import-raw requires at least one source path: --gnaf-tables-path and/or --admin-bdys-path")
        return 1

    if args.step and args.scripts:
        print("--step cannot be combined with --scripts")
        return 1

    if args.step and args.import_raw:
        print("--step cannot be combined with --import-raw")
        return 1

    if args.step:
        print(f"Single-step mode enabled: {args.step}")

        if args.step in {"part3", "part4", "part5", "part6"}:
            required_missing = check_required_raw_tables(
                args.sqlcmd_path,
                server,
                args.db,
                args.trust_server_certificate,
            )
            if required_missing:
                print("Required raw tables are missing for migrated steps:")
                for table_name in required_missing:
                    print(f"  - {table_name}")

                detected_admin_tables = list_tables_in_schema(
                    args.sqlcmd_path,
                    server,
                    args.db,
                    args.trust_server_certificate,
                    "raw_admin_bdys",
                )
                if detected_admin_tables:
                    print("Detected raw_admin_bdys tables:")
                    for table_name in detected_admin_tables:
                        print(f"  - raw_admin_bdys.{table_name}")

                print("Load raw GNAF and raw admin boundary source tables first, then rerun this step.")
                print("If these tables remain missing after import, your admin boundary source package likely does not include the required STATE/LOCALITY layers.")
                return 1

        if args.step == "part4":
            code = run_part4_reference_tables(args, server, script_dir, available_scripts)
        elif args.step == "part5":
            code = run_part5_boundary_tagging(args, server, script_dir, available_scripts)
        elif args.step == "part6":
            code = run_part6_qa(args, server, script_dir, available_scripts)
        else:
            scripts_to_run = build_pipeline_scripts(args, available_scripts, start_part=args.step, end_part=args.step)
            code = run_scripts_in_order(args, server, script_dir, scripts_to_run)

        if code != 0:
            return code

        print("Completed MSSQL script execution.")
        return 0

    if args.import_raw:
        code = run_raw_import_phase(args, server, script_dir, available_scripts)
        if code != 0:
            return code
        if args.import_only:
            print("Raw import phase completed.")
            return 0
        if not args.scripts:
            print("Completed MSSQL script execution.")
            return 0

    if args.scripts:
        scripts_to_run = args.scripts
    else:
        scripts_to_run = build_pipeline_scripts(args, available_scripts)

    if not args.scripts:
        print("Pipeline mode enabled (mirrors load-gnaf.py parts 1-6 where possible).")
        if args.import_raw:
            print("Raw import already executed in this run; pipeline will continue from part3.")
        print(f"Planned script count: {len(scripts_to_run)}")

        required_missing = check_required_raw_tables(
            args.sqlcmd_path,
            server,
            args.db,
            args.trust_server_certificate,
        )

        if required_missing:
            print("Required raw tables are missing for migrated steps:")
            for table_name in required_missing:
                print(f"  - {table_name}")

            detected_admin_tables = list_tables_in_schema(
                args.sqlcmd_path,
                server,
                args.db,
                args.trust_server_certificate,
                "raw_admin_bdys",
            )
            if detected_admin_tables:
                print("Detected raw_admin_bdys tables:")
                for table_name in detected_admin_tables:
                    print(f"  - raw_admin_bdys.{table_name}")

            print("Load raw GNAF and raw admin boundary source tables first, then rerun pipeline mode.")
            print("If these tables remain missing after import, your admin boundary source package likely does not include the required STATE/LOCALITY layers.")
            print("Alternatively, run selected scripts with --scripts to execute only available steps.")
            return 1

    code = run_scripts_in_order(args, server, script_dir, scripts_to_run)
    if code != 0:
        return code

    print("Completed MSSQL script execution.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
