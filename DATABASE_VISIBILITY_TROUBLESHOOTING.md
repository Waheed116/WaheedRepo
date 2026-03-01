# School Management System database not visible in SQL Server

Because you confirmed SQL Server Express credentials, use these exact values:

- **Server/Instance:** `WAHEED\\SQLEXPRESS`
- **Username:** `sa`
- **Password:** `Admin123`
- **Target DB name:** `SchoolManagementSystem`

## 1) Create the database and baseline schema

From this repository, run:

```bash
./scripts/run_sql_express_setup.sh
```

This executes `sql/create_school_management_db.sql` and creates:
- Database: `SchoolManagementSystem`
- Core tables: `Students`, `Teachers`, `Classes`, `Subjects`, `Enrollments`, `ClassSubjects`, `Fees`

## 2) Verify in SSMS

In SSMS, connect to:
- Server name: `WAHEED\\SQLEXPRESS`
- Authentication: `SQL Server Authentication`
- Login: `sa`
- Password: `Admin123`

Then run:

```sql
SELECT @@SERVERNAME AS ServerName;
SELECT name FROM sys.databases ORDER BY name;
```

If needed, right-click **Databases** in Object Explorer and click **Refresh**.

## 3) If database still does not appear

- Ensure the app connection string uses `WAHEED\\SQLEXPRESS` and `Initial Catalog=SchoolManagementSystem`.
- Ensure SQL login `sa` is enabled and SQL Server Authentication mode is enabled.
- Check SQL Server service name is running (`SQL Server (SQLEXPRESS)`).

## 4) Example application connection string

```text
Server=WAHEED\\SQLEXPRESS;Database=SchoolManagementSystem;User Id=sa;Password=Admin123;TrustServerCertificate=True;
```

> Security note: after setup, change `sa` password to a strong secret and update the app config.
