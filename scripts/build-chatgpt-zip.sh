#!/usr/bin/env bash
# Builds dist/dmconverts-chatgpt.zip with plugin.json, mcp.json, skills/ and assets/ at the ZIP root.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
stage="$(mktemp -d)"
trap 'rm -rf "$stage"' EXIT
cp "$root/openai/plugin.json" "$root/openai/mcp.json" "$stage/"
cp -R "$root/openai/assets" "$stage/assets"
cp -R "$root/skills" "$stage/skills"
mkdir -p "$root/dist"
rm -f "$root/dist/dmconverts-chatgpt.zip"
(cd "$stage" && zip -qr -X "$root/dist/dmconverts-chatgpt.zip" plugin.json mcp.json skills assets)
unzip -l "$root/dist/dmconverts-chatgpt.zip"
