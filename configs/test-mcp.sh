#!/usr/bin/env bash
set -euo pipefail

ENDPOINT="${DEPLOYAJA_MCP_URL:-https://deployaja.com/api/mcp}"
if [ -z "${DEPLOYAJA_MCP_TOKEN:-}" ]; then
  echo "Error: export DEPLOYAJA_MCP_TOKEN='dpj_mcp_...' terlebih dahulu."
  exit 1
fi

echo "==> [1/3] MCP initialize"
curl -sS -X POST "$ENDPOINT" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${DEPLOYAJA_MCP_TOKEN}" \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-03-26","capabilities":{},"clientInfo":{"name":"deployaja-smoke","version":"1.0.0"}}}'
echo ""

echo "==> [2/3] MCP tools/list"
curl -sS -X POST "$ENDPOINT" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${DEPLOYAJA_MCP_TOKEN}" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/list","params":{}}'
echo ""

echo "==> [3/3] MCP tools/call (dashboard_overview)"
curl -sS -X POST "$ENDPOINT" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${DEPLOYAJA_MCP_TOKEN}" \
  -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"dashboard_overview","arguments":{}}}'
echo ""
