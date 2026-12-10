#Requires -Version 5.1
<#
.SYNOPSIS
    Installs the AI Engineering course toolchain on Windows. Safe to re-run (idempotent).

.DESCRIPTION
    1. uv (Python package/version manager) via winget
    2. Python 3.12 managed by uv
    3. Ollama (native, so models can use all system RAM rather than Docker's cap)
    4. Local models: a small chat model set + an embedding model
    Nothing is uninstalled or overwritten.
#>
[CmdletBinding()]
param(
    [string[]] $Models = @('qwen3:4b', 'llama3.2:3b', 'gemma3:1b', 'nomic-embed-text')
)

$ErrorActionPreference = 'Stop'

function Write-Step([string] $Message) { Write-Host "`n==> $Message" -ForegroundColor Cyan }

function Update-SessionPath {
    $env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' +
                [Environment]::GetEnvironmentVariable('Path', 'User')
}

function Install-WingetPackage([string] $Id, [string] $Command) {
    Update-SessionPath
    if (Get-Command $Command -ErrorAction SilentlyContinue) {
        Write-Host "$Id already available ($Command found)."
        return
    }
    winget install --id $Id -e --silent --accept-package-agreements --accept-source-agreements --disable-interactivity
    Update-SessionPath
    if (-not (Get-Command $Command -ErrorAction SilentlyContinue)) {
        Write-Host "$Command not on PATH after install; forcing reinstall." -ForegroundColor Yellow
        winget install --id $Id -e --silent --force --accept-package-agreements --accept-source-agreements --disable-interactivity
        Update-SessionPath
    }
    if (-not (Get-Command $Command -ErrorAction SilentlyContinue)) {
        throw "$Command is still not available after installing $Id."
    }
}

Write-Step 'Installing uv'
Install-WingetPackage -Id 'astral-sh.uv' -Command 'uv'
uv --version

Write-Step 'Installing Python 3.12 (managed by uv)'
uv python install 3.12
uv python list --only-installed

Write-Step 'Installing Ollama'
Install-WingetPackage -Id 'Ollama.Ollama' -Command 'ollama'
ollama --version

Write-Step 'Waiting for the Ollama server on http://localhost:11434'
$ready = $false
for ($i = 0; $i -lt 90 -and -not $ready; $i++) {   # up to ~3 min: first start after install is slow
    try {
        Invoke-RestMethod -Uri 'http://localhost:11434/api/version' -TimeoutSec 2 | Out-Null
        $ready = $true
    } catch {
        if ($i -eq 3) { Start-Process -FilePath 'ollama' -ArgumentList 'serve' -WindowStyle Hidden }
        Start-Sleep -Seconds 2
    }
}
if (-not $ready) { throw 'Ollama server did not start. Launch the Ollama app and re-run this script.' }

Write-Step "Pulling models: $($Models -join ', ')"
foreach ($m in $Models) { ollama pull $m }
ollama list

Write-Step 'Done'
