<p align="right">
  <a href="../../README.en.md">← Home</a> &nbsp;|&nbsp; <a href="../03-agent-workflows.md">🇮🇩 Bahasa Indonesia</a> &nbsp;|&nbsp; <strong>🇬🇧 English</strong>
</p>

# 03 — End-to-End AI Agent Workflow Examples

Ready-to-use prompts and tool execution sequences once your AI Agent is connected to `https://deployaja.com/api/mcp`.

---

## Scenario 1 — Domain Security Audit & Automated DMARC/SPF DNS Fix
**Prompt to AI Agent:**
> "Check all my active domains on Deployaja, run Security Advisor on my primary domain, and if DMARC or SPF TXT records are missing in PowerDNS, create the recommended records and re-scan."

**Tool Call Sequence:**
1. `domains_list` → locate active domains on the account.
2. `security_run_scan` (`{"domain": "yourdomain.com"}`) → obtain score & findings.
3. `dns_list_records` (`{"domain": "yourdomain.com"}`) → inspect existing TXT records.
4. `dns_upsert_record` (`{"domain": "yourdomain.com", "name": "_dmarc", "type": "TXT", "content": "v=DMARC1; p=quarantine; pct=25; rua=mailto:info@yourdomain.com"}`).
5. `security_run_scan` → verify the improved score live.

---

## Scenario 2 — Deploy Website File + Enable HTTPS SSL + Inspect Error Logs
**Prompt to AI Agent:**
> "List my Hosting sites, update `index.html` with the new landing page, ensure Let's Encrypt SSL with Force HTTPS is enabled, and check the last 50 lines of `nginx_error`."

**Tool Call Sequence:**
1. `hosting_list_sites` → retrieve `service_id`.
2. `hosting_write_file` → save `index.html` under `public_html`.
3. `hosting_setup_ssl` (`{"service_id": "...", "force_https": true}`).
4. `hosting_read_logs` (`{"service_id": "...", "source": "nginx_error", "lines": 50}`).

---

## Scenario 3 — Open a VPS Firewall Port & Verify Rules
**Prompt to AI Agent:**
> "List my Cloud VPS instances, open TCP port 8080 in the firewall restricted to our office IP `203.0.113.10/32`, and confirm the rule is active."

**Tool Call Sequence:**
1. `vps_list` → retrieve `service_id`.
2. `vps_firewall_add_rule` (`{"service_id": "...", "protocol": "TCP", "port": "8080", "cidr": "203.0.113.10/32", "action": "ACCEPT", "description": "Office Staging"}`).
3. `vps_firewall_list` → verify the active firewall rule.

---

## Scenario 4 — Diagnose Outage & Open a Support Ticket Automatically
**Prompt to AI Agent:**
> "Check port 443 and SSL on my site via Cloud Tools, inspect the last 2 days of activity logs, and if recurring errors exist open a HIGH priority ticket to the Technical department."

**Tool Call Sequence:**
1. `cloud_tools_run` (`{"tool": "port-check", "target": "yourdomain.com", "port": 443}`).
2. `logs_list` (`{"limit": 20}`).
3. `support_create_ticket` (`{"department": "Teknis", "priority": "HIGH", "subject": "...", "message": "..."}`).

---

## Scenario 5 — Fetch a UI Desain Visual Style (151 Styles) & Deploy Laravel App Pro
**Prompt to AI Agent:**
> "Search the Deployaja UI Desain Visual catalog for a modern/minimalist style, fetch its `design.md` and `style.md` specs to guide my frontend build, then ensure my App Pro site is set to the `laravel` runtime, trigger Git deploy from `main`, install Composer dependencies, run database migrations, and optimize Laravel caches."

**Tool Call Sequence:**
1. `ui_styles_list` (`{"query": "minimalis", "category": "modern", "limit": 10}`) → pick the best `style_id` (e.g., `002-minimalis` or `001-flat-design`).
2. `ui_styles_get` (`{"style_id": "002-minimalis", "kind": "both"}`) → fetch full `design.md` & `style.md` visual tokens and layout specs.
3. `hosting_list_sites` → locate the `app-pro` site `service_id`.
4. `hosting_runtime_action` (`{"service_id": "...", "action": "switch_runtime", "runtime": "laravel"}`) → ensure the Laravel Full-Stack runtime is active.
5. `hosting_runtime_action` (`{"service_id": "...", "action": "git_deploy", "repo_url": "https://github.com/org/app.git", "branch": "main"}`) → pull the latest commit.
6. `hosting_run_command` in sequence: `composer_install` → `laravel_migrate` → `laravel_optimize` (`laravel_key`, `laravel_cache`, `npm_install`, and `npm_build` are also available).
