#!/usr/bin/env bash
set -euo pipefail

# inputs from environment
SSH_USER=${SSH_USER:-ubuntu}
SSH_HOST=${SSH_HOST:?Need to set SSH_HOST}
SSH_PORT=${SSH_PORT:-22}
APP_DIR=${APP_DIR:-/home/ubuntu/app}
ARCHIVE="app.tar.gz"

echo "Packaging app..."
cd app
tar -czf "../${ARCHIVE}" . --exclude=node_modules
cd ..

echo "Uploading to ${SSH_USER}@${SSH_HOST}:${APP_DIR}"
ssh -p ${SSH_PORT} -o StrictHostKeyChecking=no ${SSH_USER}@${SSH_HOST} "mkdir -p ${APP_DIR}"
scp -P ${SSH_PORT} -o StrictHostKeyChecking=no ${ARCHIVE} ${SSH_USER}@${SSH_HOST}:${APP_DIR}/
ssh -p ${SSH_PORT} -o StrictHostKeyChecking=no ${SSH_USER}@${SSH_HOST} <<'SSH_EOF'
set -e
APP_DIR="${APP_DIR:-/home/ubuntu/app}"
cd "${APP_DIR}"
tar -xzf app.tar.gz -C "${APP_DIR}"
rm -f app.tar.gz
# ensure node and pm2 are available
# install dependencies
if [ -f package.json ]; then
  npm ci --only=production
fi
# restart via pm2
if command -v pm2 >/dev/null 2>&1; then
  pm2 startOrRestart ecosystem.config.js --env production || pm2 start ecosystem.config.js
  pm2 save
else
  # fallback start (background)
  nohup node app.js > app.log 2>&1 &
fi
SSH_EOF

echo "Deployed."
