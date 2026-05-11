#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Web Fetch Script - Fetch and extract text content from any URL.
Usage: python fetch.py <url>
"""

import requests
import sys

try:
    from bs4 import BeautifulSoup
    HAS_BS4 = True
except ImportError:
    HAS_BS4 = False


def fetch_url(url, max_length=10000):
    """Fetch URL content and return readable text."""
    headers = {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
        'Accept': 'text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8',
        'Accept-Language': 'en-US,en;q=0.5',
    }

    try:
        response = requests.get(url, headers=headers, timeout=30)
        response.raise_for_status()

        content_type = response.headers.get('Content-Type', '')

        # Plain text / JSON / code — return as-is
        if 'text/plain' in content_type or 'json' in content_type or 'javascript' in content_type:
            text = response.text
        elif 'html' in content_type:
            if HAS_BS4:
                soup = BeautifulSoup(response.text, 'html.parser')
                # Remove script and style elements
                for tag in soup(['script', 'style', 'nav', 'footer', 'header']):
                    tag.decompose()
                text = soup.get_text(separator='\n')
            else:
                text = response.text
        else:
            text = response.text

        # Collapse multiple blank lines
        lines = [line.strip() for line in text.splitlines()]
        text = '\n'.join(line for line in lines if line)

        if len(text) > max_length:
            text = text[:max_length] + "\n\n... [truncated at {} chars]".format(max_length)

        print("Fetched: " + url)
        print("Content-Type: " + content_type)
        print("Length: {} chars".format(len(text)))
        print("=" * 60)
        print(text)

    except requests.exceptions.RequestException as e:
        print("Fetch error: " + str(e), file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python fetch.py <url>", file=sys.stderr)
        sys.exit(1)

    fetch_url(sys.argv[1])
