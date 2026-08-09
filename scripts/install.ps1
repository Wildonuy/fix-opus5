param([switch]$Force)

$ErrorActionPreference = 'Stop'
$bundleRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)

if ([string]::IsNullOrWhiteSpace($env:USERPROFILE)) {
    throw 'USERPROFILE is not set.'
}

function Install-Policy {
    param(
        [Parameter(Mandatory = $true)][string]$Source,
        [Parameter(Mandatory = $true)][string]$Destination
    )

    if (-not (Test-Path -LiteralPath $Source -PathType Leaf)) {
        throw "Missing policy source: $Source"
    }

    [IO.Directory]::CreateDirectory((Split-Path -Parent $Destination)) | Out-Null

    if (Test-Path -LiteralPath $Destination) {
        $sourceHash = (Get-FileHash -LiteralPath $Source -Algorithm SHA256).Hash
        $destinationHash = (Get-FileHash -LiteralPath $Destination -Algorithm SHA256).Hash
        if ($sourceHash -eq $destinationHash) {
            Write-Output "Already current: $Destination"
            return
        }
        if (-not $Force) {
            throw "Refusing to replace differing policy: $Destination. Review it or rerun with -Force."
        }
        $stamp = (Get-Date).ToUniversalTime().ToString('yyyyMMddTHHmmssZ')
        $backup = "$Destination.pre-fix-opus5.$stamp.bak"
        Copy-Item -LiteralPath $Destination -Destination $backup -ErrorAction Stop
        Write-Output "Backup: $backup"
    }

    $temporary = "$Destination.incoming.$([Guid]::NewGuid().ToString('N'))"
    try {
        Copy-Item -LiteralPath $Source -Destination $temporary -ErrorAction Stop
        if ((Get-FileHash -LiteralPath $Source -Algorithm SHA256).Hash -ne
            (Get-FileHash -LiteralPath $temporary -Algorithm SHA256).Hash) {
            throw "Temporary policy hash mismatch: $Destination"
        }
        Move-Item -LiteralPath $temporary -Destination $Destination -Force -ErrorAction Stop
    }
    finally {
        Remove-Item -LiteralPath $temporary -Force -ErrorAction SilentlyContinue
    }

    Write-Output "Installed: $Destination"
}

Install-Policy `
    -Source (Join-Path $bundleRoot 'CLAUDE.md') `
    -Destination (Join-Path $env:USERPROFILE '.claude\CLAUDE.md')
Install-Policy `
    -Source (Join-Path $bundleRoot 'AGENTS.md') `
    -Destination (Join-Path $env:USERPROFILE '.codex\AGENTS.md')
