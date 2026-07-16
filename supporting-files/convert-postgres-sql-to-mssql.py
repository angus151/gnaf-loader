#!/usr/bin/env python

"""
Best-effort converter from postgres-scripts/*.sql to mssql-scripts/*.sql.

The generated SQL is intended as a migration baseline for SQL Server, not as a
drop-in guarantee for all spatial/PostGIS logic.
"""

import os
import re
from pathlib import Path


def transform_sql(sql):
    out = sql

    # Basic compatibility transforms.
    out = out.replace("\r\n", "\n")
    out = re.sub(r"\bSERIAL\b", "INT IDENTITY(1,1)", out, flags=re.IGNORECASE)
    out = re.sub(r"\bBIGSERIAL\b", "BIGINT IDENTITY(1,1)", out, flags=re.IGNORECASE)
    out = re.sub(r"\bNOW\s*\(\s*\)", "GETDATE()", out, flags=re.IGNORECASE)
    out = re.sub(r"::\s*[a-zA-Z_][a-zA-Z0-9_]*(\[\])?", "", out)
    out = re.sub(r"\bVACUUM\b[^;]*;", "-- VACUUM removed for SQL Server;", out, flags=re.IGNORECASE)
    out = re.sub(r"\bANALYZE\b[^;]*;", "-- ANALYZE removed for SQL Server;", out, flags=re.IGNORECASE)
    out = re.sub(r"\bUSING\s+btree\s*", "", out, flags=re.IGNORECASE)
    out = re.sub(r"\bUSING\s+gist\s*", "", out, flags=re.IGNORECASE)
    out = re.sub(r"\bUSING\s+gin\s*", "", out, flags=re.IGNORECASE)
    out = re.sub(r"\)\s*WITH\s*\(\s*OIDS\s*=\s*FALSE\s*\)", ")", out, flags=re.IGNORECASE)
    out = re.sub(r"\bALTER\s+TABLE\s+([^;]+?)\s+OWNER\s+TO\s+[^;]+;", r"-- OWNER clause removed for SQL Server: ALTER TABLE \1", out, flags=re.IGNORECASE)
    out = re.sub(r"\bCREATE\s+EXTENSION\b[^;]*;", "-- CREATE EXTENSION removed for SQL Server;", out, flags=re.IGNORECASE)
    out = re.sub(r"\bSET\s+search_path\s*=\s*[^;]+;", "-- search_path removed for SQL Server;", out, flags=re.IGNORECASE)
    out = re.sub(r"\s+CASCADE\s*;", ";", out, flags=re.IGNORECASE)

    # PostgreSQL regex operators, unsupported in T-SQL.
    out = out.replace(" ~ ", " LIKE ")
    out = out.replace(" !~ ", " NOT LIKE ")

    # Ensure GO separators survive if already present in source.
    out = re.sub(r"(?im)^\s*go\s*$", "GO", out)

    header = (
        "/*\n"
        "  AUTO-GENERATED from postgres-scripts (best effort).\n"
        "  Review required, especially for PostGIS spatial functions and operators.\n"
        "*/\n\n"
    )

    return header + out


def main():
    repo_root = Path(__file__).resolve().parent.parent
    src_dir = repo_root / "postgres-scripts"
    dst_dir = repo_root / "mssql-scripts"
    dst_dir.mkdir(parents=True, exist_ok=True)

    source_files = sorted(src_dir.glob("*.sql"))
    if not source_files:
        print("No source .sql files found in postgres-scripts")
        return

    for src in source_files:
        dst = dst_dir / src.name
        transformed = transform_sql(src.read_text(encoding="utf-8"))
        dst.write_text(transformed, encoding="utf-8")
        print(f"Converted {src.name} -> {dst.name}")

    print(f"Done. Converted {len(source_files)} file(s) to {dst_dir}")


if __name__ == "__main__":
    main()
