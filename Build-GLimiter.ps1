# G-Limiter Auto Build Script
# This script will open Projucer and guide you through the build process

Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "   G-LIMITER AUTO BUILD SCRIPT" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

$projucerPath = "C:\JUCE\JUCE\Projucer.exe"
$projectPath = "$PSScriptRoot\GLimiter.jucer"

if (-not (Test-Path $projucerPath)) {
    Write-Host "ERROR: Projucer not found at: $projucerPath" -ForegroundColor Red
    Write-Host "Please extract JUCE to C:\JUCE" -ForegroundColor Yellow
    pause
    exit
}

if (-not (Test-Path $projectPath)) {
    Write-Host "ERROR: Project file not found at: $projectPath" -ForegroundColor Red
    pause
    exit
}

Write-Host "Step 1: Opening Projucer..." -ForegroundColor Green
Write-Host ""
Write-Host "INSTRUCTIONS:" -ForegroundColor Yellow
Write-Host "1. Projucer will open the GLimiter.jucer project" -ForegroundColor White
Write-Host "2. Click the SETTINGS icon (gear) in top-right" -ForegroundColor White
Write-Host "3. Set 'Path to JUCE' to: C:\JUCE\JUCE" -ForegroundColor White
Write-Host "4. Click 'Save Project and Open in IDE' button" -ForegroundColor White
Write-Host "5. Visual Studio will open automatically" -ForegroundColor White
Write-Host ""
Write-Host "Press any key to launch Projucer..." -ForegroundColor Cyan
pause

# Launch Projucer with the project
Start-Process -FilePath $projucerPath -ArgumentList "`"$projectPath`""

Write-Host ""
Write-Host "Projucer launched! Follow the instructions above." -ForegroundColor Green
Write-Host ""
Write-Host "After Visual Studio opens:" -ForegroundColor Yellow
Write-Host "1. Change 'Debug' to 'Release' (dropdown at top)" -ForegroundColor White
Write-Host "2. Change platform to 'x64'" -ForegroundColor White  
Write-Host "3. Press Ctrl+Shift+B to build" -ForegroundColor White
Write-Host "4. Wait 2-5 minutes for compilation" -ForegroundColor White
Write-Host ""
Write-Host "Your plugin will be at:" -ForegroundColor Cyan
Write-Host "$PSScriptRoot\Builds\VisualStudio2022\x64\Release\VST3\G-Limiter.vst3" -ForegroundColor White
Write-Host ""
Write-Host "Press any key to exit..." -ForegroundColor Gray
pause
