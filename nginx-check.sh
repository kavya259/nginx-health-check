#!/bin/bash
set -e
echo "Checking nginx service..."
systemctl is-active nginx
echo "Checking localhost response..."
curl -I http://localhost
