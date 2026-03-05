$backend = Start-Job -ScriptBlock {
    Set-Location "c:\Users\ramka\VitalScan-Ai\backend"
    python -m uvicorn main:app --reload 2>&1
}

$frontend = Start-Job -ScriptBlock {
    Set-Location "c:\Users\ramka\VitalScan-Ai\frontend"
    npm run dev 2>&1
}

Write-Host "Backend  -> http://localhost:8000" -ForegroundColor Cyan
Write-Host "Frontend -> http://localhost:5173" -ForegroundColor Green
Write-Host "Press Ctrl+C to stop both servers`n" -ForegroundColor Yellow

try {
    while ($true) {
        $backendOut = Receive-Job $backend
        foreach ($line in $backendOut) {
            Write-Host "[BACKEND]  $line" -ForegroundColor Cyan
        }

        $frontendOut = Receive-Job $frontend
        foreach ($line in $frontendOut) {
            Write-Host "[FRONTEND] $line" -ForegroundColor Green
        }

        Start-Sleep -Milliseconds 300
    }
} finally {
    Write-Host "`nStopping servers..." -ForegroundColor Yellow
    Stop-Job $backend, $frontend
    Remove-Job $backend, $frontend
}
