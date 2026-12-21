# PisunOS ISO builder for Windows.
# Uses Docker Desktop to run an Arch Linux container that builds the ISO.
$ErrorActionPreference = 'Stop'
$ProjectDir = $PSScriptRoot
$OutDir = Join-Path $ProjectDir 'out'
$Image = 'archlinux:latest'

Write-Host '== PisunOS ISO builder ==' -ForegroundColor Cyan

if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    Write-Host 'Docker is not installed.' -ForegroundColor Yellow
    Write-Host 'Install Docker Desktop:  winget install -e --id Docker.DockerDesktop'
    Write-Host 'Start it, wait until it says "running", then run this again.'
    exit 1
}

docker info *> $null
if ($LASTEXITCODE -ne 0) {
    Write-Host 'Docker is installed but not running. Start Docker Desktop and try again.' -ForegroundColor Red
    exit 1
}

New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

Write-Host "Pulling $Image ..." -ForegroundColor Cyan
docker pull $Image
if ($LASTEXITCODE -ne 0) { throw 'docker pull failed' }

Write-Host 'Building ISO (this takes a while, KDE is a few GB of packages)...' -ForegroundColor Cyan
docker run --rm --privileged -v "${ProjectDir}:/work" $Image bash /work/build-in-container.sh
if ($LASTEXITCODE -ne 0) { throw 'ISO build failed, see output above' }

$iso = Get-ChildItem $OutDir -Filter '*.iso' | Sort-Object LastWriteTime -Descending | Select-Object -First 1
if ($iso) {
    Write-Host ''
    Write-Host "Done: $($iso.FullName)" -ForegroundColor Green
    Write-Host 'Write it to a USB with Rufus or Ventoy, or boot it in a VM. Disable Secure Boot to boot it.'
} else {
    throw 'Build finished but no ISO was found in out\'
}
