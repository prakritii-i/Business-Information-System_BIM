# === Step 0: Set error handling and enable verbose output === 
$ErrorActionPreference = "Continue"
Write-Host "`n🚀 Starting ML Lab Automation Script..." -ForegroundColor Cyan

# === Step 1: Launch Essential Applications ===
Try {
    Write-Host "`n🧭 Launching Google Chrome..."
    Start-Process "C:\Program Files\Google\Chrome\Application\chrome.exe"
} Catch {
    Write-Host "❌ Chrome not found or failed to open." -ForegroundColor Red
}

Try {
    Write-Host "🧭 Launching Visual Studio Code..."
    Start-Process "C:\Users\$env:USERNAME\AppData\Local\Programs\Microsoft VS Code\Code.exe"
} Catch {
    Write-Host "❌ VS Code not found or failed to open." -ForegroundColor Red
}

Try {
    Write-Host "🧭 Launching SQL Server Management Studio..."
    # 🔁 Replace this path with the correct SSMS path on your system if needed
    Start-Process "C:\Program Files (x86)\Microsoft SQL Server Management Studio 18\Common7\IDE\Ssms.exe"
} Catch {
    Write-Host "❌ SSMS not found or failed to open." -ForegroundColor Red
}

# === Step 2: Check SQL Server Service Status ===
$serviceName = "MSSQLSERVER"  # ⬅️ Replaced MSSQL$SQLEXPRESS with MSSQLSERVER based on your batch error
Write-Host "`n🔍 Checking SQL Server service: $serviceName..."

$service = Get-Service -Name $serviceName -ErrorAction SilentlyContinue
If ($null -eq $service) {
    Write-Host "❌ Service $serviceName not found." -ForegroundColor Red
} ElseIf ($service.Status -eq "Running") {
    Write-Host "✅ $serviceName is already running." -ForegroundColor Green
} Else {
    Write-Host "⚙️ Starting $serviceName..."
    Try {
        Start-Service -Name $serviceName
        Write-Host "✅ Service started successfully." -ForegroundColor Green
    } Catch {
        Write-Host "❌ Failed to start service. Error: $_" -ForegroundColor Red
    }
}

# === Step 3: Open ML Lab Python Files ===
$lab2 = "C:\Users\$env:USERNAME\Desktop\BIS\Lab_2.py"
$lab3 = "C:\Users\$env:USERNAME\Desktop\BIS\lab3\lab3.py"

Write-Host "`n📂 Opening Lab Files in VS Code..."

If (Test-Path $lab2) {
    Start-Process "C:\Users\$env:USERNAME\AppData\Local\Programs\Microsoft VS Code\Code.exe" -ArgumentList "`"$lab2`""
    Write-Host "✅ Lab 2 opened." -ForegroundColor Green
} Else {
    Write-Host "❌ Lab 2 file not found: $lab2" -ForegroundColor Red
}

If (Test-Path $lab3) {
    Start-Process "C:\Users\$env:USERNAME\AppData\Local\Programs\Microsoft VS Code\Code.exe" -ArgumentList "`"$lab3`""
    Write-Host "✅ Lab 3 opened." -ForegroundColor Green
} Else {
    Write-Host "❌ Lab 3 file not found: $lab3" -ForegroundColor Red
}

Write-Host "`n✅ All tasks attempted. Script complete." -ForegroundColor Cyan
Start-Sleep -Seconds 3
