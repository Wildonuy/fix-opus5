$ErrorActionPreference = 'Stop'
$bundleRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)

if ([string]::IsNullOrWhiteSpace($env:USERPROFILE)) {
    throw 'USERPROFILE is not set.'
}

function Assert-Policy {
    param(
        [Parameter(Mandatory = $true)][string]$Expected,
        [Parameter(Mandatory = $true)][string]$Actual,
        [Parameter(Mandatory = $true)][string]$Label
    )

    if (-not (Test-Path -LiteralPath $Actual -PathType Leaf)) {
        throw "$Label is missing: $Actual"
    }
    $expectedHash = (Get-FileHash -LiteralPath $Expected -Algorithm SHA256).Hash
    $actualHash = (Get-FileHash -LiteralPath $Actual -Algorithm SHA256).Hash
    if ($expectedHash -ne $actualHash) {
        throw "$Label differs from the packaged policy: $Actual"
    }
    Write-Output "$Label OK: $($actualHash.ToLowerInvariant())"
}

Assert-Policy `
    -Expected (Join-Path $bundleRoot 'CLAUDE.md') `
    -Actual (Join-Path $env:USERPROFILE '.claude\CLAUDE.md') `
    -Label 'Global CLAUDE.md'
Assert-Policy `
    -Expected (Join-Path $bundleRoot 'AGENTS.md') `
    -Actual (Join-Path $env:USERPROFILE '.codex\AGENTS.md') `
    -Label 'Global AGENTS.md'
Write-Output 'fix-opus5 verification passed.'
