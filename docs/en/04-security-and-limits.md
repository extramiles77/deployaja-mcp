<p align="right">
  <a href="../../README.en.md">← Home</a> &nbsp;|&nbsp; <a href="../04-security-and-limits.md">🇮🇩 Bahasa Indonesia</a> &nbsp;|&nbsp; <strong>🇬🇧 English</strong>
</p>

# 04 — Access Boundaries, Daily Quotas & Troubleshooting

## 1. MCP Access Boundaries

| Area | Policy |
| :--- | :--- |
| **Billing & Balance Page** | MCP tokens (`dpj_mcp_*`) have no access to `/dashboard/billing`, Credits balance, invoices, top-ups, or payment transactions (isolated via 7-Layer Defense-in-Depth). |
| **Token TTL & IP Allowlist** | Every token supports configurable expiry (`30`/`90`/`180`/`365` days or No Expiry), an optional IPv4/CIDR Allowlist (up to 20 entries), and automatic security email alerts on creation/revocation. |
| **Service & Scope Access** | Tokens are accepted exclusively at `https://deployaja.com/api/mcp` and strictly enforce the 20 granular Full CRUD scopes (`ON`/`OFF`) and optional service allowlist configured by the account owner. |
| **Service Deletion Confirmation & Sensitive Files** | Permanent service deletion (`vps_delete`, `hosting_delete_site`) requires the `vps:delete`/`hosting:delete` scope to be enabled plus exact name/domain confirmation parameters. Password/2FA changes and accessing sensitive files (`.env*`, `wp-config.php`, `.ssh/*`, `.git/*`, `*.pem`, `*.key`) are not permitted via MCP. |
| **Activity Audit Trail** | Every MCP tool execution is logged automatically in **Activity Logs** (`/dashboard/logs`) and the **AI MCP Access** panel (`/dashboard/ai-mcp`). |

## 2. Rate Limits & Anti-Bot Daily Quotas
- **Per-Token Rate Limit (RPM):** Configurable when creating or editing a token (`10`, `20`, `30`, or `60` requests/minute).
- **Security Advisor Daily Quota (`security_run_scan`):** Maximum **50 requests/day** per account — automatically resets daily at **00:00 WIB (`Asia/Jakarta`)**.
- **Cloud Tools Daily Quota (`cloud_tools_run`):** Maximum **50 requests/day** per account — automatically resets daily at **00:00 WIB (`Asia/Jakarta`)**.
- **Support Tickets:** Maximum `5` new tickets/minute & `15` replies/minute.

## 3. Common Troubleshooting

| Symptom / Error | Cause & Resolution |
| :--- | :--- |
| `401 Bearer token MCP tidak valid` / expired | Ensure the header is formatted as `Authorization: Bearer dpj_mcp_...` without extra whitespace, the token is not revoked, and its TTL has not expired — extend TTL via **Atur Scope** in `/dashboard/ai-mcp`. |
| `403 IP Allowlist Denied` | Your AI Agent host IP is not in the token's IPv4/CIDR Allowlist. Update the allowlist in `/dashboard/ai-mcp` → **Atur Scope**, or clear it to allow all IPs. |
| `403 MCP_ACCESS_DENIED` | The token was sent to a URL other than `https://deployaja.com/api/mcp`. Verify your MCP server URL is exact. |
| `Token MCP tidak memiliki scope "..."` | The required scope is currently `OFF`. Open `/dashboard/ai-mcp`, click **Atur Scope** on the active token, turn the scope `ON`, and save. |
| `429` Rate Limit / `50/hari` Daily Quota Reached | Wait 1 minute (for RPM limits) or wait for the automatic daily reset at `00:00 WIB` (for Security Advisor & Cloud Tools 50/day quotas). |
| `405 Method Not Allowed` on `GET /api/mcp` | The server uses Streamable HTTP `POST` JSON-RPC 2.0. Ensure your client is configured for `http` (`POST`) transport. |
