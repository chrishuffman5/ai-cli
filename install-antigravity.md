# Installing Antigravity CLI

This guide provides step-by-step instructions for installing the Google Antigravity CLI (`agy`) on Windows, macOS, and Linux. Antigravity CLI is Google's successor to Gemini CLI.

---

## 1. Prerequisites

Antigravity CLI is a native binary, so it has no runtime prerequisites (Node.js is not required). It supports 64-bit Windows, macOS, and Linux on amd64 and arm64.

*   **macOS / Linux:** `curl` or `wget` must be available for the installer script.
*   **Account:** A Google account (browser sign-in), a Gemini Enterprise / Google Cloud account, or a Gemini API key.

To ensure full compatibility with skills and tools that the agent may run, we still recommend installing Node.js, Python 3.12, and PowerShell 7.6+. See [install-cli.md](install-cli.md) for those commands.

---

## 2. Installing Antigravity CLI

### **Windows (PowerShell)**
```powershell
irm https://antigravity.google/cli/install.ps1 | iex
```
Installs to `%LOCALAPPDATA%\agy\bin\agy.exe`.

### **Windows (CMD)**
```cmd
curl -fsSL https://antigravity.google/cli/install.cmd -o install.cmd && install.cmd && del install.cmd
```

### **macOS / Linux**
```bash
curl -fsSL https://antigravity.google/cli/install.sh | bash
```
Installs to `~/.local/bin/agy`.

### **Installer Options**
*   `-d`, `--dir <path>`: Install to a different directory.
*   `--skip-path`: Do not modify your `PATH`.
*   `--skip-aliases`: Do not add shell aliases.

The installer exits without changes if `agy` is already installed. There is no official npm package.

---

## 3. Initialization & Verification

1.  **Run the CLI:**
    ```bash
    agy
    ```
2.  **Authenticate:** Follow the browser-based login flow to connect your Google account. Over SSH, the CLI prints an authorization URL instead; `agy acp --login` also signs in from the terminal by pasting a code.
3.  **Verify the version:**
    ```bash
    agy --version
    ```

---

## 4. Updating

Antigravity CLI updates itself in the background. To update manually:
```bash
agy update
```
To opt out of automatic updates, set `AGY_CLI_DISABLE_AUTO_UPDATE=true`.

---

## 5. Migrating from Gemini CLI

*   **Extensions:** Convert Gemini CLI extensions to Antigravity plugins with `agy plugin import gemini`.
*   **Context files:** Existing `GEMINI.md` and `AGENTS.md` files, including `~/.gemini/GEMINI.md`, keep working.
*   **Settings:** CLI settings live in `~/.gemini/antigravity-cli/settings.json`; global MCP servers in `~/.gemini/config/mcp_config.json`.

See the official [migration guide](https://antigravity.google/docs/cli/gcli-migration/).

---

## Troubleshooting

*   **Path Issues:** If the `agy` command is not found after installation, ensure the install directory (`~/.local/bin` on macOS/Linux, `%LOCALAPPDATA%\agy\bin` on Windows) is in your `PATH`, then restart your terminal. `agy install` reconfigures environment paths and shell settings.
*   **Sign-in problems:** Run `/logout` inside a session, then sign in again.
*   **More help:** [antigravity.google/docs/cli/troubleshooting](https://antigravity.google/docs/cli/troubleshooting/)
