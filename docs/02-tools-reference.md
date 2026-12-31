# 02 — Referensi Lengkap 40 Tools Deployaja User MCP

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

## 1. Dashboard Ringkasan (`dashboard:read`)
| Tool | Argumen | Deskripsi |
| :--- | :--- | :--- |
| `dashboard_overview` | `{}` | Ringkasan layanan aktif (VPS, Hosting, Domain), skor Security Advisor terakhir, sisa kuota harian (50/hari), & 10 log non-billing terbaru. |

## 2. Cloud VPS (`vps:read`, `vps:write`)
| Tool | Scope | Argumen Wajib / Opsional | Deskripsi |
| :--- | :--- | :--- | :--- |
| `vps_list` | `vps:read` | `{}` | Daftar seluruh Cloud VPS aktif milik akun. |
| `vps_get_detail` | `vps:read` | `service_id` (UUID) | Detail vCPU, RAM, disk, OS, IP, region, auto-renew, & masa aktif. |
| `vps_power_action` | `vps:write` | `service_id`, `action` (`start`\|`stop`\|`restart`) | Menjalankan aksi power VPS secara live. |
| `vps_firewall_list` | `vps:read` | `service_id` | Menampilkan daftar aturan inbound firewall VPS. |
| `vps_firewall_add_rule` | `vps:write` | `service_id`, `protocol` (`TCP`\|`UDP`\|`ICMP`\|`ALL`), `port`, `cidr?`, `action?`, `description?` | Menambahkan aturan firewall inbound tervalidasi IPv4 CIDR & port `1–65535`. |
| `vps_toggle_auto_renew` | `vps:write` | `service_id`, `enabled` (`boolean`) | Mengaktifkan/menonaktifkan flag perpanjangan otomatis VPS. |

## 3. Hosting Murah (`hosting:read`, `hosting:deploy`, `hosting:exec`)
| Tool | Scope | Argumen Wajib / Opsional | Deskripsi |
| :--- | :--- | :--- | :--- |
| `hosting_list_sites` | `hosting:read` | `{}` | Daftar situs Hosting Murah aktif (ter-sanitasi). |
| `hosting_get_detail` | `hosting:read` | `service_id` | Detail konfigurasi, disk, fitur paket, SSL, & domain situs. |
| `hosting_list_files` | `hosting:read` | `service_id`, `root?` (`public_html`\|`app`), `path?` | Melihat isi direktori situs. |
| `hosting_read_file` | `hosting:read` | `service_id`, `path`, `root?` | Membaca isi file teks UTF-8 (`≤ 512 KB`; file sensitif diblokir). |
| `hosting_write_file` | `hosting:deploy` | `service_id`, `path`, `content`, `root?` | Membuat/menyimpan file situs (`≤ 512 KB`, dipindai anti-malware). |
| `hosting_read_logs` | `hosting:read` | `service_id`, `source?`, `lines?` (`10–200`) | Membaca log `nginx_error`, `nginx_access`, `php_error`, `app_journal`, `cron`. |
| `hosting_run_command` | `hosting:exec` | `service_id`, `preset` | Menjalankan preset aman App Pro (`npm_install`, `npm_build`, `composer_install`, `laravel_migrate`, `laravel_optimize`). |
| `hosting_wp_action` | `hosting:deploy` | `service_id`, `action` | Aksi WordPress: `flush_cache`, `maintenance_on`, `maintenance_off`, `create_staging`, `backup_now`. |
| `hosting_runtime_action` | `hosting:deploy` | `service_id`, `action` (`git_deploy`\|`restart`), `repo_url?`, `branch?` | Menjalankan Git Auto-Deploy (anti-SSRF) atau restart runtime App Pro. |
| `hosting_setup_ssl` | `hosting:deploy` | `service_id`, `force_https?` | Menerbitkan/memperbarui SSL Let's Encrypt & mengaktifkan Force HTTPS. |

## 4. Domain & DNS (`domains:read`, `domains:write`, `dns:read`, `dns:write`)
| Tool | Scope | Argumen Wajib / Opsional | Deskripsi |
| :--- | :--- | :--- | :--- |
| `domains_list` | `domains:read` | `{}` | Daftar seluruh domain aktif beserta nameserver, lock, & auto-renew. |
| `domains_get_detail` | `domains:read` | `domain?` atau `service_id?` | Detail lengkap sebuah domain milik akun. |
| `domains_update_nameservers` | `domains:write` | `domain`, `nameservers` (`string[]`, 2–4 NS) | Memperbarui nameserver & sinkronisasi zona PowerDNS bila mengarah ke `ns1/ns2.deployaja.com`. |
| `domains_set_registrar_lock` | `domains:write` | `domain`, `locked` (`boolean`) | Mengaktifkan/menonaktifkan Registrar Transfer Lock. |
| `domains_toggle_auto_renew` | `domains:write` | `domain`, `enabled` (`boolean`) | Mengubah status auto-renew domain. |
| `dns_list_records` | `dns:read` | `domain` | Menampilkan seluruh DNS record aktif domain. |
| `dns_upsert_record` | `dns:write` | `domain`, `name`, `type`, `content`, `ttl?` | Tambah/ubah record (`A`, `AAAA`, `CNAME`, `TXT`, `MX`, `SRV`, `CAA`). |
| `dns_remove_record` | `dns:write` | `domain`, `name`, `type`, `content?` | Menghapus record DNS non-NS/non-SOA tertentu. |

## 5. Security Advisor (`security:read`, `security:scan`)
| Tool | Scope | Argumen | Deskripsi |
| :--- | :--- | :--- | :--- |
| `security_list_scans` | `security:read` | `{}` | 20 riwayat audit keamanan terakhir beserta sisa kuota harian (`50/hari`). |
| `security_run_scan` | `security:scan` | `domain` | Audit live IP-pinned SSL/TLS, 5 HTTP Security Headers, SPF, & DMARC (`0–100`, kuota `50/hari` WIB). |

## 6. Cloud Tools (`tools:run`)
| Tool | Scope | Argumen | Deskripsi |
| :--- | :--- | :--- | :--- |
| `cloud_tools_run` | `tools:run` | `tool` (`dns`\|`ssl`\|`port-check`\|`looking-glass`\|`calculator`\|`domain-prices`\|`domain-requirements`\|`whois`), `target?`, `port?`, `monthly_visitors?`, `app_type?` | Menjalankan utilitas diagnostik jaringan & domain Deployaja (kuota `50/hari` WIB, anti-SSRF). |

## 7. Log History (`logs:read`)
| Tool | Scope | Argumen | Deskripsi |
| :--- | :--- | :--- | :--- |
| `logs_list` | `logs:read` | `category?`, `query?`, `limit?` (`1–50`) | Membaca log aktivitas non-billing pada rolling window 2 hari WIB. |

## 8. Tiket Bantuan (`support:read`, `support:write`)
| Tool | Scope | Argumen | Deskripsi |
| :--- | :--- | :--- | :--- |
| `support_list_tickets` | `support:read` | `{}` | Daftar seluruh tiket bantuan akun. |
| `support_get_ticket` | `support:read` | `ticket_id` | Membaca isi & riwayat balasan sebuah tiket bantuan. |
| `support_create_ticket` | `support:write` | `subject`, `message`, `department?`, `priority?`, `resource_ref?` | Membuat tiket bantuan baru (`maks. 5/menit`). |
| `support_reply_ticket` | `support:write` | `ticket_id`, `message` | Membalas tiket bantuan aktif (`maks. 15/menit`). |

## 9. Profil, SSH Keys & Notifikasi (`settings:read`, `settings:write`)
| Tool | Scope | Argumen | Deskripsi |
| :--- | :--- | :--- | :--- |
| `account_get_profile` | `settings:read` | `{}` | Membaca profil non-billing & preferensi notifikasi akun. |
| `account_update_profile` | `settings:write` | `full_name?`, `company_name?`, `phone_wa?`, toggle notifikasi non-billing | Memperbarui profil non-billing & preferensi notifikasi. |
| `ssh_keys_list` | `settings:read` | `{}` | Daftar SSH public keys & fingerprint `SHA256`. |
| `ssh_keys_add` | `settings:write` | `label`, `public_key` | Validasi biner OpenSSH & simpan SSH key baru (maks. 25 key). |
| `ssh_keys_remove` | `settings:write` | `ssh_key_id` | Menghapus SSH public key dari akun. |
| `notifications_list` | `settings:read` | `limit?` (`1–30`) | Membaca notifikasi aktivitas & keamanan terbaru (non-billing). |
| `notifications_mark_read` | `settings:write` | `{}` | Menandai seluruh notifikasi in-app sebagai dibaca. |
