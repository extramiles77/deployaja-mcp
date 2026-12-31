#!/usr/bin/env bash
set -euo pipefail

if [ -z "${DEPLOYAJA_MCP_TOKEN:-}" ]; then
  echo "Set DEPLOYAJA_MCP_TOKEN terlebih dahulu: export DEPLOYAJA_MCP_TOKEN='dpj_mcp_...'"
  exit 1
fi

claude mcp add --transport http deployaja https://deployaja.com/api/mcp \
  --header "Authorization: Bearer ${DEPLOYAJA_MCP_TOKEN}"

echo "Selesai! Cek dengan: claude mcp list"
