#!/bin/bash

# Define variables
DB_USER="root"
DB_PASS="saishree_07" # Update if your local MySQL root password is different
SQL_FILE="crms_schema.sql"

# Check if MySQL is installed
if ! command -v mysql &> /dev/null; then
    echo "MySQL is not installed or not in your PATH. Please install MySQL and try again."
    exit 1
fi

echo "Initializing database from $SQL_FILE..."

# Execute the SQL file
mysql -u "$DB_USER" -p"$DB_PASS" < "$SQL_FILE"

# Check the exit status
if [ $? -eq 0 ]; then
    echo "Database initialized successfully!"
else
    echo "Error: Failed to initialize database. Check your credentials in this script and ensure MySQL is running."
fi
