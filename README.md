# claude-web-fallback

Reliable fallback skills for Claude Code when WebSearch and WebFetch tools fail.

## What's Included

| Skill | Purpose | How |
|-------|---------|-----|
| **search** | Web search via DuckDuckGo | Scrapes DDG HTML, no API key needed |
| **fetch** | Fetch any URL's content | Runs locally, bypasses domain verification |

These skills activate automatically when Claude's built-in tools are blocked by network restrictions or domain verification policies.

## Quick Install

### macOS / Linux

```bash
# Clone and install
git clone https://github.com/ai7eam-dev/claude-web-fallback.git
cd claude-web-fallback
bash install.sh
```

Or one-liner:
```bash
curl -fsSL https://raw.githubusercontent.com/ai7eam-dev/claude-web-fallback/main/install.sh | bash
```

### Windows (PowerShell)

```powershell
git clone https://github.com/ai7eam-dev/claude-web-fallback.git
cd claude-web-fallback
powershell -File install.ps1
```

Or one-liner:
```powershell
irm https://raw.githubusercontent.com/ai7eam-dev/claude-web-fallback/main/install.ps1 | iex
```

### Manual Install

1. Copy `skills/search` and `skills/fetch` to `~/.claude/skills/`
2. Append `claude-md-snippet.md` to `~/.claude/CLAUDE.md`
3. Install dependencies: `pip install requests beautifulsoup4`
4. Restart Claude Code

## Usage

After installation, Claude Code will automatically use these skills as fallbacks:

- When **WebSearch** fails -> uses DuckDuckGo search skill
- When **WebFetch** fails -> uses local fetch skill

You can also invoke them directly:

```
/search "latest Python 3.13 features"
```

```
/fetch "https://docs.python.org/3/whatsnew/3.13.html"
```

Or ask Claude to:
- "search for..."
- "look up..."
- "fetch the content at..."

## Requirements

- [Claude Code CLI](https://docs.anthropic.com/en/docs/claude-code) (any version with skills support)
- Python 3.x
- `requests` and `beautifulsoup4` (installed automatically by install script)

## How It Works

### Search Skill
- Sends HTTP request to DuckDuckGo's HTML search page
- Parses results with BeautifulSoup
- Extracts title, URL, and snippet from top 5 results
- No API key or authentication required

### Fetch Skill
- Sends HTTP GET with browser-like headers
- Detects content type (HTML, JSON, plain text)
- For HTML: strips scripts, styles, nav, header, footer
- Returns clean, readable text (truncated at 10,000 chars)
- Works even without beautifulsoup4 (falls back to raw output)

### CLAUDE.md Integration
The install script appends fallback rules to your `~/.claude/CLAUDE.md`, so Claude Code always knows to use these skills when built-in tools fail.

## File Structure

```
claude-web-fallback/
├── README.md
├── LICENSE
├── install.sh              # Unix installer
├── install.ps1             # Windows installer
├── claude-md-snippet.md    # CLAUDE.md instructions
├── skills/
│   ├── search/
│   │   ├── SKILL.md
│   │   └── scripts/
│   │       └── search.py
│   └── fetch/
│       ├── SKILL.md
│       └── scripts/
│           └── fetch.py
```

## License

MIT
