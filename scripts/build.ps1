param(
    [string]$NasmPath = "nasm"
)

$ErrorActionPreference = "Stop"

$Root = Resolve-Path (Join-Path $PSScriptRoot "..")
$BuildDir = Join-Path $Root "build"
$OutFile = Join-Path $BuildDir "guess.com"

New-Item -ItemType Directory -Force -Path $BuildDir | Out-Null

if ($NasmPath -eq "nasm" -and -not (Get-Command nasm -ErrorAction SilentlyContinue)) {
    $MsysNasm = "D:\msys64\usr\bin\nasm.exe"
    if (Test-Path $MsysNasm) {
        $NasmPath = $MsysNasm
    } else {
        $NasmPath = (& (Join-Path $PSScriptRoot "setup_nasm.ps1")).Trim()
    }
}

& $NasmPath -f bin (Join-Path $Root "main.asm") -o $OutFile

Write-Host "Built $OutFile"
