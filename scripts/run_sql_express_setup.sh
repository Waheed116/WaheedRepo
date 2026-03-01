#!/usr/bin/env bash
set -euo pipefail

# Uses credentials provided by the user.
SERVER="WAHEED\\SQLEXPRESS"
USER="sa"
PASSWORD="Admin123"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SQL_FILE="$SCRIPT_DIR/../sql/create_school_management_db.sql"

if ! command -v sqlcmd >/dev/null 2>&1; then
  echo "sqlcmd not found. Install SQL Server command line tools, then run again." >&2
  exit 1
fi

sqlcmd -S "$SERVER" -U "$USER" -P "$PASSWORD" -i "$SQL_FILE"
echo "Done. Created/updated SchoolManagementSystem on $SERVER"
