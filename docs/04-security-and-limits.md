<p align="right">
  <a href="../README.md">← Beranda</a> &nbsp;|&nbsp; <strong>🇮🇩 Bahasa Indonesia</strong> &nbsp;|&nbsp; <a href="./en/04-security-and-limits.md">🇬🇧 English</a>
</p>

# 04 — Batasan Akses, Kuota Harian & Troubleshooting

## 1. Batasan Akses MCP

| Area | Kebijakan |
| :--- | :--- |
| **Page Billing & Saldo** | Token MCP (`dpj_mcp_*`) tidak memiliki akses ke `/dashboard/billing`, saldo Credits, invoice, top-up, maupun transaksi pembayaran (terisolasi 7-Layer Defense-in-Depth). |
| **Masa Berlaku (TTL) & IP Allowlist** | Setiap token dapat diatur masa berlakunya (`30`/`90`/`180`/`365` hari atau Tanpa Batas) serta dibatasi hingga 20 entri IPv4/CIDR Allowlist dan notifikasi email keamanan otomatis saat dibuat/dicabut. |
| **Akses Layanan & Scope** | Token hanya dapat mengakses endpoint `https://deployaja.com/api/mcp` sesuai 20 scope granular Full CRUD (`ON`/`OFF`) dan daftar layanan yang diizinkan pemilik akun. |
| **Konfirmasi Hapus Layanan & File Sensitif** | Hapus layanan permanen (`vps_delete`, `hosting_delete_site`) memerlukan scope `vps:delete`/`hosting:delete` aktif serta parameter konfirmasi nama/domain eksak. Perubahan password/2FA serta pembacaan/modifikasi file sensitif (`.env*`, `wp-config.php`, `.ssh/*`, `.git/*`, `*.pem`, `*.key`) tidak diizinkan melalui MCP. |
| **Audit Aktivitas** | Seluruh pemanggilan tool MCP dicatat otomatis di **Log History** (`/dashboard/logs`) dan panel **AI MCP Access** (`/dashboard/ai-mcp`). |

## 2. Batas Rate Limit & Kuota Harian Anti-Bot
- **Rate Limit per Token (RPM):** Dapat dipilih saat membuat/mengedit token (`10`, `20`, `30`, atau `60` request/menit).
- **Kuota Harian Security Advisor (`security_run_scan`):** Maksimal **50 permintaan/hari** per akun — otomatis reset setiap hari pukul **00:00 WIB (`Asia/Jakarta`)**.
- **Kuota Harian Cloud Tools (`cloud_tools_run`):** Maksimal **50 permintaan/hari** per akun — otomatis reset setiap hari pukul **00:00 WIB (`Asia/Jakarta`)**.
- **Tiket Bantuan:** Maksimal `5` tiket baru/menit & `15` balasan/menit.

## 3. Troubleshooting Umum

| Gejala / Error | Penyebab & Solusi |
| :--- | :--- |
| `401 Bearer token MCP tidak valid` / `kedaluwarsa` | Pastikan header berformat tepat `Authorization: Bearer dpj_mcp_...` tanpa spasi ekstra, token belum dicabut, dan masa berlaku (TTL) belum habis — perpanjang TTL lewat tombol **Atur Scope** di `/dashboard/ai-mcp`. |
| `403 IP sumber Anda tidak terdaftar pada IP Allowlist` | IP mesin AI Agent Anda tidak termasuk dalam daftar IP/CIDR Allowlist token. Perbarui daftar IP Allowlist di `/dashboard/ai-mcp` → **Atur Scope**, atau kosongkan untuk mengizinkan semua IP. |
| `403 MCP_ACCESS_DENIED` | Token dikirim ke URL selain `https://deployaja.com/api/mcp`. Pastikan URL endpoint tepat `/api/mcp`. |
| `Token MCP tidak memiliki scope "..."` | Scope terkait sedang berstatus `OFF`. Buka `/dashboard/ai-mcp`, klik **Atur Scope** pada token aktif, nyalakan scope tersebut (`ON`), lalu simpan. |
| `429 Rate limit MCP tercapai` / `Kuota harian 50/hari tercapai` | Tunggu 1 menit (untuk limit RPM) atau tunggu reset otomatis pukul `00:00 WIB` keesokan harinya (untuk kuota 50/hari Security Advisor & Cloud Tools). |
| `405 Method Not Allowed` pada `GET /api/mcp` | Server menggunakan Streamable HTTP `POST` JSON-RPC 2.0. Pastikan klien dikonfigurasi memakai transport `http` (`POST`). |
