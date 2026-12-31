<p align="right">
  <a href="../README.md">← Beranda</a> &nbsp;|&nbsp; <strong>🇮🇩 Bahasa Indonesia</strong> &nbsp;|&nbsp; <a href="./en/01-quickstart.md">🇬🇧 English</a>
</p>

# 01 — Panduan Quickstart Koneksi AI Agent ke Deployaja MCP

## Prasyarat
1. Akun aktif di [https://deployaja.com](https://deployaja.com).
2. Token MCP (`dpj_mcp_...`) yang dibuat di menu **AI MCP Access** (`https://deployaja.com/dashboard/ai-mcp`).
   - Saat membuat token baru, **seluruh 20 izin scope CRUD non-billing otomatis berstatus `ON`**.
   - Anda bebas mematikan (`OFF`) atau menyalakan (`ON`) scope tertentu sebelum membuat token, atau mengubahnya kapan saja lewat tombol **Atur Scope** pada token aktif.

---

## 1. Google Antigravity
Tambahkan konfigurasi berikut pada pengaturan MCP Servers Anda (atau lihat [`configs/antigravity.json`](../configs/antigravity.json)):

```json
{
  "mcpServers": {
    "deployaja": {
      "url": "https://deployaja.com/api/mcp",
      "headers": {
        "Authorization": "Bearer dpj_mcp_TEMPEL_TOKEN_ANDA_DI_SINI"
      }
    }
  }
}
```

## 2. Cursor IDE
1. Buka **Settings → Cursor Settings → MCP → Add new global MCP server** (atau edit `~/.cursor/mcp.json`).
2. Tempel isi [`configs/cursor.json`](../configs/cursor.json) lalu ganti token `dpj_mcp_...`.
3. Simpan file — Cursor otomatis memanggil `initialize` & `tools/list` dan menampilkan seluruh tool aktif sesuai scope token Anda.

## 3. Claude Code CLI
Jalankan perintah satu baris berikut:

```bash
claude mcp add --transport http deployaja https://deployaja.com/api/mcp \
  --header "Authorization: Bearer dpj_mcp_TEMPEL_TOKEN_ANDA_DI_SINI"
```

Verifikasi koneksi dengan:
```bash
claude mcp list
```

## 4. Claude Desktop
1. Buka file konfigurasi `claude_desktop_config.json`:
   - **macOS:** `~/Library/Application Support/Claude/claude_desktop_config.json`
   - **Windows:** `%APPDATA%\Claude\claude_desktop_config.json`
2. Tambahkan blok dari [`configs/claude-desktop.json`](../configs/claude-desktop.json) lalu restart Claude Desktop.

## 5. Windsurf / Cline / Roo Code
Tempel konfigurasi [`configs/windsurf.json`](../configs/windsurf.json) pada pengaturan MCP Servers di IDE Anda.

## 6. Klien Custom / Agent Python & Node.js (JSON-RPC 2.0)
Endpoint `https://deployaja.com/api/mcp` menggunakan **Streamable HTTP JSON-RPC 2.0** (`POST` only):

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

# 3. Call Tool (contoh: ringkasan dashboard non-billing)
curl -sS -X POST https://deployaja.com/api/mcp \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $DEPLOYAJA_MCP_TOKEN" \
  -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"dashboard_overview","arguments":{}}}'
```
