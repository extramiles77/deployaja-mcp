<p align="right">
  <a href="../README.md">← Beranda</a> &nbsp;|&nbsp; <strong>🇮🇩 Bahasa Indonesia</strong> &nbsp;|&nbsp; <a href="./en/02-tools-reference.md">🇬🇧 English</a>
</p>

# 02 — Referensi Lengkap 58 Tools CRUD Deployaja User MCP

Seluruh tool di bawah dipanggil via `POST https://deployaja.com/api/mcp` dengan metode `tools/call`:

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "method": "tools/call",
  "params": {
    "name": "<nama_tool>",
    "arguments": {}
  }
}
```

---

## 1. Dashboard Ringkasan & UI Desain Visual (`dashboard:read`)
| Tool | Operasi | Argumen | Deskripsi |
| :--- | :---: | :--- | :--- |
| `dashboard_overview` | R | `{}` | Ringkasan layanan aktif (VPS, Hosting, Domain), skor Security Advisor terakhir, sisa kuota harian (50/hari), & 10 log non-billing terbaru. |
| `ui_styles_list` | R | `query?`, `category?` (`modern`\|`efek`\|`retro`\|`futuristik`\|`seni`\|`tipografi`\|`tekstur`\|`internet`\|`klasik`\|`budaya`\|`berani`\|`semua`), `tier?` (`0–6`), `limit?` (`1–50`) | Cari & filter katalog 151 gaya UI Desain Visual Deployaja berdasarkan kata kunci, kategori, atau tingkat popularitas. |
| `ui_styles_get` | R | `style_id`, `kind?` (`design`\|`style`\|`both`) | Ambil spesifikasi token & tata letak `design.md` dan/atau `style.md` untuk satu gaya UI (contoh: `001-flat-design`). |

## 2. Cloud VPS (`vps:read`, `vps:write`, `vps:delete`)
| Tool | Scope | Operasi | Argumen Wajib / Opsional | Deskripsi |
| :--- | :--- | :---: | :--- | :--- |
| `vps_list` | `vps:read` | R | `{}` | Daftar seluruh Cloud VPS aktif milik akun. |
| `vps_get_detail` | `vps:read` | R | `service_id` (UUID) | Detail vCPU, RAM, disk, OS, IP, region, auto-renew, & masa aktif. |
| `vps_power_action` | `vps:write` | U | `service_id`, `action` (`start`\|`stop`\|`restart`) | Menjalankan aksi power VPS secara live. |
| `vps_rename` | `vps:write` | U | `service_id`, `name` | Mengubah label nama tampilan Cloud VPS (`2–60` karakter). |
| `vps_firewall_list` | `vps:read` | R | `service_id` | Menampilkan daftar aturan inbound firewall VPS. |
| `vps_firewall_add_rule` | `vps:write` | C | `service_id`, `protocol` (`TCP`\|`UDP`\|`ICMP`\|`ALL`), `port`, `cidr?`, `action?`, `description?` | Menambahkan aturan firewall inbound tervalidasi IPv4 CIDR & port `1–65535`. |
| `vps_firewall_delete_rule` | `vps:write` | D | `service_id`, `protocol`, `port`, `cidr?`, `action?`, `rule_id?` | Menghapus aturan firewall inbound dari Cloud VPS. |
| `vps_toggle_auto_renew` | `vps:write` | U | `service_id`, `enabled` (`boolean`) | Mengaktifkan/menonaktifkan flag perpanjangan otomatis VPS. |
| `vps_delete` | `vps:delete` | D | `service_id`, `confirm_name` | Menghapus/terminate Cloud VPS permanen (wajib `confirm_name` sesuai nama VPS). |

## 3. Hosting Murah (`hosting:read`, `hosting:deploy`, `hosting:exec`, `hosting:delete`)
| Tool | Scope | Operasi | Argumen Wajib / Opsional | Deskripsi |
| :--- | :--- | :---: | :--- | :--- |
| `hosting_list_sites` | `hosting:read` | R | `{}` | Daftar situs Hosting Murah aktif (ter-sanitasi). |
| `hosting_get_detail` | `hosting:read` | R | `service_id` | Detail konfigurasi, disk, fitur paket, SSL, & domain situs. |
| `hosting_list_files` | `hosting:read` | R | `service_id`, `root?` (`public_html`\|`app`), `path?` | Melihat isi direktori situs. |
| `hosting_read_file` | `hosting:read` | R | `service_id`, `path`, `root?` | Membaca isi file teks UTF-8 (`≤ 512 KB`; file sensitif diblokir). |
| `hosting_write_file` | `hosting:deploy` | C/U | `service_id`, `path`, `content`, `root?` | Membuat/menyimpan file situs (`≤ 512 KB`, dipindai anti-malware). |
| `hosting_mkdir` | `hosting:deploy` | C | `service_id`, `path`, `root?` | Membuat direktori baru di dalam `public_html` atau `app`. |
| `hosting_rename_file` | `hosting:deploy` | U | `service_id`, `path`, `new_path`, `root?` | Mengubah nama atau memindahkan file/folder situs. |
| `hosting_delete_file` | `hosting:deploy` | D | `service_id`, `path`, `root?` | Menghapus file atau folder di dalam situs (root & file sensitif diblokir). |
| `hosting_update_config` | `hosting:deploy` | U | `service_id`, `auto_renew?`, `https_redirect?`, `page_cache?`, `maintenance_mode?` | Memperbarui pengaturan situs Hosting Murah. |
| `hosting_switch_domain` | `hosting:deploy` | U | `service_id`, `new_domain` | Mengganti domain utama situs + auto-sync PowerDNS & bersihkan record lama. |
| `hosting_backups_list` | `hosting:read` | R | `service_id` | Melihat daftar snapshot backup off-site (WPaaS Pro / App Pro). |
| `hosting_backup_create` | `hosting:deploy` | C | `service_id` | Membuat snapshot backup off-site on-demand (maks. 5×/jam). |
| `hosting_backup_restore` | `hosting:deploy` | U | `service_id`, `snapshot_id` | Restore situs 1-klik dari snapshot backup (maks. 3×/jam). |
| `hosting_read_logs` | `hosting:read` | R | `service_id`, `source?`, `lines?` (`10–200`) | Membaca log `nginx_error`, `nginx_access`, `php_error`, `app_journal`, `cron`. |
| `hosting_run_command` | `hosting:exec` | U | `service_id`, `preset` | Menjalankan preset aman App Pro (`npm_install`, `npm_build`, `composer_install`, `laravel_key`, `laravel_migrate`, `laravel_cache`, `laravel_optimize`). |
| `hosting_wp_action` | `hosting:deploy` | U | `service_id`, `action` | Aksi WordPress: `flush_cache`, `maintenance_on`, `maintenance_off`, `create_staging`, `backup_now`. |
| `hosting_runtime_action` | `hosting:deploy` | U | `service_id`, `action` (`git_deploy`\|`restart`\|`switch_runtime`), `runtime?` (`laravel`\|`node22`\|`pocketbase`\|`php83`\|`php82`\|`php81`\|`custom`), `repo_url?`, `branch?` | Menjalankan Git Auto-Deploy (Static Web / App Pro), restart, atau ganti runtime (7 opsi) App Pro. |
| `hosting_setup_ssl` | `hosting:deploy` | U | `service_id`, `force_https?` | Menerbitkan/memperbarui SSL Let's Encrypt & mengaktifkan Force HTTPS. |
| `hosting_delete_site` | `hosting:delete` | D | `service_id`, `confirm_domain` | Menghapus situs Hosting Murah permanen + bersihkan DNS (wajib `confirm_domain`). |

## 4. Domain & DNS (`domains:read`, `domains:write`, `dns:read`, `dns:write`)
| Tool | Scope | Operasi | Argumen Wajib / Opsional | Deskripsi |
| :--- | :--- | :---: | :--- | :--- |
| `domains_list` | `domains:read` | R | `{}` | Daftar seluruh domain aktif beserta nameserver, lock, & auto-renew. |
| `domains_get_detail` | `domains:read` | R | `domain?` atau `service_id?` | Detail lengkap sebuah domain milik akun. |
| `domains_update_nameservers` | `domains:write` | U | `domain`, `nameservers` (`string[]`, 2–4 NS) | Memperbarui nameserver & sinkronisasi zona PowerDNS bila mengarah ke `ns1/ns2.deployaja.com`. |
| `domains_set_registrar_lock` | `domains:write` | U | `domain`, `locked` (`boolean`) | Mengaktifkan/menonaktifkan Registrar Transfer Lock. |
| `domains_toggle_auto_renew` | `domains:write` | U | `domain`, `enabled` (`boolean`) | Mengubah status auto-renew domain. |
| `dns_list_records` | `dns:read` | R | `domain` | Menampilkan seluruh DNS record aktif domain. |
| `dns_upsert_record` | `dns:write` | C/U | `domain`, `name`, `type`, `content`, `ttl?` | Tambah/ubah record (`A`, `AAAA`, `CNAME`, `TXT`, `MX`, `SRV`, `CAA`). |
| `dns_apply_preset` | `dns:write` | C/U | `domain`, `preset` (`hosting_murah`\|`vps`), `target_ip?` | Menerapkan preset DNS standar Deployaja ke zona domain. |
| `dns_remove_record` | `dns:write` | D | `domain`, `name`, `type`, `content?` | Menghapus record DNS non-NS/non-SOA tertentu. |

## 5. Security Advisor (`security:read`, `security:scan`)
| Tool | Scope | Operasi | Argumen | Deskripsi |
| :--- | :--- | :---: | :--- | :--- |
| `security_list_scans` | `security:read` | R | `{}` | 20 riwayat audit keamanan terakhir beserta sisa kuota harian (`50/hari`). |
| `security_run_scan` | `security:scan` | C | `domain` | Audit live IP-pinned SSL/TLS, 5 HTTP Security Headers, SPF, & DMARC (`0–100`, kuota `50/hari` WIB). |
| `security_delete_scan` | `security:scan` | D | `scan_id` (UUID) | Menghapus riwayat scan Security Advisor milik akun. |

## 6. Cloud Tools (`tools:run`)
| Tool | Scope | Operasi | Argumen | Deskripsi |
| :--- | :--- | :---: | :--- | :--- |
| `cloud_tools_run` | `tools:run` | R | `tool` (`dns`\|`ssl`\|`port-check`\|`looking-glass`\|`calculator`\|`domain-prices`\|`domain-requirements`\|`whois`), `target?`, `port?`, `monthly_visitors?`, `app_type?` | Menjalankan utilitas diagnostik jaringan & domain Deployaja (kuota `50/hari` WIB). |

## 7. Log History (`logs:read`)
| Tool | Scope | Operasi | Argumen | Deskripsi |
| :--- | :--- | :---: | :--- | :--- |
| `logs_list` | `logs:read` | R | `category?`, `query?`, `limit?` (`1–50`) | Membaca log aktivitas non-billing pada rolling window 2 hari WIB. |

## 8. Tiket Bantuan (`support:read`, `support:write`)
| Tool | Scope | Operasi | Argumen | Deskripsi |
| :--- | :--- | :---: | :--- | :--- |
| `support_list_tickets` | `support:read` | R | `{}` | Daftar seluruh tiket bantuan akun. |
| `support_get_ticket` | `support:read` | R | `ticket_id` | Membaca isi & riwayat balasan sebuah tiket bantuan. |
| `support_create_ticket` | `support:write` | C | `subject`, `message`, `department?`, `priority?`, `resource_ref?` | Membuat tiket bantuan baru (`maks. 5/menit`). |
| `support_reply_ticket` | `support:write` | C | `ticket_id`, `message` | Membalas tiket bantuan aktif (`maks. 15/menit`). |
| `support_update_ticket` | `support:write` | U | `ticket_id`, `status?` (`OPEN`\|`CLOSED`), `priority?` | Memperbarui status atau prioritas tiket bantuan. |
| `support_delete_ticket` | `support:write` | D | `ticket_id` | Menghapus tiket bantuan beserta riwayat pesannya. |

## 9. Profil, SSH Keys & Notifikasi (`settings:read`, `settings:write`)
| Tool | Scope | Operasi | Argumen | Deskripsi |
| :--- | :--- | :---: | :--- | :--- |
| `account_get_profile` | `settings:read` | R | `{}` | Membaca profil non-billing & preferensi notifikasi akun. |
| `account_update_profile` | `settings:write` | U | `full_name?`, `company_name?`, `phone_wa?`, toggle notifikasi non-billing | Memperbarui profil non-billing & preferensi notifikasi. |
| `ssh_keys_list` | `settings:read` | R | `{}` | Daftar SSH public keys & fingerprint `SHA256`. |
| `ssh_keys_add` | `settings:write` | C | `label`, `public_key` | Validasi biner OpenSSH & simpan SSH key baru (maks. 25 key). |
| `ssh_keys_remove` | `settings:write` | D | `ssh_key_id` | Menghapus SSH public key dari akun. |
| `notifications_list` | `settings:read` | R | `limit?` (`1–30`) | Membaca notifikasi aktivitas & keamanan terbaru (non-billing). |
| `notifications_mark_read` | `settings:write` | U | `{}` | Menandai seluruh notifikasi in-app sebagai dibaca. |
