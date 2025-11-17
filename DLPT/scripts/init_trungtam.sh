#!/bin/bash
sleep 20

/opt/mssql-tools/bin/sqlcmd -S localhost -U sa -P $SA_PASSWORD -i /sql/db_trung_tam.sql
