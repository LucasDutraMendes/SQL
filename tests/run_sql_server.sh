#!/usr/bin/env bash
# Requires Docker. Uses a short-lived, isolated local SQL Server container.
set -euo pipefail
container="adventureworks-test-$$"
password="A!$(openssl rand -hex 18)z9"
backup=$(mktemp)
trap 'docker rm -f "$container" >/dev/null 2>&1 || true; rm -f "$backup"' EXIT
curl -fsSL --retry 3 https://github.com/microsoft/sql-server-samples/releases/download/adventureworks/AdventureWorks2017.bak -o "$backup"
docker run --name "$container" -d -e ACCEPT_EULA=Y -e MSSQL_PID=Developer -e MSSQL_SA_PASSWORD="$password" mcr.microsoft.com/mssql/server:2022-latest >/dev/null
sql() {
  docker exec -i -e SQLCMDPASSWORD="$password" "$container" /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -C -I -b "$@"
}
ready=0
for _ in $(seq 1 90); do
  if sql -Q 'SELECT 1;' >/dev/null 2>&1; then ready=1; break; fi
  sleep 2
done
test "$ready" -eq 1
docker cp "$backup" "$container:/tmp/AdventureWorks2017.bak"
docker exec -u 0 "$container" chmod 644 /tmp/AdventureWorks2017.bak
restore() {
  sql -Q "IF DB_ID(N'AdventureWorks2017') IS NOT NULL ALTER DATABASE AdventureWorks2017 SET SINGLE_USER WITH ROLLBACK IMMEDIATE; RESTORE DATABASE AdventureWorks2017 FROM DISK=N'/tmp/AdventureWorks2017.bak' WITH REPLACE, MOVE N'AdventureWorks2017' TO N'/var/opt/mssql/data/AdventureWorks2017.mdf', MOVE N'AdventureWorks2017_log' TO N'/var/opt/mssql/data/AdventureWorks2017_log.ldf'; ALTER DATABASE AdventureWorks2017 SET MULTI_USER;"
}
restore
sql -d AdventureWorks2017 < tests/sql_server_smoke.sql
failed=0
for module in AdventureWorks2017/*/module_*.sql; do
  echo "Running $module on a clean database"
  restore
  if ! sql -d AdventureWorks2017 < "$module" > /tmp/adventureworks-module.log 2>&1; then
    tail -50 /tmp/adventureworks-module.log
    failed=1
  fi
done
exit "$failed"
