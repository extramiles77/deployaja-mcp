<p align="right">
  <a href="../../README.en.md">← Home</a> &nbsp;|&nbsp; <a href="../01-quickstart.md">🇮🇩 Bahasa Indonesia</a> &nbsp;|&nbsp; <strong>🇬🇧 English</strong>
</p>

# 01 — Quickstart Guide: Connecting AI Agents to Deployaja MCP

## Prerequisites
1. An active account on [https://deployaja.com](https://deployaja.com).
2. An MCP token (`dpj_mcp_...`) created in **AI MCP Access** (`https://deployaja.com/dashboard/ai-mcp`).
   - When creating a new token, **all 20 non-billing CRUD scopes are `ON` by default**.
   - You can toggle individual scopes `OFF` or `ON` before creating the token, or edit them anytime on an active token via **Atur Scope**.

---

## 1. Google Antigravity
Add the following block to your MCP Servers configuration (see [`configs/antigravity.json`](../../configs/antigravity.json)):

```json
{
  "mcpServers": {
    "deployaja": {
      "url": "https://deployaja.com/api/mcp",
      "headers": {
        "Authorization": "Bearer dpj_mcp_REPLACE_WITH_YOUR_TOKEN"
      }
    }
  }
}
```

## 2. Cursor IDE
1. Open **Settings → Cursor Settings → MCP → Add new global MCP server** (or edit `~/.cursor/mcp.json`).
2. Paste the contents of [`configs/cursor.json`](../../configs/cursor.json) and replace the `dpj_mcp_...` placeholder with your token.
3. Save — Cursor automatically runs `initialize` & `tools/list` and exposes all tools allowed by your token scopes.

## 3. Claude Code CLI
Run this one-line command:

```bash
claude mcp add --transport http deployaja https://deployaja.com/api/mcp \
  --header "Authorization: Bearer dpj_mcp_REPLACE_WITH_YOUR_TOKEN"
```

Verify the connection:
```bash
claude mcp list
```

## 4. Claude Desktop
1. Open `claude_desktop_config.json`:
   - **macOS:** `~/Library/Application Support/Claude/claude_desktop_config.json`
   - **Windows:** `%APPDATA%\Claude\claude_desktop_config.json`
2. Add the configuration block from [`configs/claude-desktop.json`](../../configs/claude-desktop.json) and restart Claude Desktop.

## 5. Windsurf / Cline / Roo Code
Paste [`configs/windsurf.json`](../../configs/windsurf.json) into your IDE's MCP Servers configuration.

## 6. Custom Clients / Python & Node.js Agents (JSON-RPC 2.0)
The endpoint `https://deployaja.com/api/mcp` uses **Streamable HTTP JSON-RPC 2.0** (`POST` only):

```bash
# 1. Initialize
curl -sS -X POST https://deployaja.com/api/mcp \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DEPLOYAJA_MCP_TOKEN" \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-03-26","capabilities":{},"clientInfo":{"name":"my-agent","version":"1.0.0"}}}'

# 2. List Tools
curl -sS -X POST https://deployaja.com/api/mcp \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DEPLOYAJA_MCP_TOKEN" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/list","params":{}}'

# 3. Call Tool (example: non-billing dashboard overview)
curl -sS -X POST https://deployaja.com/api/mcp \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DEPLOYAJA_MCP_TOKEN" \
  -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"dashboard_overview","arguments":{}}}'
```
