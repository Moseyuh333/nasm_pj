param(
    [string]$NasmPath = "D:\msys64\usr\bin\nasm.exe",
    [string]$DosBoxPath = "C:\Users\MINH KHOI\AppData\Local\Programs\DOSBox Staging\dosbox.exe"
)

$ErrorActionPreference = "Stop"

$Root = Resolve-Path (Join-Path $PSScriptRoot "..")
$BuildDir = Join-Path $Root "build"
$ProdGame = Join-Path $BuildDir "guess.com"
$TestGame = Join-Path $BuildDir "guess_test.com"

function Assert-Exists($Path, $Name) {
    if (-not (Test-Path $Path)) {
        throw "$Name not found at $Path"
    }
}

function Run-DosInputTest($Name, [byte[]]$InputBytes) {
    $InputFile = Join-Path $BuildDir "$Name.in"
    $BatFile = Join-Path $BuildDir "$Name.bat"

    [System.IO.File]::WriteAllBytes($InputFile, $InputBytes)
    Set-Content -Path $BatFile -Value "guess_test.com < $Name.in" -Encoding ASCII

    $p = Start-Process -FilePath $DosBoxPath `
        -ArgumentList @("--noprimaryconf", "--nolocalconf", $BatFile) `
        -PassThru `
        -WindowStyle Hidden

    if (-not $p.WaitForExit(10000)) {
        Stop-Process -Id $p.Id -Force
        throw "DOSBox test '$Name' did not exit within 10 seconds"
    }

    if ($p.ExitCode -ne 0) {
        throw "DOSBox test '$Name' exited with code $($p.ExitCode)"
    }

    Write-Host "PASS $Name"
}

Assert-Exists $NasmPath "NASM"
Assert-Exists $DosBoxPath "DOSBox"

& (Join-Path $PSScriptRoot "check_project.ps1")

& $NasmPath -f bin (Join-Path $Root "main.asm") -o $ProdGame
& $NasmPath -DTEST_SECRET=42 -f bin (Join-Path $Root "main.asm") -o $TestGame

Run-DosInputTest "esc" ([byte[]](0x1B))
Run-DosInputTest "win_first_try" ([System.Text.Encoding]::ASCII.GetBytes("42`r "))
Run-DosInputTest "invalid_then_win" ([System.Text.Encoding]::ASCII.GetBytes("A42`r "))
Run-DosInputTest "enter_too_soon_then_win" ([System.Text.Encoding]::ASCII.GetBytes("`r42`r "))
Run-DosInputTest "lose_after_five" ([System.Text.Encoding]::ASCII.GetBytes("00`r01`r02`r03`r04`r "))

Write-Host "All tests passed."
