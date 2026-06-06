param(
    [string]$DosBoxPath = "C:\Users\MINH KHOI\AppData\Local\Programs\DOSBox Staging\dosbox.exe"
)

$ErrorActionPreference = "Stop"

$Root = Resolve-Path (Join-Path $PSScriptRoot "..")
$Game = Join-Path $Root "build\guess.com"

if (-not (Test-Path $Game)) {
    & (Join-Path $PSScriptRoot "build.ps1")
}

if (-not (Test-Path $DosBoxPath)) {
    throw "DOSBox was not found at $DosBoxPath"
}

& $DosBoxPath --noprimaryconf --nolocalconf $Game
