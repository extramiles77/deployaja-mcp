# 04 — Model Keamanan, Batas Kuota & Troubleshooting

## 1. Isolasi 3 Lapis (Zero Billing & Zero Destructive)

| Lapisan | Mekanisme Proteksi |
| :--- | :--- |
| **Lapis 1 — Edge Middleware** | Token `dpj_mcp_*` hanya diizinkan pada endpoint eksak `/api/mcp`. Segala permintaan ke `/dashboard/*`, `/api/billing`, `/api/growth`, `/api/vps`, `/api/domains`, atau `/api/settings` langsung ditolak `HTTP 403 MCP_ACCESS_DENIED`. |
| **Lapis 2 — Validasi Scope & Tool MCP** | Pembuatan maupun pembaruan token (`/api/mcp/keys`) menolak keras scope billing/saldo/pembayaran/admin/password/destruktif (`HTTP 403`). Handler `/api/mcp` memblokir nama tool terlarang, file sensitif (`.env*`, `wp-config.php`, `.ssh/*`, `.git/*`, `*.pem`, `*.key`), serta menyensor field finansial/rahasia secara rekursif pada seluruh output JSON. |
| **Lapis 3 — Database & Audit Trail** | Constraint `CHECK (allow_destructive = false)` pada tabel `mcp_api_keys`, pengikatan ketat `user_id` & `allowed_service_ids`, serta pencatatan otomatis seluruh eksekusi tool maupun percobaan blokir ke **Log History** (`/dashboard/logs` & `/dashboard/ai-mcp`). |

## 2. Batas Rate Limit & Kuota Harian Anti-Bot
- **Rate Limit per Token (RPM):** Dapat dipilih saat membuat/mengedit token (`10`, `20`, `30`, atau `60` request/menit).
- **Kuota Harian Security Advisor (`security_run_scan`):** Maksimal **50 permintaan/hari** per akun — otomatis reset setiap hari pukul **00:00 WIB (`Asia/Jakarta`)**.
- **Kuota Harian Cloud Tools (`cloud_tools_run`):** Maksimal **50 permintaan/hari** per akun — otomatis reset setiap hari pukul **00:00 WIB (`Asia/Jakarta`)**.
- **Tiket Bantuan:** Maksimal `5` tiket baru/menit & `15` balasan/menit.

## 3. Troubleshooting Umum

| Gejala / Error | Penyebab & Solusi |
| :--- | :--- |
| `401 Bearer token MCP tidak valid` | Pastikan header berformat tepat `Authorization: Bearer dpj_mcp_...` tanpa spasi ekstra dan token belum dicabut di `/dashboard/ai-mcp`. |
| `403 MCP_ACCESS_DENIED` | Token dikirim ke URL selain `https://deployaja.com/api/mcp`. Pastikan URL endpoint tepat `/api/mcp`. |
| `Token MCP tidak memiliki scope "..."` | Scope terkait sedang berstatus `OFF`. Buka `/dashboard/ai-mcp`, klik **Atur Scope** pada token aktif, nyalakan scope tersebut (`ON`), lalu simpan. |
| `429 Rate limit MCP tercapai` / `Kuota harian 50/hari tercapai` | Tunggu 1 menit (untuk limit RPM) atau tunggu reset otomatis pukul `00:00 WIB` keesokan harinya (untuk kuota 50/hari Security Advisor & Cloud Tools). |
| `405 Method Not Allowed` pada `GET /api/mcp` | Server menggunakan Streamable HTTP `POST` JSON-RPC 2.0. Pastikan klien dikonfigurasi memakai transport `http` (`POST`). |
