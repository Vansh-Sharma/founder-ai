 $HF_USER = "vansh1sharma"

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  Founder AI — Installing..." -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

 $pythonCmd = $null
foreach ($cmd in @("python", "python3", "py")) {
    try { $pythonCmd = $cmd; break } catch {}
}

if (-not $pythonCmd) {
    Write-Host "  ERROR: Python not found! Install: https://python.org" -ForegroundColor Red
    exit 1
}

Write-Host "  [1/3] Python: $pythonCmd" -ForegroundColor Cyan
Write-Host "  [2/3] Installing packages..." -ForegroundColor Cyan
Start-Process -FilePath $pythonCmd -ArgumentList "-m pip install -q transformers peft accelerate bitsandbytes torch" -NoNewWindow -Wait

Write-Host "  [3/3] Downloading adapter..." -ForegroundColor Cyan
 $dir = "$env:USERPROFILE\.founder-ai\adapter"
New-Item -ItemType Directory -Path $dir -Force | Out-Null
Push-Location $dir
& $pythonCmd -c "from huggingface_hub import snapshot_download; snapshot_download('vansh1sharma/founder-ai', local_dir='.')"
Pop-Location

 $cliDir = "$env:USERPROFILE\.founder-ai"
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/Vansh-Sharma/founder-ai/main/founder_ai.py" -OutFile "$cliDir\founder_ai.py"

 $bat = "@echo off`npython `"%USERPROFILE%\.founder-ai\founder_ai.py`" %*"
Set-Content -Path "$cliDir\founder-ai.bat" -Value $bat
 $path = [Environment]::GetEnvironmentVariable("Path","User")
if ($path -notlike "*$cliDir*") {
    [Environment]::SetEnvironmentVariable("Path","$path;$cliDir","User")
}

Write-Host ""
Write-Host "  Done! Open NEW terminal and type: founder-ai" -ForegroundColor Green
Write-Host ""