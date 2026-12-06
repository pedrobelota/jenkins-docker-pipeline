#!/usr/bin/env sh
set -eu
PROJECT_ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
SOURCE="$PROJECT_ROOT/src/main/java/br/edu/portfolio/TemperatureConverter.java"
BACKUP="$SOURCE.success"

if [ ! -f "$BACKUP" ]; then
  printf '%s\n' "Backup não encontrado: $BACKUP" >&2
  exit 1
fi
mv "$BACKUP" "$SOURCE"
printf '%s\n' 'Fonte válido restaurado.'

