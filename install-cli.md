# Install Prerequisites: Node.js, Python, and PowerShell 
## **Windows**
```powershell
# Install Node.js LTS
winget install OpenJS.NodeJS.LTS

# Install Python 3.12
winget install Python.Python.3.12

# Install PowerShell 7.6
winget install Microsoft.PowerShell
```

## **macOS**
The recommended method for macOS is using **Homebrew**.

1.  **Install Node.js, Python, and PowerShell:**
    ```bash
    # Install Node.js
    brew install node

    # Install Python 3.12
    brew install python@3.12

    # Install PowerShell
    brew install --cask powershell
    ```

# Github Copilot CLI
 ```powershell
npm install -g @github/copilot
  ```
# Codex CLI
 ```powershell
npm i -g @openai/codex@latest
  ```
# Claude Code CLI
 ```powershell
npm install -g @anthropic-ai/claude-code@latest
  ```
# Antigravity CLI
Native binary (no Node.js required); the command is `agy`.
 ```powershell
irm https://antigravity.google/cli/install.ps1 | iex
  ```
macOS / Linux:
 ```bash
curl -fsSL https://antigravity.google/cli/install.sh | bash
  ```

