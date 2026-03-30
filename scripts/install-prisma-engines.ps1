# install-prisma-engines.ps1
# Usage: .\scripts\install-prisma-engines.ps1 -ProjectPath "C:\dev\yourproject"

param(
    [Parameter(Mandatory=$true)]
    [string]$ProjectPath
)

$version    = "6.19.2"
$zipName    = "prisma-engines-$version-windows.zip"
$zipPath    = "$PSScriptRoot\..\node\prisma\$version\windows\$zipName"
$extractDir = "$env:TEMP\prisma-engines-extract"
$enginesDir = "C:\prisma-engines\$version"

if (-not (Test-Path $ProjectPath)) {
    Write-Error "Project path not found: $ProjectPath"
    exit 1
}

if (-not (Test-Path $zipPath)) {
    Write-Error "Zip file not found: $zipPath"
    exit 1
}

Write-Host ""
Write-Host "=========================================="
Write-Host " dev-essentials: Prisma Engine Installer"
Write-Host "=========================================="
Write-Host ""
Write-Host "Source : $zipPath"
Write-Host "Target : $enginesDir"
Write-Host ""

# Extract zip
if (Test-Path $extractDir) { Remove-Item $extractDir -Recurse -Force }
Write-Host "Extracting..."
Expand-Archive -Path $zipPath -DestinationPath $extractDir -Force

# Copy engines to a permanent location
New-Item -ItemType Directory -Path $enginesDir -Force | Out-Null
Copy-Item -Path "$extractDir\windows-engines\*" -Destination $enginesDir -Force
Write-Host "Copied engines to $enginesDir"

# Cleanup
Remove-Item $extractDir -Recurse -Force

Write-Host ""
Write-Host "Done! Now run these in your project:"
Write-Host ""
Write-Host "  `$env:PRISMA_QUERY_ENGINE_BINARY='$enginesDir\query-engine-windows.exe'"
Write-Host "  `$env:PRISMA_SCHEMA_ENGINE_BINARY='$enginesDir\schema-engine-windows.exe'"
Write-Host "  pnpm prisma generate"
Write-Host "  pnpm prisma migrate dev"
Write-Host ""
