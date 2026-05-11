# install.ps1 - One-click installer for claude-web-fallback skills (Windows)
# Usage: irm https://raw.githubusercontent.com/<user>/claude-web-fallback/main/install.ps1 | iex
# Or:   git clone ... ; cd claude-web-fallback ; powershell -File install.ps1

$ErrorActionPreference = "Stop"

$ClaudeDir = Join-Path $env:USERPROFILE ".claude"
$SkillsDir = Join-Path $ClaudeDir "skills"
$ClaudeMD = Join-Path $ClaudeDir "CLAUDE.md"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "=== claude-web-fallback installer ===" -ForegroundColor Cyan
Write-Host ""

# Create skills directory
New-Item -ItemType Directory -Force -Path $SkillsDir | Out-Null

# Copy skill files
Write-Host "[1/4] Installing search skill..."
Copy-Item -Recurse -Force (Join-Path $ScriptDir "skills\search") (Join-Path $SkillsDir "search")

Write-Host "[2/4] Installing fetch skill..."
Copy-Item -Recurse -Force (Join-Path $ScriptDir "skills\fetch") (Join-Path $SkillsDir "fetch")

# Install Python dependencies
Write-Host "[3/4] Installing Python dependencies..."
try {
    pip install requests beautifulsoup4 2>$null
} catch {
    try {
        pip3 install requests beautifulsoup4 2>$null
    } catch {
        Write-Host "Warning: Could not install Python packages. Please run manually:" -ForegroundColor Yellow
        Write-Host "  pip install requests beautifulsoup4"
    }
}

# Append CLAUDE.md instructions
Write-Host "[4/4] Configuring CLAUDE.md fallback rules..."
$SnippetFile = Join-Path $ScriptDir "claude-md-snippet.md"

if (-not (Test-Path $ClaudeMD)) {
    New-Item -ItemType File -Path $ClaudeMD | Out-Null
}

$existingContent = Get-Content $ClaudeMD -Raw -ErrorAction SilentlyContinue
if ($existingContent -match "Web Fallback Rules") {
    Write-Host "  -> CLAUDE.md already contains fallback rules, skipping."
} else {
    $snippet = Get-Content $SnippetFile -Raw
    Add-Content -Path $ClaudeMD -Value "`n$snippet"
    Write-Host "  -> Fallback rules appended to $ClaudeMD"
}

Write-Host ""
Write-Host "=== Installation complete! ===" -ForegroundColor Green
Write-Host ""
Write-Host "Skills installed:"
Write-Host "  - search: python ~/.claude/skills/search/scripts/search.py `"<query>`""
Write-Host "  - fetch:  python ~/.claude/skills/fetch/scripts/fetch.py `"<url>`""
Write-Host ""
Write-Host "Restart Claude Code to activate the new skills."
