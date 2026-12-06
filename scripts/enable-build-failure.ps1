$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $PSScriptRoot
$source = Join-Path $projectRoot 'src/main/java/br/edu/portfolio/TemperatureConverter.java'
$broken = Join-Path $projectRoot 'scenarios/TemperatureConverter.BROKEN.java.txt'
$backup = "$source.success"

if (-not (Test-Path -LiteralPath $backup)) {
    Copy-Item -LiteralPath $source -Destination $backup
}
Copy-Item -LiteralPath $broken -Destination $source -Force
Write-Host 'Erro de compilação habilitado. Faça commit e push para gravar o cenário 2.'

