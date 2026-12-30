#!/usr/bin/env bash
# Update the demo on the server:  bash /var/www/erp-demo/deploy/update.sh
set -euo pipefail
cd /var/www/erp-demo
git pull --ff-only
echo "Updated: https://erp-demo.greatodeal.tech"
