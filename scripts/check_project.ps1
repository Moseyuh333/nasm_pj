$ErrorActionPreference = "Stop"

$Root = Resolve-Path (Join-Path $PSScriptRoot "..")
$moduleFiles = @("ui.asm", "io.asm", "logic.asm")

foreach ($file in $moduleFiles) {
    $path = Join-Path $Root $file
    $matches = Select-String -Path $path -Pattern "\b(DB|DW|DD|DQ|EQU)\b" -CaseSensitive:$false
    if ($matches) {
        throw "Data declaration found outside data.asm: $file"
    }
}

$main = Get-Content -Path (Join-Path $Root "main.asm") -Raw
foreach ($include in @('data.asm', 'ui.asm', 'io.asm', 'logic.asm')) {
    if ($main -notmatch [regex]::Escape('%include "' + $include + '"')) {
        throw "Missing include: $include"
    }
}

Write-Host "Project structure checks passed."
