#!/usr/bin/env sh
set -eu
PROJECT_ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
SOURCE="$PROJECT_ROOT/src/main/java/br/edu/portfolio/TemperatureConverter.java"
BACKUP="$SOURCE.success"

if [ ! -f "$BACKUP" ]; then
  cp "$SOURCE" "$BACKUP"
fi
cp "$PROJECT_ROOT/scenarios/TemperatureConverter.BROKEN.java.txt" "$SOURCE"
printf '%s\n' 'Erro de compilação habilitado. Faça commit e push para gravar o cenário 2.'

