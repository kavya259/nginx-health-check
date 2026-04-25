#!/bin/bash
set -e
echo "Checking nginx service..."
if systemctl is-active --quiet nginx; then
  echo "OK: nginx is running"
else
  echo "ERROR: nginx is not running"
  exit 1
fi

echo "Checking localhost response..."
status_code=$(curl -o /dev/null -s -w "%{http_code}" http://localhost)
if [ "$status_code" = "200" ]; then
  echo "OK: localhost returned HTTP 200"
else
  echo "ERROR: localhost returned HTTP $status_code"
  exit 1
fi

echo "Checking nginx configuration..."
if sudo nginx -t >/dev/null 2>&1; then
  echo "OK: nginx configuration is valid"
else
  echo "ERROR: nginx configuration test failed"
  exit 1
fi
