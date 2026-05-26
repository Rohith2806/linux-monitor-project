#!/bin/bash

PROJECT_DIR=$(pwd)

mkdir -p logs reports scripts

chmod +x scripts/monitor.sh
chmod +x scripts/cleanup.sh

(crontab -l 2>/dev/null; echo "*/5 * * * * $PROJECT_DIR/scripts/monitor.sh") | crontab -

(crontab -l 2>/dev/null; echo "0 0 * * * $PROJECT_DIR/scripts/cleanup.sh") | crontab -

echo "Setup completed successfully"
