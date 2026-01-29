# Claude Code Launcher for Windows (PowerShell)

Write-Host "=== Claude Code Launcher ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "Select mode:"
Write-Host ""
Write-Host "  1) Claude (Anthropic API)"
Write-Host "  2) Ollama (Local models)"
Write-Host ""
$mode = Read-Host "Select mode [1-2]"

if ($mode -eq "1") {
    # Claude mode - remove Ollama variables
    Remove-Item Env:ANTHROPIC_AUTH_TOKEN -ErrorAction SilentlyContinue
    Remove-Item Env:ANTHROPIC_API_KEY -ErrorAction SilentlyContinue
    Remove-Item Env:ANTHROPIC_BASE_URL -ErrorAction SilentlyContinue

    Write-Host ""
    Write-Host "Launching Claude Code (Anthropic API)..." -ForegroundColor Green
    Write-Host ""
    claude
}
elseif ($mode -eq "2") {
    # Ollama mode - set environment variables
    $env:ANTHROPIC_AUTH_TOKEN = "ollama"
    $env:ANTHROPIC_API_KEY = ""
    $env:ANTHROPIC_BASE_URL = "http://localhost:11434"

    Write-Host ""
    Write-Host "Available Ollama models:" -ForegroundColor Yellow
    Write-Host ""

    # Get models from ollama list
    $ollamaOutput = ollama list 2>&1

    if ($LASTEXITCODE -ne 0) {
        Write-Host "Error: Could not connect to Ollama. Is it running?" -ForegroundColor Red
        exit 1
    }

    # Parse models (skip header line)
    $models = @()
    $lines = $ollamaOutput -split "`n" | Select-Object -Skip 1
    foreach ($line in $lines) {
        if ($line.Trim()) {
            $modelName = ($line -split "\s+")[0]
            if ($modelName) {
                $models += $modelName
            }
        }
    }

    if ($models.Count -eq 0) {
        Write-Host "No models found. Run: ollama pull <model-name>" -ForegroundColor Red
        exit 1
    }

    # Display numbered list
    for ($i = 0; $i -lt $models.Count; $i++) {
        Write-Host "  $($i + 1)) $($models[$i])"
    }

    Write-Host ""
    $choice = Read-Host "Select model [1-$($models.Count)]"

    # Validate choice
    if ($choice -match '^\d+$' -and [int]$choice -ge 1 -and [int]$choice -le $models.Count) {
        $selected = $models[[int]$choice - 1]
        Write-Host ""
        Write-Host "Launching Claude Code with: $selected" -ForegroundColor Green
        Write-Host ""
        claude --model $selected
    }
    else {
        Write-Host "Invalid selection" -ForegroundColor Red
        exit 1
    }
}
else {
    Write-Host "Invalid selection" -ForegroundColor Red
    exit 1
}
