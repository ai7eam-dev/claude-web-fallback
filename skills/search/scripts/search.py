#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
DuckDuckGo Web Search Script
Usage: python search.py "your query"
"""

import requests
from bs4 import BeautifulSoup
import urllib.parse
import sys


def search_duckduckgo(query, num_results=5):
    """Search DuckDuckGo and return results."""
    url = "https://html.duckduckgo.com/html/?q=" + urllib.parse.quote(query)

    headers = {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
    }

    try:
        response = requests.get(url, headers=headers, timeout=30)
        response.raise_for_status()

        soup = BeautifulSoup(response.text, 'html.parser')
        results = []

        for result in soup.select('.result__body')[:num_results]:
            title_elem = result.select_one('.result__a')
            snippet_elem = result.select_one('.result__snippet')

            if title_elem:
                href = title_elem.get('href', '')
                if 'uddg=' in href:
                    actual_url = urllib.parse.unquote(
                        href.split('uddg=')[1].split('&')[0]
                    )
                else:
                    actual_url = href

                results.append({
                    'title': title_elem.get_text(strip=True),
                    'link': actual_url,
                    'snippet': snippet_elem.get_text(strip=True) if snippet_elem else '',
                })

        return results

    except Exception as e:
        print("Error: " + str(e), file=sys.stderr)
        return []


def main():
    query = ' '.join(sys.argv[1:]) if len(sys.argv) > 1 else 'Claude Code'
    results = search_duckduckgo(query)

    if not results:
        print("No results found for: " + query)
        sys.exit(1)

    print("\nSearch Results for: " + query + "\n")
    print("=" * 60 + "\n")

    for i, r in enumerate(results, 1):
        print(str(i) + ". " + r['title'])
        print("   URL: " + r['link'])
        if r['snippet']:
            snippet = r['snippet'][:200]
            if len(r['snippet']) > 200:
                snippet += '...'
            print("   " + snippet)
        print()


if __name__ == "__main__":
    main()
