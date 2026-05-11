# Web Fallback Rules

## WebSearch Fallback Rule

When WebSearch tool fails or returns "I don't have access to web search capabilities in this environment":

1. **Immediately** use the `/search` skill as fallback
2. Run: `python ~/.claude/skills/search/scripts/search.py "<query>"`
3. Use the search results from DuckDuckGo to answer the user's question

## When to Use /search

Use the `/search` skill (or directly run the script) when:
- WebSearch tool is unavailable or fails
- User asks for current/latest information
- User asks for documentation, tutorials, guides
- User asks about recent events, news, releases
- User explicitly says "search for..." or "look up..."

## /search Skill Usage

```bash
# Direct script usage
python ~/.claude/skills/search/scripts/search.py "your search query"

# Or via skill (if description matches)
/search "your search query"
```

The skill searches DuckDuckGo and returns top 5 results with title, URL, and snippet.

## WebFetch Fallback Rule

When the WebFetch tool fails (e.g. "Unable to verify if domain is safe to fetch" or any other error):

1. **Immediately** use the `/fetch` skill as fallback
2. Run: `python ~/.claude/skills/fetch/scripts/fetch.py "<url>"`
3. Use the fetched content to answer the user's question

**Why:** WebFetch runs on Claude's servers and may be blocked by network restrictions or domain verification policies. The fetch skill runs locally and bypasses these restrictions entirely.

**When to use fetch directly (without trying WebFetch first):**
- The user explicitly asks to fetch content from a specific URL
- The URL is a well-known public service (GitHub, documentation sites, APIs, etc.)
- You know from prior experience that WebFetch is failing for the current domain
