# ARTEMIS Portable Workspace 2.0-alpha
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$exe = Join-Path $root 'Engine\opencode.exe'
$workspace = Join-Path $root 'Workspace'
$profile = Join-Path $root 'Profile'
foreach ($folder in @($workspace, $profile, (Join-Path $root 'Engine'), (Join-Path $root 'Runtime'))) {
    New-Item -ItemType Directory -Force -Path $folder | Out-Null
}
$env:XDG_CONFIG_HOME = Join-Path $profile 'config'
$env:XDG_DATA_HOME = Join-Path $profile 'data'
$env:XDG_CACHE_HOME = Join-Path $profile 'cache'
$env:XDG_STATE_HOME = Join-Path $profile 'state'
foreach ($folder in @($env:XDG_CONFIG_HOME,$env:XDG_DATA_HOME,$env:XDG_CACHE_HOME,$env:XDG_STATE_HOME)) {
    New-Item -ItemType Directory -Force -Path $folder | Out-Null
}
$env:PATH = (Join-Path $root 'Runtime\Git\cmd') + ';' + (Join-Path $root 'Runtime\Python') + ';' + $env:PATH
$env:OPENCODE_DISABLE_AUTOUPDATE = 'true'
$Host.UI.RawUI.WindowTitle = 'ARTEMIS Portable 2.0-alpha'
function Invoke-Engine {
    param([string[]]$Arguments)
    if (-not (Test-Path -LiteralPath $exe -PathType Leaf)) {
        Write-Host 'Missing Engine\opencode.exe. Download official Windows x64 ZIP first.' -ForegroundColor Yellow
        return
    }
    Push-Location -LiteralPath $workspace
    try {
        & $exe @Arguments
        if ($LASTEXITCODE -ne 0) { Write-Warning "OpenCode exit code: $LASTEXITCODE" }
    } finally { Pop-Location }
}
while ($true) {
    Write-Host ''
    Write-Host '=== ARTEMIS | OpenCode Portable 2.0-alpha ===' -ForegroundColor Cyan
    Write-Host "Workspace: $workspace" -ForegroundColor Gray
    Write-Host '1. Start OpenCode (use /connect and /models)'
    Write-Host '2. Select workspace'
    Write-Host '3. Check engine version'
    Write-Host '4. Connect provider (interactive)'
    Write-Host '5. Open official download page'
    Write-Host '6. Open workspace folder'
    Write-Host '0. Exit'
    switch (Read-Host 'Select') {
        '1' { Invoke-Engine -Arguments @() }
        '2' {
            $candidate = Read-Host 'Enter existing folder path (blank cancels)'
            if ($candidate -and (Test-Path -LiteralPath $candidate -PathType Container)) {
                $workspace = (Resolve-Path -LiteralPath $candidate).Path
            } elseif ($candidate) { Write-Warning 'Folder not found.' }
        }
        '3' { Invoke-Engine -Arguments @('--version') }
        '4' { Invoke-Engine -Arguments @('auth','login') }
        '5' { Start-Process 'https://opencode.ai/download' }
        '6' { Invoke-Item -LiteralPath $workspace }
        '0' { return }
        default { Write-Warning 'Unknown option.' }
    }
}
