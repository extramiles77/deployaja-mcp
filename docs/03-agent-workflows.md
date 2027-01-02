<p align="right">
  <a href="../README.md">← Beranda</a> &nbsp;|&nbsp; <strong>🇮🇩 Bahasa Indonesia</strong> &nbsp;|&nbsp; <a href="./en/03-agent-workflows.md">🇬🇧 English</a>
</p>

# 03 — Contoh Alur Kerja End-to-End untuk AI Agent

Berikut contoh prompt dan alur eksekusi nyata yang dapat langsung dijalankan oleh AI Agent setelah terhubung ke `https://deployaja.com/api/mcp`.

---

## Skenario 1 — Audit Keamanan Domain & Perbaikan DNS DMARC/SPF Otomatis
**Prompt ke AI Agent:**
> "Cek status seluruh domain aktif saya di Deployaja, jalankan Security Advisor pada domain utama saya, dan jika record TXT DMARC atau SPF belum terpasang pada PowerDNS, buatkan record yang direkomendasikan lalu pindai ulang."

**Urutan Tool yang Dipanggil AI Agent:**
1. `domains_list` → menemukan domain aktif milik akun.
2. `security_run_scan` (`{"domain": "domainanda.com"}`) → mendapat skor & daftar temuan.
3. `dns_list_records` (`{"domain": "domainanda.com"}`) → memeriksa record TXT saat ini.
4. `dns_upsert_record` (`{"domain": "domainanda.com", "name": "_dmarc", "type": "TXT", "content": "v=DMARC1; p=quarantine; pct=25; rua=mailto:info@domainanda.com"}`).
5. `security_run_scan` → memverifikasi kenaikan skor secara live.

---

## Skenario 2 — Deploy File Website + Aktifkan SSL HTTPS + Cek Log Error
**Prompt ke AI Agent:**
> "Lihat daftar situs Hosting Murah saya, perbarui file `index.html` dengan landing page baru, pastikan SSL HTTPS aktif, lalu cek 50 baris terakhir log `nginx_error`."

**Urutan Tool:**
1. `hosting_list_sites` → mengambil `service_id`.
2. `hosting_write_file` → menyimpan `index.html` ke `public_html`.
3. `hosting_setup_ssl` (`{"service_id": "...", "force_https": true}`).
4. `hosting_read_logs` (`{"service_id": "...", "source": "nginx_error", "lines": 50}`).

---

## Skenario 3 — Buka Port Firewall VPS & Restart Layanan
**Prompt ke AI Agent:**
> "Cek daftar Cloud VPS saya, buka port TCP 8080 di firewall hanya untuk IP kantor `203.0.113.10/32`, lalu pastikan aturan firewall sudah tersimpan."

**Urutan Tool:**
1. `vps_list` → mengambil `service_id`.
2. `vps_firewall_add_rule` (`{"service_id": "...", "protocol": "TCP", "port": "8080", "cidr": "203.0.113.10/32", "action": "ACCEPT", "description": "Office Staging"}`).
3. `vps_firewall_list` → konfirmasi rule aktif.

---

## Skenario 4 — Diagnosa Gangguan & Buka Tiket Support Otomatis
**Prompt ke AI Agent:**
> "Periksa port 443 dan SSL pada situs saya via Cloud Tools, baca log aktivitas 2 hari terakhir, dan jika ada error berulang buat tiket bantuan prioritas HIGH ke departemen Teknis."

**Urutan Tool:**
1. `cloud_tools_run` (`{"tool": "port-check", "target": "domainanda.com", "port": 443}`).
2. `logs_list` (`{"limit": 20}`).
3. `support_create_ticket` (`{"department": "Teknis", "priority": "HIGH", "subject": "...", "message": "..."}`).

---

## Skenario 5 — Ambil Gaya UI Desain Visual (151 Gaya) & Deploy Laravel App Pro
**Prompt ke AI Agent:**
> "Carikan gaya UI modern/minimalis di katalog UI Desain Visual Deployaja, ambil spesifikasi `design.md` & `style.md`-nya untuk membangun tampilan frontend, lalu pastikan situs App Pro saya memakai runtime `laravel`, jalankan Git deploy dari branch `main`, instal dependensi Composer, migrasi database, dan optimasi cache Laravel."

**Urutan Tool:**
1. `ui_styles_list` (`{"query": "minimalis", "category": "modern", "limit": 10}`) → memilih `style_id` terbaik (misalnya `002-minimalis` atau `001-flat-design`).
2. `ui_styles_get` (`{"style_id": "002-minimalis", "kind": "both"}`) → mengambil spesifikasi lengkap `design.md` & `style.md` untuk diterapkan ke kode UI.
3. `hosting_list_sites` → mengambil `service_id` situs paket `app-pro`.
4. `hosting_runtime_action` (`{"service_id": "...", "action": "switch_runtime", "runtime": "laravel"}`) → memastikan runtime Laravel Full-Stack aktif.
5. `hosting_runtime_action` (`{"service_id": "...", "action": "git_deploy", "repo_url": "https://github.com/org/app.git", "branch": "main"}`) → menarik kode terbaru.
6. `hosting_run_command` berurutan: `composer_install` → `laravel_migrate` → `laravel_optimize` (tersedia pula `laravel_key`, `laravel_cache`, `npm_install`, `npm_build`).
