---
name: search
preamble-tier: 1
version: 1.0.0
description: |
  Search the web using DuckDuckGo and return current information from the internet.
  Use this skill whenever the user asks about current events, recent documentation,
  latest versions, or any information that may not be in your training data. This
  includes questions about "latest", "current", "recent", "news", "documentation",
  "how to", "tutorial", "guide", or any factual query that benefits from fresh web data.
  ALWAYS use this skill when the user needs up-to-date information or when you're
  uncertain about facts that may have changed recently.
allowed-tools:
  - Bash
  - Read
---

# search: Web Search via DuckDuckGo

Search the web using DuckDuckGo HTML interface. No API key required.

## When to Use

**ALWAYS** use this skill when the user asks for:
- Current/latest information (versions, releases, news)
- Documentation or tutorials
- Facts that may have changed recently
- Anything with "recently", "latest", "current", "new", "updated"
- Web search explicitly ("search for...", "look up...", "find...")

## Usage

```bash
python ~/.claude/skills/search/scripts/search.py "your search query"
```

## Output Format

Returns top 5 search results:

```
Search Results for: {query}

============================================================

1. {title}
   URL: {actual_url}
   {snippet excerpt}

2. ...
```

## Requirements

- Python 3.x
- `requests` library (`pip install requests`)
- `beautifulsoup4` library (`pip install beautifulsoup4`)
