#!/usr/bin/env bash
# First install on the server, run once as root:  bash /var/www/erp-demo/deploy/setup.sh
set -euo pipefail
cd /var/www/erp-demo
cp deploy/nginx.conf /etc/nginx/sites-available/erp-demo.conf
ln -sf /etc/nginx/sites-available/erp-demo.conf /etc/nginx/sites-enabled/erp-demo.conf
nginx -t && systemctl reload nginx
certbot --nginx -d erp-demo.greatodeal.tech --redirect --non-interactive || echo "certbot failed: check the DNS A record for erp-demo.greatodeal.tech, then run: certbot --nginx -d erp-demo.greatodeal.tech --redirect"
curl -fsS -o /dev/null -w "https://erp-demo.greatodeal.tech -> %{http_code}\n" https://erp-demo.greatodeal.tech/ || true
