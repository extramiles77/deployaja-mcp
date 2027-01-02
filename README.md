<div align="center">
  <a href="https://deployaja.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="./assets/deployaja-mascot-light.png" />
      <source media="(prefers-color-scheme: light)" srcset="./assets/deployaja-mascot-dark.png" />
      <img src="./assets/deployaja-mascot-dark.png" alt="Logo Maskot Deployaja.com" width="150" />
    </picture>
  </a>

  <h1>Deployaja User MCP</h1>
  <p><strong>Panduan End-to-End Koneksi AI Agent ke Dashboard Deployaja.com (Full CRUD)</strong></p>

  <p>
    <a href="./README.md"><img src="https://img.shields.io/badge/Bahasa-🇮🇩%20Indonesia%20(Default)-111111?style=for-the-badge" alt="Bahasa Indonesia" /></a>
    <a href="./README.en.md"><img src="https://img.shields.io/badge/Switch%20to-🇬🇧%20English-F4F4F5?style=for-the-badge" alt="Switch to English" /></a>
  </p>

  <p>
    <a href="https://deployaja.com/dashboard/ai-mcp"><img src="https://img.shields.io/badge/MCP%20Endpoint-deployaja.com%2Fapi%2Fmcp-111111?style=flat-square" alt="MCP Endpoint" /></a>
    <a href="https://modelcontextprotocol.io"><img src="https://img.shields.io/badge/Protocol-Streamable%20HTTP%20JSON--RPC%202.0-0F766E?style=flat-square" alt="Protocol" /></a>
    <a href="./docs/02-tools-reference.md"><img src="https://img.shields.io/badge/Full%20CRUD-58%20Tools%20%7C%2020%20Scopes-2563EB?style=flat-square" alt="58 Tools | 20 Scopes" /></a>
    <a href="./docs/04-security-and-limits.md"><img src="https://img.shields.io/badge/Page%20Billing-Dikecualikan-DC2626?style=flat-square" alt="Billing Excluded" /></a>
  </p>
</div>

---

Panduan publik resmi untuk menghubungkan **AI Agent & AI IDE** (*Antigravity, Cursor, Claude Desktop, Claude Code CLI, Windsurf, Cline, OpenAI Agents,* maupun klien JSON-RPC kustom) ke akun member **[Deployaja.com](https://deployaja.com)** melalui **Model Context Protocol (MCP) Streamable HTTP v3.1**.

> **Ringkasan Akses:** Token MCP (`dpj_mcp_*`) memberi AI Agent kontrol penuh **Create, Read, Update & Delete (CRUD)** atas seluruh fitur dan halaman dashboard member Anda (**Cloud VPS, Hosting Murah, Domain & DNS, UI Desain Visual 151 Gaya, Security Advisor, Cloud Tools, Log History, Tiket Support, Profil, SSH Keys, & Notifikasi**), **kecuali halaman Billing & Saldo**.

---

## 1. Quickstart (3 Menit Langsung Terhubung)

### Langkah 1 — Buat Token MCP di Dashboard Deployaja
1. Login ke [https://deployaja.com/dashboard/ai-mcp](https://deployaja.com/dashboard/ai-mcp).
2. Pada formulir **Buat Token MCP Baru**, isi **Nama Token** (contoh: `Claude`, `Codex`, `Antigravity`, `Cursor`, `Muse`, `Gemini`, `Deepseek`, dll.).
3. Pilih **Rate Limit (RPM)** (`10` / `20` / `30` / `60` req/menit).
4. Pada bagian **Izin Scope Granular (Tanpa Akses Billing/Saldo)**:
   - Secara **default seluruh 20 scope CRUD berstatus `ON` (Aktif)**.
   - Anda dapat mematikan (`OFF`) atau menyalakan (`ON`) setiap scope (`READ` / `WRITE` / `DELETE`) secara manual sesuai kebutuhan AI Agent Anda, baik saat membuat token maupun kapan saja pada token aktif lewat tombol **Atur Scope**.
5. *(Opsional)* Batasi token hanya ke layanan tertentu, atau biarkan kosong untuk semua layanan non-billing milik akun Anda.
6. Sesuaikan **Pengamanan 7-Layer Defense-in-Depth**: pilih **Masa Berlaku Token (TTL)** (`30`/`90`/`180`/`365` hari atau Tanpa Batas), tambahkan **IP / CIDR Allowlist** bila perlu (tersedia tombol `+ IP Saya`), aktifkan **Notifikasi Email Keamanan**, lalu selesaikan verifikasi **Cloudflare Turnstile**.
7. Klik **Buat Token MCP** lalu salin token `dpj_mcp_...` (hanya ditampilkan 1 kali).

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

## 2. Daftar 20 Scope Granular Full CRUD (Default Semua `ON`)

| Grup | Scope | Akses | Ringkasan Fitur |
| :--- | :--- | :---: | :--- |
| **Ringkasan** | `dashboard:read` | Read | Ringkasan layanan aktif, katalog 151 gaya UI Desain Visual (`design.md`/`style.md`), skor keamanan terbaru, kuota harian, & log non-billing |
| **Cloud VPS** | `vps:read` | Read | List VPS, detail spesifikasi/IP/OS, & daftar aturan firewall |
| **Cloud VPS** | `vps:write` | Write | `start`/`stop`/`restart` VPS, rename VPS, tambah/hapus rule firewall, & toggle auto-renew |
| **Cloud VPS** | `vps:delete` | Delete | Hapus/terminate instance Cloud VPS milik akun (wajib konfirmasi `confirm_name`) |
| **Hosting Murah** | `hosting:read` | Read | List situs, detail, file explorer, baca file aman, daftar backup, & live logs |
| **Hosting Murah** | `hosting:deploy` | Write | Buat folder, tulis/rename/hapus file, ubah config, ganti domain, ganti runtime (7 opsi), backup/restore, Git deploy, SSL, & WordPress |
| **Hosting Murah** | `hosting:exec` | Write | Preset build/migrate terverifikasi App Pro (`npm_install`, `npm_build`, `composer_install`, `laravel_key`, `laravel_migrate`, `laravel_cache`, `laravel_optimize`) |
| **Hosting Murah** | `hosting:delete` | Delete | Hapus permanen situs Hosting Murah & bersihkan DNS terkait (wajib konfirmasi `confirm_domain`) |
| **Domain & DNS** | `domains:read` | Read | List domain aktif, detail, nameserver, masa aktif, & status lock |
| **Domain & DNS** | `domains:write` | Write | Update nameserver, registrar transfer lock, & toggle auto-renew |
| **Domain & DNS** | `dns:read` | Read | Baca semua DNS record (PowerDNS / zona domain aktif) |
| **Domain & DNS** | `dns:write` | Write | Tambah, ubah, terapkan preset, & hapus DNS record (`A`, `AAAA`, `CNAME`, `TXT`, `MX`, `SRV`, `CAA`) |
| **Keamanan & Tools** | `security:read` | Read | Riwayat 20 audit Security Advisor & detail temuan |
| **Keamanan & Tools** | `security:scan` | Write | Jalankan live scan SSL/Headers/SPF/DMARC (kuota 50/hari WIB) & hapus riwayat scan |
| **Keamanan & Tools** | `tools:run` | Read | Jalankan diagnostik Cloud Tools (WHOIS/RDAP, DNS, SSL, Port, Looking Glass, Kalkulator, kuota 50/hari WIB) |
| **Keamanan & Tools** | `logs:read` | Read | Baca Log History akun (rolling window 2 hari WIB, non-billing) |
| **Support** | `support:read` | Read | Lihat daftar tiket bantuan & riwayat percakapan |
| **Support** | `support:write` | Write | Buat tiket baru, balas tiket, ubah status/prioritas, & hapus tiket bantuan |
| **Pengaturan** | `settings:read` | Read | Baca profil non-billing, daftar SSH keys, & notifikasi |
| **Pengaturan** | `settings:write` | Write | Edit profil non-billing, tambah/hapus SSH key, & tandai notifikasi dibaca |

---

## 3. Batasan Akses

- **Page Billing & Saldo:** Halaman `/dashboard/billing`, saldo Credits, invoice, top-up, dan transaksi pembayaran tidak dapat diakses melalui MCP.
- **Pembelian, Promo & Afiliasi:** Pembelian layanan berbayar, redeem promo, dan payout afiliasi hanya tersedia melalui sesi login dashboard utama.
- **Kredensial Auth & File Sensitif:** Perubahan password/2FA serta akses baca/tulis/hapus file sensitif (`.env*`, `wp-config.php`, `.ssh/*`, `.git/*`, `*.pem`, `*.key`) tidak tersedia melalui MCP.

---

## 4. Peta Dokumentasi & File Konfigurasi

| File (🇮🇩 Bahasa Indonesia) | File (🇬🇧 English) | Isi |
| :--- | :--- | :--- |
| [`README.md`](./README.md) | [`README.en.md`](./README.en.md) | Halaman utama & Quickstart 3 menit |
| [`docs/01-quickstart.md`](./docs/01-quickstart.md) | [`docs/en/01-quickstart.md`](./docs/en/01-quickstart.md) | Panduan koneksi per klien AI (Antigravity, Cursor, Claude, Windsurf, Cline, HTTP) |
| [`docs/02-tools-reference.md`](./docs/02-tools-reference.md) | [`docs/en/02-tools-reference.md`](./docs/en/02-tools-reference.md) | Referensi lengkap 58 MCP tools CRUD + skema argumen & contoh JSON-RPC |
| [`docs/03-agent-workflows.md`](./docs/03-agent-workflows.md) | [`docs/en/03-agent-workflows.md`](./docs/en/03-agent-workflows.md) | Contoh alur kerja end-to-end & prompt siap pakai untuk AI Agent |
| [`docs/04-security-and-limits.md`](./docs/04-security-and-limits.md) | [`docs/en/04-security-and-limits.md`](./docs/en/04-security-and-limits.md) | Batasan akses, rate limit RPM, kuota 50/hari WIB, & troubleshooting |
| [`llms.txt`](./llms.txt) | [`llms.txt`](./llms.txt) | Ringkasan terstruktur khusus dibaca langsung oleh AI Agent |
| [`configs/`](./configs/) | [`configs/`](./configs/) | Template JSON & skrip shell siap pakai (`antigravity.json`, `cursor.json`, `claude-desktop.json`, `windsurf.json`, `claude-code.sh`, `test-mcp.sh`) |

---

<div align="center">
  <sub>Dikelola oleh <strong>PT Aksara Langit Digital</strong> · <a href="https://deployaja.com">deployaja.com</a> · <code>info@deployaja.com</code></sub>
</div>
