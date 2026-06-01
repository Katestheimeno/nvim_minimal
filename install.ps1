#!/usr/bin/env pwsh
#Requires -Version 5.1
$ErrorActionPreference = 'Stop'

# --- Config ---
$RepoUrl       = 'https://github.com/Katestheimeno/nvim_minimal.git'
$TmpDir        = Join-Path ([System.IO.Path]::GetTempPath()) ("nvim_minimal_" + [System.Guid]::NewGuid().ToString('N'))
$NvimConfigDir = Join-Path $env:LOCALAPPDATA 'nvim'
$BackupDir     = Join-Path $env:LOCALAPPDATA 'nvim.bak'

Write-Host "Starting Neovim minimal config installer (Windows)..." -ForegroundColor Cyan

# --- Require git ---
function Assert-Git {
  if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "git was not found on your PATH. Install it from https://git-scm.com/download/win and re-run." -ForegroundColor Red
    exit 1
  }
}

# --- Warn if nvim binary is missing (config-only script) ---
function Warn-Nvim {
  if (-not (Get-Command nvim -ErrorAction SilentlyContinue)) {
    Write-Host "Note: 'nvim' was not found on your PATH. This script only sets up the config." -ForegroundColor Yellow
    Write-Host "      Install Neovim first, e.g.  winget install Neovim.Neovim" -ForegroundColor Yellow
  }
}

# --- Backup existing config ---
function Backup-ExistingConfig {
  if (Test-Path $NvimConfigDir) {
    Write-Host "Backing up existing Neovim config..." -ForegroundColor Cyan
    $dest = $BackupDir
    if (Test-Path $dest) {
      $timestamp = Get-Date -Format 'yyyyMMddHHmmss'
      $dest = "${BackupDir}_${timestamp}"
    }
    Move-Item -Path $NvimConfigDir -Destination $dest
    Write-Host "Backup stored at: $dest"
  }
}

# --- Clone config ---
function Clone-Repo {
  Write-Host "Cloning minimal Neovim setup..." -ForegroundColor Cyan
  git clone --depth=1 $RepoUrl $TmpDir
}

# --- Install config ---
function Install-Config {
  Write-Host "Installing configuration..." -ForegroundColor Cyan
  New-Item -ItemType Directory -Force -Path $NvimConfigDir | Out-Null
  Copy-Item -Path (Join-Path $TmpDir '*') -Destination $NvimConfigDir -Recurse -Force
  $gitDir = Join-Path $NvimConfigDir '.git'
  if (Test-Path $gitDir) { Remove-Item -Path $gitDir -Recurse -Force }
  Write-Host "Configuration installed at $NvimConfigDir" -ForegroundColor Green
}

# --- Cleanup ---
function Remove-TmpDir {
  Write-Host "Cleaning up temporary files..." -ForegroundColor Cyan
  if (Test-Path $TmpDir) { Remove-Item -Path $TmpDir -Recurse -Force }
}

# --- Verify ---
function Test-Install {
  Write-Host "Verifying installation..." -ForegroundColor Cyan
  $version = 'Neovim'
  if (Get-Command nvim -ErrorAction SilentlyContinue) {
    $version = (nvim --version 2>$null | Select-Object -First 1)
  }
  Write-Host "Installed config for: $version" -ForegroundColor Green
  Write-Host "All done! Run 'nvim' to start Neovim." -ForegroundColor Green
}

# --- Run Steps ---
try {
  Assert-Git
  Warn-Nvim
  Backup-ExistingConfig
  Clone-Repo
  Install-Config
}
finally {
  Remove-TmpDir
}
Test-Install
