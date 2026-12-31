# Deployaja User MCP — Panduan End-to-End Koneksi AI Agent

[![Endpoint](https://img.shields.io/badge/MCP%20Endpoint-https%3A%2F%2Fdeployaja.com%2Fapi%2Fmcp-111111)](https://deployaja.com/dashboard/ai-mcp)
[![Protocol](https://img.shields.io/badge/Protocol-Streamable%20HTTP%20JSON--RPC%202.0-0F766E)](https://modelcontextprotocol.io)
[![Billing Isolation](https://img.shields.io/badge/Billing%20%26%20Saldo-DENY%20PERMANENT-DC2626)](./docs/04-security-and-limits.md)

Panduan publik resmi untuk menghubungkan **AI Agent & AI IDE** (*Antigravity, Cursor, Claude Desktop, Claude Code CLI, Windsurf, Cline, OpenAI Agents,* maupun klien JSON-RPC kustom) ke akun member **[Deployaja.com](https://deployaja.com)** melalui **Model Context Protocol (MCP) Streamable HTTP**.

> **Kebijakan Keamanan Inti:** Token MCP (`dpj_mcp_*`) memberi AI Agent akses **Read, Write, Save & Deploy penuh** ke seluruh fitur operasional dashboard member Anda (**Cloud VPS, Hosting Murah, Domain & DNS, Security Advisor, Cloud Tools, Log History, Tiket Support, Profil, SSH Keys, & Notifikasi**), **KECUALI** halaman & API **Billing, Saldo Credits, Top-Up, Pembayaran, Promo/Afiliasi, Kredensial Auth, dan Hapus Layanan Permanen** yang diblokir permanen di 3 lapis keamanan.

---

## 1. Quickstart (3 Menit Langsung Terhubung)

### Langkah 1 — Buat Token MCP di Dashboard Deployaja
1. Login ke [https://deployaja.com/dashboard/ai-mcp](https://deployaja.com/dashboard/ai-mcp).
2. Pada formulir **Buat Token MCP Baru**, isi **Nama Token** (contoh: `Cursor Laptop Kerja`).
3. Pilih **Rate Limit (RPM)** (`10` / `20` / `30` / `60` req/menit).
4. Pada bagian **Izin Scope Granular (Tanpa Akses Billing/Saldo)**:
   - Secara **default seluruh 18 scope berstatus `ON` (Aktif)**.
   - Anda dapat mematikan (`OFF`) atau menyalakan (`ON`) setiap scope secara manual sesuai kebutuhan AI Agent Anda.
5. *(Opsional)* Batasi token hanya ke layanan tertentu, atau biarkan kosong untuk semua layanan non-billing milik akun Anda.
6. Klik **Buat Token MCP** lalu salin token `dpj_mcp_...` (hanya ditampilkan 1 kali).

### Langkah 2 — Pasang di AI Agent / IDE Anda

**Konfigurasi Universal (`Antigravity`, `Cursor`, `Claude Desktop`, `Windsurf`, `Cline`):**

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

**Claude Code CLI:**

```bash
claude mcp add --transport http deployaja https://deployaja.com/api/mcp \
  --header "Authorization: Bearer dpj_mcp_TEMPEL_TOKEN_ANDA_DI_SINI"
```

### Langkah 3 — Uji Koneksi End-to-End

```bash
export DEPLOYAJA_MCP_TOKEN="dpj_mcp_TEMPEL_TOKEN_ANDA_DI_SINI"
bash configs/test-mcp.sh
```

Atau tes cepat via `curl`:

```bash
curl -sS -X POST https://deployaja.com/api/mcp \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer dpj_mcp_TEMPEL_TOKEN_ANDA_DI_SINI" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}'
```

---

## 2. Daftar 18 Scope Granular (Default Semua `ON`)

| Grup | Scope | Akses | Ringkasan Fitur |
| :--- | :--- | :---: | :--- |
| **Ringkasan** | `dashboard:read` | Read | Ringkasan layanan aktif, skor keamanan terbaru, kuota harian, & log non-billing |
| **Cloud VPS** | `vps:read` | Read | List VPS, detail spesifikasi/IP/OS, & aturan firewall |
| **Cloud VPS** | `vps:write` | Write | `start`/`stop`/`restart` VPS, tambah rule firewall, & toggle auto-renew |
| **Hosting Murah** | `hosting:read` | Read | List situs, detail, file explorer, baca file aman, & live logs |
| **Hosting Murah** | `hosting:deploy` | Write | Tulis/simpan file, Git Auto-Deploy, restart runtime, SSL Let's Encrypt, & aksi WordPress |
| **Hosting Murah** | `hosting:exec` | Write | Preset build/migrate terverifikasi App Pro (`npm_install`, `npm_build`, `composer_install`, `laravel_migrate`, `laravel_optimize`) |
| **Domain & DNS** | `domains:read` | Read | List domain aktif, detail, nameserver, masa aktif, & status lock |
| **Domain & DNS** | `domains:write` | Write | Update nameserver, registrar transfer lock, & toggle auto-renew |
| **Domain & DNS** | `dns:read` | Read | Baca semua DNS record (PowerDNS / zona domain aktif) |
| **Domain & DNS** | `dns:write` | Write | Tambah, ubah, & hapus DNS record (`A`, `AAAA`, `CNAME`, `TXT`, `MX`, `SRV`, `CAA`) |
| **Keamanan & Tools** | `security:read` | Read | Riwayat 20 audit Security Advisor & detail temuan |
| **Keamanan & Tools** | `security:scan` | Write | Jalankan live scan SSL/Headers/SPF/DMARC (kuota 50/hari WIB) |
| **Keamanan & Tools** | `tools:run` | Read | Jalankan diagnostik Cloud Tools (WHOIS/RDAP, DNS, SSL, Port, Looking Glass, Kalkulator, kuota 50/hari WIB) |
| **Keamanan & Tools** | `logs:read` | Read | Baca Log History akun (rolling window 2 hari WIB, non-billing) |
| **Support** | `support:read` | Read | Lihat daftar tiket bantuan & riwayat percakapan |
| **Support** | `support:write` | Write | Buat tiket bantuan baru & kirim balasan tiket |
| **Pengaturan** | `settings:read` | Read | Baca profil non-billing, daftar SSH keys, & notifikasi |
| **Pengaturan** | `settings:write` | Write | Edit profil non-billing, tambah/hapus SSH key, & tandai notifikasi dibaca |

---

## 3. Apa yang Diblokir Permanen (Zero-Trust Billing Isolation)

- **`/dashboard/billing` & Saldo Credits:** Tidak bisa membaca saldo, ledger, invoice, ataupun membuat top-up / transaksi.
- **Pembelian & Promo/Afiliasi:** Tidak bisa membeli/renew/upgrade layanan berbayar, redeem voucher, atau mengajukan payout.
- **Aksi Destruktif & Pengambilalihan Akun:** Tidak bisa menghapus/terminate layanan, mengganti password, menonaktifkan 2FA TOTP, atau membaca file sensitif (`.env*`, `wp-config.php`, `.ssh/*`, `.git/*`, `*.pem`, `*.key`).

---

## 4. Peta Dokumentasi & File Konfigurasi

| File | Isi |
| :--- | :--- |
| [`llms.txt`](./llms.txt) | Ringkasan terstruktur khusus dibaca langsung oleh AI Agent |
| [`docs/01-quickstart.md`](./docs/01-quickstart.md) | Panduan koneksi per klien AI (Antigravity, Cursor, Claude, Windsurf, Cline, HTTP) |
| [`docs/02-tools-reference.md`](./docs/02-tools-reference.md) | Referensi lengkap 40 MCP tools + skema argumen & contoh JSON-RPC |
| [`docs/03-agent-workflows.md`](./docs/03-agent-workflows.md) | Contoh alur kerja end-to-end & prompt siap pakai untuk AI Agent |
| [`docs/04-security-and-limits.md`](./docs/04-security-and-limits.md) | Model keamanan 3 lapis, rate limit RPM, kuota 50/hari WIB, & troubleshooting |
| [`configs/`](./configs/) | Template JSON & skrip shell siap pakai (`antigravity.json`, `cursor.json`, `claude-desktop.json`, `windsurf.json`, `claude-code.sh`, `test-mcp.sh`) |

---

Dikelola oleh **PT Aksara Langit Digital** — [https://deployaja.com](https://deployaja.com) · `info@deployaja.com`
