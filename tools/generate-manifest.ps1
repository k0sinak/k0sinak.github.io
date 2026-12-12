param(
    [Parameter(Mandatory=$true)][string]$GameId,
    [Parameter(Mandatory=$true)][string]$Version,
    [string]$Executable = ""
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$gameRoot = Join-Path $root "games/$GameId"
$filesRoot = Join-Path $gameRoot "files"
if (!(Test-Path $filesRoot)) { throw "Files directory not found: $filesRoot" }

$items = @()
Get-ChildItem -LiteralPath $filesRoot -File -Recurse | ForEach-Object {
    $relative = $_.FullName.Substring($filesRoot.Length).TrimStart('\','/').Replace('\','/')
    $hash = (Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
    $items += @{
        path = $relative
        size = $_.Length
        sha256 = $hash
        url = "games/$GameId/files/$relative"
    }
}

$manifest = @{
    version = $Version
    minimum_launcher_version = "1.0.0"
    files = $items
}
$versionDir = Join-Path $gameRoot "versions"
New-Item -ItemType Directory -Force -Path $versionDir | Out-Null
$outFile = Join-Path $versionDir "$Version.json"
$manifest | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath $outFile -Encoding utf8

Write-Host "Manifest created: $outFile"
Write-Host "Files: $($items.Count)"
Write-Host "Next: set availability=available, latest_version=$Version, latest_manifest=versions/$Version.json in game.json"
