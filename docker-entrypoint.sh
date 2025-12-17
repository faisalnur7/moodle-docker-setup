#!/bin/bash
set -e

echo "Waiting for MySQL to be ready..."

# Wait for MySQL to be ready
until mysql -h"$MOODLE_DATABASE_HOST" -u"$MOODLE_DATABASE_USER" -p"$MOODLE_DATABASE_PASSWORD" -e "SELECT 1" >/dev/null 2>&1; do
  echo "MySQL is unavailable - sleeping"
  sleep 2
done

echo "MySQL is up - checking database..."

# Check if database exists and has tables
TABLE_COUNT=$(mysql -h"$MOODLE_DATABASE_HOST" -u"$MOODLE_DATABASE_USER" -p"$MOODLE_DATABASE_PASSWORD" "$MOODLE_DATABASE_NAME" -se "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = '$MOODLE_DATABASE_NAME';")

if [ "$TABLE_COUNT" -eq "0" ]; then
    echo "Database is empty. Moodle needs to be installed via web interface."
fi

echo "Starting cron..."
cron

echo "Starting Apache..."
exec "$@"
```

Make sure your project structure looks like this:
```
your-project/
├── docker-compose.yml
├── Dockerfile
├── docker-entrypoint.sh    ← Create this file
├── apache-config.conf
└── moodle/ 
    └── (your moodle files)