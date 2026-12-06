$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $PSScriptRoot
$source = Join-Path $projectRoot 'src/main/java/br/edu/portfolio/TemperatureConverter.java'
$backup = "$source.success"

if (-not (Test-Path -LiteralPath $backup)) {
    throw "Backup não encontrado: $backup"
}
Move-Item -LiteralPath $backup -Destination $source -Force
Write-Host 'Fonte válido restaurado.'

