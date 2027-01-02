<div align="center">
  <a href="https://deployaja.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="./assets/deployaja-mascot-light.png" />
      <source media="(prefers-color-scheme: light)" srcset="./assets/deployaja-mascot-dark.png" />
      <img src="./assets/deployaja-mascot-dark.png" alt="Deployaja.com Mascot Logo" width="150" />
    </picture>
  </a>

  <h1>Deployaja User MCP</h1>
  <p><strong>End-to-End AI Agent Connection Guide for Deployaja.com Dashboard (Full CRUD)</strong></p>

  <p>
    <a href="./README.md"><img src="https://img.shields.io/badge/Switch%20to-🇮🇩%20Bahasa%20Indonesia-F4F4F5?style=for-the-badge" alt="Switch to Bahasa Indonesia" /></a>
    <a href="./README.en.md"><img src="https://img.shields.io/badge/Language-🇬🇧%20English%20(Active)-111111?style=for-the-badge" alt="English" /></a>
  </p>

  <p>
    <a href="https://deployaja.com/dashboard/ai-mcp"><img src="https://img.shields.io/badge/MCP%20Endpoint-deployaja.com%2Fapi%2Fmcp-111111?style=flat-square" alt="MCP Endpoint" /></a>
    <a href="https://modelcontextprotocol.io"><img src="https://img.shields.io/badge/Protocol-Streamable%20HTTP%20JSON--RPC%202.0-0F766E?style=flat-square" alt="Protocol" /></a>
    <a href="./docs/en/02-tools-reference.md"><img src="https://img.shields.io/badge/Full%20CRUD-58%20Tools%20%7C%2020%20Scopes-2563EB?style=flat-square" alt="58 Tools | 20 Scopes" /></a>
    <a href="./docs/en/04-security-and-limits.md"><img src="https://img.shields.io/badge/Billing%20Page-Excluded-DC2626?style=flat-square" alt="Billing Excluded" /></a>
  </p>
</div>

---

Official public guide to connect **AI Agents & AI IDEs** (*Antigravity, Cursor, Claude Desktop, Claude Code CLI, Windsurf, Cline, OpenAI Agents,* or custom JSON-RPC clients) to your **[Deployaja.com](https://deployaja.com)** member account over **Model Context Protocol (MCP) Streamable HTTP v3.1**.

> **Access Overview:** An MCP token (`dpj_mcp_*`) grants your AI Agent full **Create, Read, Update & Delete (CRUD)** control across all operational member dashboard features (**Cloud VPS, Shared/App Hosting, Domains & DNS, UI Desain Visual 151 Styles, Security Advisor, Cloud Tools, Activity Logs, Support Tickets, Profile, SSH Keys, & Notifications**), **excluding the Billing & Balance page**.

---

## 1. Quickstart (Connect in 3 Minutes)

### Step 1 — Create an MCP Token in Deployaja Dashboard
1. Sign in to [https://deployaja.com/dashboard/ai-mcp](https://deployaja.com/dashboard/ai-mcp).
2. Under **Buat Token MCP Baru** (Create New MCP Token), enter a **Token Name** (e.g., `Claude`, `Codex`, `Antigravity`, `Cursor`, `Muse`, `Gemini`, `Deepseek`, etc.).
3. Select a **Rate Limit (RPM)** (`10` / `20` / `30` / `60` req/min).
4. Under **Granular Permission Scopes (No Billing/Balance Access)**:
   - By **default, all 20 non-billing CRUD scopes are `ON` (Active)**.
   - You can manually toggle any scope (`READ` / `WRITE` / `DELETE`) `OFF` or `ON` before creating the token, or edit scopes at any time on an active token via **Atur Scope** (Edit Scopes).
5. *(Optional)* Restrict the token to specific services, or leave it unselected to allow all non-billing services owned by your account.
6. Configure **7-Layer Defense-in-Depth**: pick a **Token TTL** (`30`/`90`/`180`/`365` days or No Expiry), optionally set an **IP / CIDR Allowlist** (with 1-click `+ IP Saya`), keep **Security Email Alerts** `ON`, and complete the **Cloudflare Turnstile** check.
7. Click **Buat Token MCP** and copy the `dpj_mcp_...` token immediately (shown once).

### Step 2 — Configure Your AI Agent / IDE

**Universal Configuration (`Antigravity`, `Cursor`, `Claude Desktop`, `Windsurf`, `Cline`):**

```json
{
  "mcpServers": {
    "deployaja": {
      "url": "https://deployaja.com/api/mcp",
      "headers": {
        "Authorization": "Bearer dpj_mcp_REPLACE_WITH_YOUR_TOKEN"
      }
    }
  }
}
```

**Claude Code CLI:**

```bash
claude mcp add --transport http deployaja https://deployaja.com/api/mcp \
  --header "Authorization: Bearer dpj_mcp_REPLACE_WITH_YOUR_TOKEN"
```

### Step 3 — Verify Connection End-to-End

```bash
export DEPLOYAJA_MCP_TOKEN="dpj_mcp_REPLACE_WITH_YOUR_TOKEN"
bash configs/test-mcp.sh
```

Or run a quick check with `curl`:

```bash
curl -sS -X POST https://deployaja.com/api/mcp \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer dpj_mcp_REPLACE_WITH_YOUR_TOKEN" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}'
```

---

## 2. All 20 Granular CRUD Scopes (All `ON` by Default)

| Group | Scope | Access | Summary |
| :--- | :--- | :---: | :--- |
| **Overview** | `dashboard:read` | Read | Active services summary, 151 UI Desain Visual styles (`design.md`/`style.md`), latest security score, daily quota, & non-billing logs |
| **Cloud VPS** | `vps:read` | Read | List VPS instances, specs/IP/OS details, & firewall rules |
| **Cloud VPS** | `vps:write` | Write | `start`/`stop`/`restart` VPS, rename VPS, add/delete inbound firewall rules, & toggle auto-renew |
| **Cloud VPS** | `vps:delete` | Delete | Permanently delete/terminate an owned Cloud VPS (requires `confirm_name`) |
| **Hosting** | `hosting:read` | Read | List sites, details, file explorer, safe file read, backup snapshots, & live logs |
| **Hosting** | `hosting:deploy` | Write | Create folders, write/rename/delete files, update config, switch domain, switch runtime (7 options), backup/restore, Git deploy, SSL, & WordPress actions |
| **Hosting** | `hosting:exec` | Write | Verified App Pro build/migrate presets (`npm_install`, `npm_build`, `composer_install`, `laravel_key`, `laravel_migrate`, `laravel_cache`, `laravel_optimize`) |
| **Hosting** | `hosting:delete` | Delete | Permanently delete a Hosting site & clean up linked DNS records (requires `confirm_domain`) |
| **Domains & DNS** | `domains:read` | Read | List active domains, details, nameservers, expiry, & transfer lock status |
| **Domains & DNS** | `domains:write` | Write | Update nameservers, registrar transfer lock, & toggle auto-renew |
| **Domains & DNS** | `dns:read` | Read | Read all DNS records (PowerDNS / active domain zones) |
| **Domains & DNS** | `dns:write` | Write | Add, update, apply presets, & delete DNS records (`A`, `AAAA`, `CNAME`, `TXT`, `MX`, `SRV`, `CAA`) |
| **Security & Tools** | `security:read` | Read | Last 20 Security Advisor scan results & findings |
| **Security & Tools** | `security:scan` | Write | Run live SSL/Headers/SPF/DMARC scans (50 requests/day WIB quota) & delete saved scans |
| **Security & Tools** | `tools:run` | Read | Run Cloud Tools diagnostics (WHOIS/RDAP, DNS, SSL, Port, Looking Glass, Calculator; 50 requests/day WIB quota) |
| **Security & Tools** | `logs:read` | Read | Read account Activity Logs (rolling 2-day WIB window, non-billing) |
| **Support** | `support:read` | Read | List support tickets & read ticket conversation history |
| **Support** | `support:write` | Write | Create tickets, reply, update status/priority, & delete support tickets |
| **Settings** | `settings:read` | Read | Read non-billing account profile, SSH keys, & notifications |
| **Settings** | `settings:write` | Write | Update non-billing profile, add/remove SSH keys, & mark notifications as read |

---

## 3. Access Boundaries

- **Billing & Balance Page:** `/dashboard/billing`, Credits balance, invoices, top-ups, and payment transactions are excluded from MCP.
- **Purchases, Promos & Affiliates:** Paid service purchases, promo redemptions, and affiliate payouts are only available via the main dashboard browser session.
- **Auth Credentials & Sensitive Files:** Password/2FA changes and reading/modifying/deleting sensitive files (`.env*`, `wp-config.php`, `.ssh/*`, `.git/*`, `*.pem`, `*.key`) are unavailable via MCP.

---

## 4. Documentation Map & Config Templates

| File (🇬🇧 English) | File (🇮🇩 Bahasa Indonesia) | Contents |
| :--- | :--- | :--- |
| [`README.en.md`](./README.en.md) | [`README.md`](./README.md) | Main overview & 3-minute Quickstart |
| [`docs/en/01-quickstart.md`](./docs/en/01-quickstart.md) | [`docs/01-quickstart.md`](./docs/01-quickstart.md) | Per-client setup guides (Antigravity, Cursor, Claude, Windsurf, Cline, HTTP) |
| [`docs/en/02-tools-reference.md`](./docs/en/02-tools-reference.md) | [`docs/02-tools-reference.md`](./docs/02-tools-reference.md) | Complete reference of all 58 MCP CRUD tools + argument schemas & JSON-RPC examples |
| [`docs/en/03-agent-workflows.md`](./docs/en/03-agent-workflows.md) | [`docs/03-agent-workflows.md`](./docs/03-agent-workflows.md) | End-to-end AI Agent workflows & ready-to-use prompts |
| [`docs/en/04-security-and-limits.md`](./docs/en/04-security-and-limits.md) | [`docs/04-security-and-limits.md`](./docs/04-security-and-limits.md) | Access boundaries, RPM limits, 50/day WIB quota, & troubleshooting |
| [`llms.txt`](./llms.txt) | [`llms.txt`](./llms.txt) | Structured summary optimized for direct AI Agent ingestion |
| [`configs/`](./configs/) | [`configs/`](./configs/) | Ready-to-use JSON configs & shell scripts (`antigravity.json`, `cursor.json`, `claude-desktop.json`, `windsurf.json`, `claude-code.sh`, `test-mcp.sh`) |

---

<div align="center">
  <sub>Maintained by <strong>PT Aksara Langit Digital</strong> · <a href="https://deployaja.com">deployaja.com</a> · <code>info@deployaja.com</code></sub>
</div>
