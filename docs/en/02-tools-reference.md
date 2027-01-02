<p align="right">
  <a href="../../README.en.md">← Home</a> &nbsp;|&nbsp; <a href="../02-tools-reference.md">🇮🇩 Bahasa Indonesia</a> &nbsp;|&nbsp; <strong>🇬🇧 English</strong>
</p>

# 02 — Complete Reference: All 58 Deployaja User MCP CRUD Tools

Invoke any tool below via `POST https://deployaja.com/api/mcp` using the `tools/call` method:

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "method": "tools/call",
  "params": {
    "name": "<tool_name>",
    "arguments": {}
  }
}
```

---

## 1. Dashboard Overview & UI Desain Visual (`dashboard:read`)
| Tool | Op | Arguments | Description |
| :--- | :---: | :--- | :--- |
| `dashboard_overview` | R | `{}` | Summary of active services (VPS, Hosting, Domains), latest Security Advisor score, remaining daily quota (50/day), & last 10 non-billing activity logs. |
| `ui_styles_list` | R | `query?`, `category?` (`modern`\|`efek`\|`retro`\|`futuristik`\|`seni`\|`tipografi`\|`tekstur`\|`internet`\|`klasik`\|`budaya`\|`berani`\|`semua`), `tier?` (`0–6`), `limit?` (`1–50`) | Search and filter the 151 Deployaja UI Desain Visual styles catalog by keyword, category, or popularity tier. |
| `ui_styles_get` | R | `style_id`, `kind?` (`design`\|`style`\|`both`) | Fetch `design.md` and/or `style.md` visual tokens & layout specifications for a style (e.g. `001-flat-design`). |

## 2. Cloud VPS (`vps:read`, `vps:write`, `vps:delete`)
| Tool | Scope | Op | Required / Optional Arguments | Description |
| :--- | :--- | :---: | :--- | :--- |
| `vps_list` | `vps:read` | R | `{}` | List all active Cloud VPS instances owned by the account. |
| `vps_get_detail` | `vps:read` | R | `service_id` (UUID) | Detailed vCPU, RAM, disk, OS, IP, region, auto-renew, & expiration info. |
| `vps_power_action` | `vps:write` | U | `service_id`, `action` (`start`\|`stop`\|`restart`) | Execute live VPS power control action. |
| `vps_rename` | `vps:write` | U | `service_id`, `name` | Rename a Cloud VPS display label (`2–60` characters). |
| `vps_firewall_list` | `vps:read` | R | `service_id` | List inbound VPS firewall rules. |
| `vps_firewall_add_rule` | `vps:write` | C | `service_id`, `protocol` (`TCP`\|`UDP`\|`ICMP`\|`ALL`), `port`, `cidr?`, `action?`, `description?` | Add a validated inbound firewall rule (IPv4 CIDR & port `1–65535`). |
| `vps_firewall_delete_rule` | `vps:write` | D | `service_id`, `protocol`, `port`, `cidr?`, `action?`, `rule_id?` | Delete an inbound firewall rule from a Cloud VPS. |
| `vps_toggle_auto_renew` | `vps:write` | U | `service_id`, `enabled` (`boolean`) | Enable or disable VPS auto-renew flag. |
| `vps_delete` | `vps:delete` | D | `service_id`, `confirm_name` | Permanently delete/terminate a Cloud VPS (requires exact `confirm_name`). |

## 3. Shared & App Hosting (`hosting:read`, `hosting:deploy`, `hosting:exec`, `hosting:delete`)
| Tool | Scope | Op | Required / Optional Arguments | Description |
| :--- | :--- | :---: | :--- | :--- |
| `hosting_list_sites` | `hosting:read` | R | `{}` | List active Hosting sites (sanitized). |
| `hosting_get_detail` | `hosting:read` | R | `service_id` | Configuration details, disk usage, plan features, SSL, & site domain. |
| `hosting_list_files` | `hosting:read` | R | `service_id`, `root?` (`public_html`\|`app`), `path?` | Browse directory entries inside the site workspace. |
| `hosting_read_file` | `hosting:read` | R | `service_id`, `path`, `root?` | Read UTF-8 text file (`≤ 512 KB`; sensitive files excluded). |
| `hosting_write_file` | `hosting:deploy` | C/U | `service_id`, `path`, `content`, `root?` | Create or save a site file (`≤ 512 KB`, scanned for unsafe patterns). |
| `hosting_mkdir` | `hosting:deploy` | C | `service_id`, `path`, `root?` | Create a new directory inside `public_html` or `app`. |
| `hosting_rename_file` | `hosting:deploy` | U | `service_id`, `path`, `new_path`, `root?` | Rename or move a file/directory inside the site. |
| `hosting_delete_file` | `hosting:deploy` | D | `service_id`, `path`, `root?` | Delete a file or directory inside the site (blocks root wipe & sensitive files). |
| `hosting_update_config` | `hosting:deploy` | U | `service_id`, `auto_renew?`, `https_redirect?`, `page_cache?`, `maintenance_mode?` | Update site settings (HTTPS redirect, page cache, maintenance mode, auto-renew). |
| `hosting_switch_domain` | `hosting:deploy` | U | `service_id`, `new_domain` | Switch primary site domain with PowerDNS auto-sync & old DNS cleanup. |
| `hosting_backups_list` | `hosting:read` | R | `service_id` | List off-site backup snapshots (WPaaS Pro / App Pro). |
| `hosting_backup_create` | `hosting:deploy` | C | `service_id` | Create an on-demand off-site backup snapshot (max 5/hour). |
| `hosting_backup_restore` | `hosting:deploy` | U | `service_id`, `snapshot_id` | Restore a site 1-click from a snapshot backup (max 3/hour). |
| `hosting_read_logs` | `hosting:read` | R | `service_id`, `source?`, `lines?` (`10–200`) | Read `nginx_error`, `nginx_access`, `php_error`, `app_journal`, or `cron` logs. |
| `hosting_run_command` | `hosting:exec` | U | `service_id`, `preset` | Run verified App Pro build/migrate presets (`npm_install`, `npm_build`, `composer_install`, `laravel_key`, `laravel_migrate`, `laravel_cache`, `laravel_optimize`). |
| `hosting_wp_action` | `hosting:deploy` | U | `service_id`, `action` | WordPress actions: `flush_cache`, `maintenance_on`, `maintenance_off`, `create_staging`, `backup_now`. |
| `hosting_runtime_action` | `hosting:deploy` | U | `service_id`, `action` (`git_deploy`\|`restart`\|`switch_runtime`), `runtime?` (`laravel`\|`node22`\|`pocketbase`\|`php83`\|`php82`\|`php81`\|`custom`), `repo_url?`, `branch?` | Trigger Git Auto-Deploy (Static Web / App Pro), restart, or switch runtime (7 options) on App Pro. |
| `hosting_setup_ssl` | `hosting:deploy` | U | `service_id`, `force_https?` | Issue/renew Let's Encrypt SSL certificate & toggle Force HTTPS. |
| `hosting_delete_site` | `hosting:delete` | D | `service_id`, `confirm_domain` | Permanently delete a Hosting site & clean up DNS (requires exact `confirm_domain`). |

## 4. Domains & DNS (`domains:read`, `domains:write`, `dns:read`, `dns:write`)
| Tool | Scope | Op | Required / Optional Arguments | Description |
| :--- | :--- | :---: | :--- | :--- |
| `domains_list` | `domains:read` | R | `{}` | List all active domains with nameservers, lock, & auto-renew status. |
| `domains_get_detail` | `domains:read` | R | `domain?` or `service_id?` | Full details of a single account-owned domain. |
| `domains_update_nameservers` | `domains:write` | U | `domain`, `nameservers` (`string[]`, 2–4 NS) | Update nameservers & auto-sync PowerDNS zone when pointing to `ns1/ns2.deployaja.com`. |
| `domains_set_registrar_lock` | `domains:write` | U | `domain`, `locked` (`boolean`) | Enable or disable Registrar Transfer Lock. |
| `domains_toggle_auto_renew` | `domains:write` | U | `domain`, `enabled` (`boolean`) | Toggle domain auto-renew status. |
| `dns_list_records` | `dns:read` | R | `domain` | List all active DNS records for the domain. |
| `dns_upsert_record` | `dns:write` | C/U | `domain`, `name`, `type`, `content`, `ttl?` | Create or update a DNS record (`A`, `AAAA`, `CNAME`, `TXT`, `MX`, `SRV`, `CAA`). |
| `dns_apply_preset` | `dns:write` | C/U | `domain`, `preset` (`hosting_murah`\|`vps`), `target_ip?` | Apply standard Deployaja DNS preset to a domain zone. |
| `dns_remove_record` | `dns:write` | D | `domain`, `name`, `type`, `content?` | Delete a specific non-NS/non-SOA DNS record. |

## 5. Security Advisor (`security:read`, `security:scan`)
| Tool | Scope | Op | Arguments | Description |
| :--- | :--- | :---: | :--- | :--- |
| `security_list_scans` | `security:read` | R | `{}` | Last 20 security audit scans & remaining daily quota (`50/day`). |
| `security_run_scan` | `security:scan` | C | `domain` | Run live SSL/TLS, 5 HTTP Security Headers, SPF, & DMARC audit (`0–100`, `50/day` WIB quota). |
| `security_delete_scan` | `security:scan` | D | `scan_id` (UUID) | Delete a saved Security Advisor scan owned by the user. |

## 6. Cloud Tools (`tools:run`)
| Tool | Scope | Op | Arguments | Description |
| :--- | :--- | :---: | :--- | :--- |
| `cloud_tools_run` | `tools:run` | R | `tool` (`dns`\|`ssl`\|`port-check`\|`looking-glass`\|`calculator`\|`domain-prices`\|`domain-requirements`\|`whois`), `target?`, `port?`, `monthly_visitors?`, `app_type?` | Run Deployaja network & domain diagnostics (`50/day` WIB quota). |

## 7. Activity Logs (`logs:read`)
| Tool | Scope | Op | Arguments | Description |
| :--- | :--- | :---: | :--- | :--- |
| `logs_list` | `logs:read` | R | `category?`, `query?`, `limit?` (`1–50`) | Read non-billing account activity logs within the rolling 2-day WIB window. |

## 8. Support Tickets (`support:read`, `support:write`)
| Tool | Scope | Op | Arguments | Description |
| :--- | :--- | :---: | :--- | :--- |
| `support_list_tickets` | `support:read` | R | `{}` | List all support tickets for the account. |
| `support_get_ticket` | `support:read` | R | `ticket_id` | Read ticket body & full reply history. |
| `support_create_ticket` | `support:write` | C | `subject`, `message`, `department?`, `priority?`, `resource_ref?` | Create a new support ticket (`max 5/min`). |
| `support_reply_ticket` | `support:write` | C | `ticket_id`, `message` | Reply to an active support ticket (`max 15/min`). |
| `support_update_ticket` | `support:write` | U | `ticket_id`, `status?` (`OPEN`\|`CLOSED`), `priority?` | Update ticket status or priority. |
| `support_delete_ticket` | `support:write` | D | `ticket_id` | Delete a support ticket and its messages. |

## 9. Profile, SSH Keys & Notifications (`settings:read`, `settings:write`)
| Tool | Scope | Op | Arguments | Description |
| :--- | :--- | :---: | :--- | :--- |
| `account_get_profile` | `settings:read` | R | `{}` | Read non-billing profile & notification preferences. |
| `account_update_profile` | `settings:write` | U | `full_name?`, `company_name?`, `phone_wa?`, non-billing notification toggles | Update non-billing profile & notification settings. |
| `ssh_keys_list` | `settings:read` | R | `{}` | List saved SSH public keys & `SHA256` fingerprints. |
| `ssh_keys_add` | `settings:write` | C | `label`, `public_key` | Validate OpenSSH public key & save to account (max 25 keys). |
| `ssh_keys_remove` | `settings:write` | D | `ssh_key_id` | Delete a saved SSH public key. |
| `notifications_list` | `settings:read` | R | `limit?` (`1–30`) | Read recent activity & security notifications (non-billing). |
| `notifications_mark_read` | `settings:write` | U | `{}` | Mark all in-app notifications as read. |
