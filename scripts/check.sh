#!/bin/sh
# Reject an inlined CARTO key and the retired domain.
set -eu
cd "$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)"

if grep -RInE --exclude-dir=.git --exclude=config.js 'cb1_[A-Za-z0-9_]+' .; then
  echo "Inlined CARTO key."
  exit 1
fi

if grep -RIn --include='*.js' --include='*.html' --include='*.md' --exclude=config.js "CARTO_KEY = '" . | grep -v "CARTO_KEY = '';"; then
  echo "Non-empty single-quoted CARTO_KEY."
  exit 1
fi

if grep -RIn --include='*.js' --include='*.html' --include='*.md' --exclude=config.js 'CARTO_KEY = "' . | grep -v 'CARTO_KEY = ""'; then
  echo "Non-empty double-quoted CARTO_KEY."
  exit 1
fi

if grep -RIn --include='*.html' --include='*.md' --include='*.js' --include='*.css' 'quakesound.com' .; then
  echo "Retired domain still referenced."
  exit 1
fi

grep -q 'tile.openstreetmap.org' .htaccess
grep -q 'alexamorbot.github.io/QuakeSound' index.html
echo "ok"
