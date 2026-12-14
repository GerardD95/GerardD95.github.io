#!/usr/bin/env bash
# Builds the domain-wide robots.txt from the public dashboard data.
# Crawlers only read robots.txt at the domain root, so this file is what points
# Google/Bing at every product's sitemap. New products are picked up automatically.
set -euo pipefail
SRC="${1:-https://gerardd95.github.io/business-dashboard/data/dashboard.json}"
if [[ "$SRC" == http* ]]; then DATA=$(curl -fsSL "$SRC"); else DATA=$(cat "$SRC"); fi
{
  echo "User-agent: *"
  echo "Allow: /"
  echo
  echo "$DATA" | jq -r '.products[]
    | select(.url != null and .stage != "killed" and .slug != "business-dashboard")
    | "Sitemap: \(.url | sub("/?$"; "/"))sitemap.xml"' | sort -u
} > robots.txt
cat robots.txt
