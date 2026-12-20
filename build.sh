#!/bin/sh
# Builds every product into one site in dist/ (used by Cloudflare Pages).
set -eu
cd "$(dirname "$0")"
rm -rf dist
mkdir dist
cp -RL home/. dist/
for product in rovimapper agentdrive fleetos hardware; do
  for lang in en ko; do
    mkdir -p "dist/$product/$lang"
    cp -RL "$product/$lang/." "dist/$product/$lang/"
  done
done
find dist \( -name .readthedocs.yaml -o -name .DS_Store -o -name .omc \) -prune -exec rm -rf {} +
# Keep Read the Docs style links (/projects/<product>/...) working.
cat > dist/_redirects <<'R'
/projects/:product/:lang/latest/* /:product/:lang/:splat 302
/projects/:product/ /:product/en/ 302
/projects/:product /:product/en/ 302
R
