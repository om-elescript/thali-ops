#!/usr/bin/env bash
set -euo pipefail

APP="thali"
DEST="./backups"
STAMP="$(date +%F-%H%M)"

backup() {
  tar -czf "$DEST/$APP-$STAMP.tar.gz" README.md roles-and-core.md
}

if [[ ! -d "$DEST" ]]; then mkdir -p "$DEST"; fi
backup
echo "Backup done: $STAMP"