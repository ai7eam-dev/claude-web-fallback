---
name: fetch
preamble-tier: 1
version: 1.0.0
description: |
  Fetch and extract readable text content from any URL. Use as a reliable fallback
  when the WebFetch tool fails (domain verification errors, network restrictions, etc.).
  Handles HTML (strips scripts/styles), plain text, JSON, and more. No API key required.
allowed-tools:
  - Bash
  - Read
---

# fetch: Web Content Fetcher

Fetch and extract readable text from any URL. Reliable fallback when WebFetch fails.

## When to Use

- WebFetch tool returns domain verification errors
- WebFetch is blocked by network restrictions
- User explicitly asks to fetch content from a specific URL
- You need to read web page content, API responses, or raw files from URLs

## Usage

```bash
python ~/.claude/skills/fetch/scripts/fetch.py "https://example.com/page"
```

## How It Works

1. Sends HTTP GET with browser-like headers
2. Detects content type (HTML, JSON, plain text)
3. For HTML: strips scripts, styles, nav, header, footer — returns clean text
4. Truncates output at 10,000 characters (adjustable in script)
5. Falls back gracefully even without beautifulsoup4 (returns raw HTML)

## Requirements

- Python 3.x
- `requests` library (`pip install requests`)
- `beautifulsoup4` library (optional, improves HTML parsing — `pip install beautifulsoup4`)
