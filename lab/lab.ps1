# CKA practice lab. Usage: .\lab start | shell | status | logs | reset | stop | delete
param([string]$Command = 'help')
$compose = @('compose', '-f', (Join-Path $PSScriptRoot 'compose.yaml'))
$url = 'http://localhost:7080'

if ($Command -in 'start', 'reset') {
    docker info --format '{{.ServerVersion}}' | Out-Null
    if ($LASTEXITCODE -ne 0) { Write-Host 'Docker is not running - open Docker Desktop first' -ForegroundColor Red; exit 1 }
}

switch ($Command) {
    'start' {
        docker @compose up -d --wait
        if ($LASTEXITCODE -ne 0) { Write-Host 'FAILED: see .\lab logs' -ForegroundColor Red; exit 1 }
        Write-Host "`nReady: $url" -ForegroundColor Green
        if (-not $env:CKA_NO_BROWSER) { Start-Process $url }
    }
    'shell'  { docker @compose exec lab docker exec -it -u candidate -w /home/candidate cka-sim-base bash -l }
    'status' { docker @compose ps }
    'logs'   { docker @compose logs --tail 100 }
    'reset'  { docker @compose restart lab }   # the lab drops its cluster when it starts
    'stop'   { docker @compose stop }
    'delete' { docker @compose down -v --rmi all }
    default  { Write-Host 'Usage: .\lab start | shell | status | logs | reset | stop | delete' }
}
exit $LASTEXITCODE
