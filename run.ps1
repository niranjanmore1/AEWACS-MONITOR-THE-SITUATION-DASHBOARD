# Run from any folder:  powershell -ExecutionPolicy Bypass -File .\run.ps1
$root = if ($PSScriptRoot) { $PSScriptRoot } else { (Get-Location).Path }
Set-Location $root
$compose = @("compose", "-f", "dev.compose.yml")
$url = "http://localhost:8432"

function Fail($msg) { Write-Host "ERROR: $msg" -ForegroundColor Red; exit 1 }

# 1. Checks
if (!(Get-Command docker -ErrorAction SilentlyContinue)) { Fail "Docker is not installed." }
docker info *> $null
if ($LASTEXITCODE -ne 0) { Fail "Docker is not running. Start Docker Desktop and retry." }
if (!(Test-Path "dev.compose.yml")) { Fail "Put this script in the project root folder." }

# 2. .env and encryption key
if (!(Test-Path ".env")) {
    if (!(Test-Path ".env.example")) { Fail ".env.example not found." }
    Copy-Item ".env.example" ".env"
    Write-Host "Created .env"
}

$envPath = Join-Path $root ".env"
$lines = @([IO.File]::ReadAllLines($envPath))
if (!($lines -match '^NOTIFICATION_ENCRYPTION_KEY=\s*[^\s#]')) {
    $bytes = New-Object byte[] 32
    [Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($bytes)
    $key = [Convert]::ToBase64String($bytes)
    $lines = @($lines | Where-Object { $_ -notmatch '^NOTIFICATION_ENCRYPTION_KEY=' })
    $lines += "NOTIFICATION_ENCRYPTION_KEY=$key"
    [IO.File]::WriteAllLines($envPath, [string[]]$lines)
    Write-Host "Generated NOTIFICATION_ENCRYPTION_KEY"
}

# 3. Build and start
Write-Host "Building and starting containers..."
docker @compose up -d --build
if ($LASTEXITCODE -ne 0) { Fail "Compose failed. See the output above." }

# 4. Migrations (retry while services start)
$migrate = 'cd /app && goose -dir migrations postgres $DATABASE_URL up'
$ok = $false
foreach ($i in 1..20) {
    docker @compose exec -T backend sh -c $migrate
    if ($LASTEXITCODE -eq 0) { $ok = $true; break }
    Write-Host "Not ready yet, retrying ($i/20)..."
    Start-Sleep -Seconds 5
}
if (!$ok) {
    docker @compose logs --tail 50
    Fail "Migrations failed."
}

# 5. Wait for the web page, then open it
foreach ($i in 1..30) {
    try {
        Invoke-WebRequest $url -UseBasicParsing -TimeoutSec 3 | Out-Null
        Write-Host "Dashboard is up at $url" -ForegroundColor Green
        Start-Process $url
        exit 0
    } catch { Start-Sleep -Seconds 3 }
}
docker @compose ps
Fail "$url did not respond. Check: docker compose -f dev.compose.yml logs"
