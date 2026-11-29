# Start the GrowNote approval demo (if not running) and open it in the browser.
$url = 'http://localhost:8517'
function Test-Up {
    try { Invoke-WebRequest $url -UseBasicParsing -TimeoutSec 2 | Out-Null; return $true } catch { return $false }
}
if (-not (Test-Up)) {
    $py = Join-Path $PSScriptRoot '.venv\Scripts\python.exe'
    if (-not (Test-Path $py)) { $py = 'python' }
    Start-Process -FilePath $py `
        -ArgumentList '-m', 'streamlit', 'run', 'app.py', '--server.port', '8517', '--server.headless', 'true' `
        -WorkingDirectory $PSScriptRoot -WindowStyle Minimized
    for ($i = 0; $i -lt 40 -and -not (Test-Up); $i++) { Start-Sleep -Seconds 1 }
}
Start-Process $url
