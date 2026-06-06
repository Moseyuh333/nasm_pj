param(
    [string]$Version = "3.01"
)

$ErrorActionPreference = "Stop"

$Root = Resolve-Path (Join-Path $PSScriptRoot "..")
$ToolsDir = Join-Path $Root ".tools"
$NasmDir = Join-Path $ToolsDir "nasm-$Version"
$NasmExe = Join-Path $NasmDir "nasm.exe"
$ZipPath = Join-Path $ToolsDir "nasm-$Version-win64.zip"
$Url = "https://www.nasm.us/pub/nasm/releasebuilds/$Version/win64/nasm-$Version-win64.zip"

if (Test-Path $NasmExe) {
    Write-Output $NasmExe
    exit 0
}

New-Item -ItemType Directory -Force -Path $ToolsDir | Out-Null

if (-not (Test-Path $ZipPath)) {
    Invoke-WebRequest -Uri $Url -OutFile $ZipPath
}

Expand-Archive -Path $ZipPath -DestinationPath $ToolsDir -Force

if (-not (Test-Path $NasmExe)) {
    throw "NASM executable was not found after extracting $ZipPath"
}

Write-Output $NasmExe
