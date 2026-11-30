# AI CLI Quick Reference

A quick reference guide for the five major AI coding CLI tools.

## Index

| CLI | Vendor | Version | Install |
|-----|--------|---------|---------|
| [GitHub Copilot CLI](#github-copilot-cli) | GitHub | v1.0.117 | `npm install -g @github/copilot` |
| [OpenAI Codex CLI](#openai-codex-cli) | OpenAI | v0.172.0 | `npm install -g @openai/codex` |
| [Claude Code CLI](#claude-code-cli) | Anthropic | v2.1.332 | `npm install -g @anthropic-ai/claude-code` |
| [Gemini CLI](#gemini-cli) | Google | v0.71.1 | `npm install -g @google/gemini-cli` |
| [Pi Coding Agent](#pi-coding-agent) | Earendil | v1.7.0 | `npm install -g --ignore-scripts @earendil-works/pi-coding-agent` |

---

## GitHub Copilot CLI

**Version:** v1.0.117
**Vendor:** GitHub
**Documentation:** [docs.github.com/copilot](https://docs.github.com/en/copilot/how-tos/use-copilot-agents/use-copilot-cli)
**Command Reference:** [CLI Command Reference](https://docs.github.com/en/copilot/reference/cli-command-reference)
**Install:** `npm install -g @github/copilot`
**Requires:** GitHub Copilot subscription

GitHub Copilot CLI is a terminal-native AI coding agent that brings Copilot's agentic capabilities to the command line. It provides a chat interface for building, debugging, and understanding code. It can create and modify files, execute shell commands, interact with GitHub PRs/issues, and connect to external tools via MCP servers.

### Slash Commands

| Command | Description |
|---------|-------------|
| `/add-dir PATH` | Allow file access to a directory and load its skills (`.github/`, `.agents/`, `.claude/`) and agents (`.github/`, `.claude/`) as trusted configurations; with sandboxing enabled, also grants the sandbox access to the directory for the current session |
| `/after [DELAY PROMPT]`, `/after` | Schedule a non-recurring prompt, skill, or schedulable slash command; with no arguments, display the schedule manager; only available in experimental mode |
| `/agent` | Browse and select from available agents |
| `/app` | Open the current session in the GitHub Copilot app (requires version 1.1.3 or later), or show the download URL if the app is not installed |
| `/ask [QUESTION]`, `/btw [QUESTION]` | Ask a quick side question without adding to the conversation history; without a question, reopen the last side-question answer |
| `/allow-all [on\|off\|show]`, `/yolo [on\|off\|show]` | Enable all permissions (tools, paths, and URLs); aliases for `/permissions allow-all` |
| `/autopilot [OBJECTIVE]`, `/goal [OBJECTIVE]` | Start or refocus autopilot mode, optionally setting an objective or AI-credit cap |
| `/changelog [summarize] [VERSION\|last N\|since VERSION]`, `/release-notes [summarize] [VERSION\|last N\|since VERSION]` | Display the CLI changelog |
| `/chronicle <standup\|tips\|improve\|reindex\|skills create\|skills review\|skills status>` | Use session history tools and insights, including drafting, reviewing, and tracking repository skill proposals |
| `/clear [PROMPT]`, `/new [PROMPT]`, `/reset [PROMPT]` | Start a new conversation |
| `/clikit [COMPONENT]` | Preview CLI business components |
| `/collect-debug-logs [file\|gist\|share] [PATH]` | Collect debug logs to an archive, a GitHub gist, or upload them to GitHub (`share`) |
| `/compact [FOCUS-INSTRUCTIONS]` | Summarize conversation history to reduce context window usage, optionally focused by instructions |
| `/context` | Show context window token usage and visualization |
| `/copy` | Copy the last response to the clipboard |
| `/cwd`, `/cd [PATH]` | Change the working directory or display current directory |
| `/delegate [PROMPT]` | Delegate changes to a remote repository with an AI-generated pull request |
| `/diagnose [PROMPT]`, `/diagnose` | Analyze the current session log for errors and unexpected behavior, optionally focusing the diagnosis with a custom prompt |
| `/diff` | Review changes in the current directory; auto-switches to branch diff when the working tree is clean (experimental) |
| `/downgrade VERSION` | Download and restart into a specific CLI version; available for team accounts |
| `/env` | Show loaded environment details (instructions, MCP servers, skills, agents, plugins, LSPs, hooks, extensions) |
| `/every [INTERVAL] PROMPT`, `/every` | Schedule a recurring prompt, skill, or schedulable slash command for the current session; only available in experimental mode |
| `/exit`, `/quit` | Close the current session, or quit when it is the last open session; `/exit print` always tears down the CLI and offers to dump the transcript |
| `/extensions [manage\|mode]`, `/extension` | Manage CLI extensions |
| `/experimental [on\|off\|show]` | Toggle, set, or show experimental features |
| `/feedback`, `/bug` | Provide feedback about the CLI |
| `/fleet [PROMPT]` | Enable parallel subagent execution of parts of a task |
| `/fork [NAME]`, `/branch [NAME]` | Fork the current session into a new session, optionally with a name; only available in experimental mode |
| `/help` | Show help for interactive commands |
| `/ide` | Connect to an IDE workspace |
| `/init [suppress\|INSTRUCTIONS]` | Initialize Copilot custom instructions and agentic features for a repository; text after the command guides what is written, and `suppress` hides the startup reminder for the repository |
| `/instructions` | View and toggle custom instruction files |
| `/keep-alive [on\|off\|busy\|DURATION]`, `/caffeinate [on\|off\|busy\|DURATION]` | Prevent the machine from sleeping while the CLI is active, the agent is busy, or for a duration |
| `/limits` | Open the interactive response limits dialog |
| `/limits set max-ai-credits VALUE` | Set a soft maximum for AI Credits allowed per response |
| `/limits unset [max-ai-credits\|all]` | Remove a specific response limit, or all response limits |
| `/list-dirs` | Display all directories with file access permissions |
| `/login` | Log in to Copilot |
| `/logout` | Log out of Copilot |
| `/lsp [show\|test\|reload\|logs\|help] [SERVER-NAME]` | Manage language server configuration, including the live LSP services log panel |
| `/mcp [config\|list\|show\|add\|edit\|delete\|disable\|enable\|auth\|reload\|search] [SERVER-NAME]` | Manage MCP server configuration |
| `/model [--session\|--global\|--repo\|--local] [MODEL\|auto TIER]`, `/models` | Select the AI model, reasoning effort, or context window, optionally changing session, global, or repository settings |
| `/permissions [default\|assisted\|allow-all\|show]` | Switch between permission modes, or show the current mode |
| `/permissions reset` | Reset all in-memory tool and path approvals for the current session |
| `/plan [PROMPT]` | Create an implementation plan before coding |
| `/plugin` | Open the plugins dashboard |
| `/plugin install SOURCE` | Install a plugin from a marketplace spec, GitHub repository, git URL, or local path |
| `/plugin update PLUGIN[@MARKETPLACE]` | Update an installed plugin |
| `/plugin uninstall PLUGIN[@MARKETPLACE]` (aliases `remove`, `rm`) | Uninstall a plugin |
| `/plugin list` (alias `ls`) | List installed plugins |
| `/plugin marketplace add SOURCE` | Add a marketplace |
| `/plugin marketplace remove NAME` | Remove a marketplace |
| `/plugin marketplace list` | List registered marketplaces |
| `/plugin marketplace browse NAME` | Browse plugins in a marketplace |
| `/plugin marketplace update [NAME]` (alias `refresh`) | Re-fetch a marketplace's plugin catalog, or every registered marketplace when no name is given |
| `/pr [view\|create\|fix\|auto\|automerge]` | Manage pull requests for the current branch, including driving a pull request to green or merging it automatically |
| `/refine TEXT` | Rewrite a roughly composed prompt into a clear one for review |
| `/remote [on\|off]` | Show remote control status, enable remote steering, or end the remote connection |
| `/rename [NAME]` | Rename the current session (auto-generates a name if omitted) |
| `/research TOPIC` | Run deep research with GitHub search and web sources |
| `/reset-allowed-tools` | Reset the list of allowed tools |
| `/restart` | Restart the CLI, restoring all current live sessions |
| `/resume [SESSION-ID]`, `/continue [SESSION-ID]` | Switch to or resume a different session |
| `/review [PROMPT]` | Run the code review agent to analyze changes |
| `/rubber-duck [PROMPT]` | Consult the rubber duck agent for a second opinion on plans, code, and tests |
| `/sandbox [config\|status\|policy [COMMAND]\|enable\|disable]` | Manage sandbox restrictions on filesystem and network access, show its status or effective policy, or toggle it |
| `/sandbox ca [create\|trust\|rotate\|remove]` | Manage the sandbox's proxy certificate authority |
| `/search [QUERY]`, `/find [QUERY]` | Search the conversation timeline |
| `/move [branch\|task]` | Move uncommitted changes into a new Git worktree and switch to it; accepts a branch name, task description, or no argument to generate a branch name |
| `/security-review [PROMPT]` | Run a focused security review of active local code changes and return prioritized vulnerability findings with remediation suggestions |
| `/session [info\|checkpoints [n]\|files\|plan\|rename [NAME]\|cleanup\|prune\|delete [ID]\|delete-all]`, `/sessions [info\|checkpoints [n]\|files\|plan\|rename [NAME]\|cleanup\|prune\|delete [ID]\|delete-all]` | Show session information and manage sessions |
| `/settings [--repo\|--local] [show KEY\|KEY\|KEY VALUE]`, `/config [--repo\|--local] [show KEY\|KEY\|KEY VALUE]` | Open the settings editor, focus on or set a setting, or target repository settings |
| `/share [link\|off\|file\|html\|gist\|research] [...]`, `/export [...]` | Share the session by GitHub link, Markdown or HTML file, gist, or research report |
| `/skills` | Open the plugins dashboard on the Skills tab |
| `/skills list` | List all available skills |
| `/skills info NAME` | Show details of a specific skill |
| `/skills add [--project] <FILE\|URL\|DIRECTORY>` | Add a skill from a file, URL, or directory |
| `/skills remove <NAME\|DIRECTORY>` | Remove a skill by name, or unregister a custom skill directory |
| `/skills reload` | Reload skills from all directories |
| `/statusline`, `/footer` | Configure which items appear in the status line |
| `/streamer-mode`, `/on-air` | Toggle streamer mode to hide preview model names, quota details, prompt timestamps, and the update-available notice |
| `/subagents`, `/agents` | Configure default and per-agent subagent models |
| `/tasks` | View and manage tasks (subagents and shell commands) |
| `/terminal-setup` | Configure the terminal for multiline input support (`Shift`+`Enter` and `Ctrl`+`Enter`) |
| `/theme [default\|github\|dim\|high-contrast\|colorblind]` | View or set the color mode |
| `/tuikit [colors\|icons\|select\|tabbar]` | Preview TUIkit design-system components and color tokens |
| `/undo`, `/rewind` | Open the rewind picker to roll the session back to an earlier user turn, with options for conversation only or conversation and files |
| `/update`, `/upgrade` | Update the CLI to the latest version |
| `/usage` | Display session usage metrics and statistics, including per-model token totals |
| `/user [show\|list\|switch]` | Manage the current GitHub user |
| `/version` | Display version information and check for updates |
| `/vim` | Toggle Vim mode for the prompt box |
| `/voice [on\|off\|models\|devices]` | Toggle voice input, choose a voice model, or select an audio input device |
| `/worktree [branch\|task]` | Create and switch to a new Git worktree, leaving uncommitted changes behind in the current worktree |
| `/worktree new [PROMPT]` | Deprecated; start a new conversation in a new Git worktree (use `/new worktree` instead) |
| `/workflows` | Observe workflow runs, phases, agents, and progress |

---

## OpenAI Codex CLI

**Version:** v0.172.0
**Vendor:** OpenAI
**Documentation:** [developers.openai.com/codex/cli](https://developers.openai.com/codex/cli)
**Slash Commands Docs:** [Slash Commands Reference](https://developers.openai.com/codex/cli/slash-commands)
**Install:** `npm install -g @openai/codex`
**Requires:** ChatGPT Plus/Pro/Team/Edu/Enterprise or OpenAI API key

OpenAI Codex CLI is a lightweight, terminal-based coding agent that connects to OpenAI models (including GPT-5.4 and o-series reasoning models). It can read and understand your codebase, generate and edit code across multiple files, and execute shell commands in a sandboxed environment with configurable approval levels.

### Slash Commands

| Command | Description |
|---------|-------------|
| `/permissions` | Set what Codex can do without asking first |
| `/ide` | Include open files, current selection, and other IDE context |
| `/config` | Search and change terminal preferences |
| `/keymap` | Remap TUI keyboard shortcuts |
| `/vim` | Toggle Vim mode for the composer |
| `/setup-default-sandbox` | Set up the elevated agent sandbox (Windows only) |
| `/agents` | Open the agent command center |
| `/subagents` | Switch the active subagent thread |
| `/apps` | Browse apps (connectors) and insert them into your prompt |
| `/plugins` | Browse installed and discoverable plugins |
| `/hooks` | View and manage lifecycle hooks |
| `/clear` | Clear the terminal and start a fresh chat |
| `/rename` | Rename the current chat |
| `/archive` | Archive the current session |
| `/delete` | Permanently delete the current session |
| `/compact` | Summarize the visible chat to free tokens |
| `/copy` | Copy a response, code block, or quote |
| `/diff` | Show the Git diff, including files Git isn't tracking yet |
| `/exit` | Exit the CLI (same as `/quit`) |
| `/experimental` | Toggle experimental features |
| `/approve` | Approve one retry of a recent auto review denial |
| `/memories` | Configure memory use and generation |
| `/skills` | Browse and use skills |
| `/import` | Import Claude Code or Cursor setup, projects, and chats |
| `/feedback` | Send feedback or save a diagnostic ZIP |
| `/init` | Generate an `AGENTS.md` scaffold in the current directory |
| `/logout` | Sign out of Codex |
| `/mcp` | List configured Model Context Protocol (MCP) tools; add `verbose` for server details |
| `/mention` | Attach a file to the chat |
| `/model` | Choose the active model and reasoning effort, when available |
| `/presets` | Save and run prompts or slash commands |
| `/daybreak` | Toggle Daybreak when your account and model are eligible |
| `/voice` | Start or stop a voice conversation when available |
| `/fast` | Toggle a Fast service tier when the model catalog exposes one |
| `/plan` | Switch to plan mode and optionally send a prompt |
| `/goal` | Set, edit, pause, resume, view, or clear a task goal |
| `/ps` | Show background terminals and their recent output |
| `/stop` | Stop all background terminals |
| `/fork` | Fork the current chat into a new chat |
| `/app` | Continue the current session in the ChatGPT desktop app |
| `/side`, `/btw` | Start an ephemeral side chat |
| `/raw` | Toggle raw scrollback mode |
| `/resume` | Resume a saved chat from your session list |
| `/new` | Start a new chat inside the same CLI session |
| `/quit` | Exit the CLI |
| `/review` | Ask Codex to review your working tree |
| `/status` | Display session configuration and token usage |
| `/usage` | View account token usage or use a rate-limit reset |
| `/debug-config` | Print config layer and requirements diagnostics |
| `/statusline` | Configure TUI status-line fields interactively |
| `/title` | Configure terminal window or tab title fields interactively |
| `/theme` | Choose a syntax-highlighting theme |
| `/pets`, `/pet` | Choose or hide a terminal pet |
| `/tui` | Choose the terminal mode for the next launch |
| `/export` | Export the conversation as Markdown |
| `/recap` | Generate a summary of the current conversation |
| `/cd` | Change the session's working directory |
| `/pwd`, `/cwd` | Show the working directory |
| `/worktree` | Start or continue a chat in a managed Git worktree |
| `/daemon` | Open background server controls |
| `/warnings` | View retained warnings and diagnostics |

---

## Claude Code CLI

**Version:** v2.1.332
**Vendor:** Anthropic
**Documentation:** [code.claude.com/docs](https://code.claude.com/docs/en/overview)
**Commands Docs:** [Built-in Commands](https://code.claude.com/docs/en/commands)
**Install:** `npm install -g @anthropic-ai/claude-code`
**Requires:** Anthropic API key or Claude Pro/Max subscription

Claude Code is an agentic coding tool by Anthropic that lives in your terminal, IDE, desktop app, and browser. It reads your codebase, edits files, runs commands, and integrates with development tools. It supports MCP for external integrations, CLAUDE.md instruction files, custom skills, hooks, plugins, and agent teams for parallel work.

### Slash Commands

| Command | Description |
|---------|-------------|
| `/add-dir <path>` | Add a new working directory to the current session |
| `/advisor [model\|off]` | Enable or disable the advisor tool that consults a second model; accepts `fable`, `opus`, `sonnet`, or a full model ID; without an argument, opens a picker |
| `/agents` | Print guidance to ask Claude to create or manage subagents, or edit `.claude/agents/` or `~/.claude/agents/` directly; v2.1.197 and earlier opened an interactive manager |
| `/artifact-capabilities` | Load reference material for the runtime capabilities available to published artifacts |
| `/artifact-diagramming` | Load diagramming guidance for Claude artifacts; requires v2.1.221 or later |
| `/artifacts` | List artifacts you own or that are shared with you, then attach one, open it in a browser, or copy its link |
| `/auto-mode-setup` | Draft auto mode environment entries from the project and recent sessions, then review and save them to user settings |
| `/autocompact [auto\|<tokens>]` | Set or inspect the auto-compact context-window threshold; requires v2.1.221 or later |
| `/autofix-pr [prompt]` | Spawn a web session that auto-fixes CI failures and review feedback on your PR |
| `/background [prompt]`, `/bg [prompt]` | Detach the current session to run as a background agent |
| `/batch <instruction>` | Skill command to orchestrate large-scale, parallel codebase changes |
| `/btw [question]` | Ask a quick side question without adding to the conversation, or reopen the most recent side-question overlay when no question is provided |
| `/branch [name]` | Create a branch of the current conversation |
| `/claude-api [migrate\|upgrade\|api-version\|managed-agents-onboard\|managed-agents-secure\|prompt-audit\|cost-optimize\|latency-optimize\|build-eval\|hillclimb\|preserved-thinking-migration]` | Skill command to load Claude API and Managed Agents reference material, migrate model usage, upgrade the Anthropic SDK, manage API versions, onboard or secure a Managed Agent, audit prompts for older-model instructions, profile API spend, propose latency optimizations, build an eval set, iteratively improve an app against an existing eval, or migrate preserved thinking |
| `/claude-approvals [what to change or explain]` | Skill command to edit, explain, or tune a Claude Approvals policy file or classifier; requires Claude Code v2.1.331 or later and feature-flag fetching |
| `/cd <path>` | Move the current session to a new working directory |
| `/chrome` | Configure Claude in Chrome settings |
| `/claude-in-chrome [task]` | Carry out a browser task through Claude in Chrome when the integration is enabled |
| `/clear [name]`, `/reset [name]`, `/new [name]` | Start a new conversation with empty context |
| `/color [color\|default]` | Set the prompt bar color for the current session |
| `/compact [instructions]` | Compact conversation with optional focus instructions |
| `/config [key=value ...]`, `/settings` | Open the Settings interface or set one or more settings directly |
| `/context [all]` | Visualize current context usage as a colored grid |
| `/copy [N]` | Copy the last assistant response to clipboard |
| `/cost` | Alias for `/usage` |
| `/code-review [low\|medium\|high\|xhigh\|max\|ultra] [--fix] [--comment] [--max-findings n\|all\|default] [pr#\|branch\|path]` | Skill command to review the current diff or a specified PR, branch, or path for correctness bugs and cleanup opportunities; optionally limit findings |
| `/dataviz [request]` | Skill command with design guidance for charts, graphs, and dashboards |
| `/debug [description]` | Skill command to enable debug logging and troubleshoot issues |
| `/deep-research <question>` | Workflow command to fan out web searches, cross-check sources, and synthesize a cited report |
| `/design [brief]` | Skill command to draft UI mockups, screen flows, landing pages, or posters as artboards on a single canvas |
| `/design consent`, `/design revoke` | Grant Claude access to Claude Design, or withdraw it |
| `/design-login` | Authorize design-system access for `/design-sync` with your claude.ai account |
| `/design-sync [hint]` | Skill command to convert a repo's React design system and upload it to Claude Design |
| `/desktop`, `/app` | Continue the current session in the Claude Code Desktop app |
| `/diff` | Open an interactive diff viewer showing uncommitted changes |
| `/doctor [prompt-audit [path]]`, `/checkup` | Diagnose installation, settings, extension, and `CLAUDE.md` issues, or audit instructions with `prompt-audit` |
| `/effort [level\|auto\|status\|ultracode [on\|off]]` | Set or inspect model effort, or enable or disable Ultracode |
| `/exit`, `/quit` | Exit the CLI |
| `/export [filename]` | Export the current conversation as plain text |
| `/fast [on\|off]` | Toggle fast mode on or off |
| `/feedback [report]` | Send product feedback with an optional report and session context |
| `/bug [report]`, `/share` | Report a bug or share the conversation, choosing how much history to include; first-party sessions send it to Anthropic and other providers create a local feedback archive |
| `/fewer-permission-prompts` | Skill command to add a prioritized allowlist and reduce permission prompts |
| `/focus` | Toggle focus view in fullscreen rendering |
| `/fork [prompt]` | Copy the conversation into a separate background session while the current session continues |
| `/goal [condition\|clear]` | Set, view, or clear a goal that Claude keeps working toward across turns |
| `/heapdump` | Write a JavaScript heap snapshot to help diagnose memory issues |
| `/help` | Show help and available commands |
| `/hooks` | View hook configurations for tool events |
| `/ide` | Manage IDE integrations and show status |
| `/import [codex\|gemini\|cursor] [--dry-run] [--yes]` | Import instructions, MCP servers, commands, subagents, and skills from OpenAI Codex, Gemini CLI, or Cursor |
| `/output-style [style]` | List output styles or switch to one |
| `/init` | Initialize project with a CLAUDE.md guide |
| `/insights` | Generate a report analyzing your Claude Code sessions |
| `/install-github-app` | Set up the Claude GitHub Actions app |
| `/install-slack-app` | Install the Claude Slack app |
| `/keybindings` | Open or create your keybindings configuration file |
| `/list-agents`, `/peers` | List subagents, agent-team teammates, and other Claude Code sessions available for cross-session messaging |
| `/login` | Sign in to your Anthropic account |
| `/logout` | Sign out from your Anthropic account |
| `/loop [interval] [prompt]`, `/proactive [interval] [prompt]` | Skill command to run a prompt repeatedly while the session stays open |
| `/mcp [reconnect (<server>\|all)\|enable\|disable [<server>\|all]]` | Manage MCP server connections and OAuth; reconnect, enable, or disable a server or all servers |
| `/memory` | Edit CLAUDE.md memory files |
| `/mobile`, `/ios`, `/android` | Show a QR code to download the Claude mobile app |
| `/model [model]` | Select or change the AI model |
| `/passes` | Share a free week of Claude Code with friends |
| `/permissions`, `/allowed-tools` | View or update permissions |
| `/plan [description]` | Enter plan mode directly from the prompt |
| `/plugin [subcommand]` | Manage Claude Code plugins |
| `/plugin-authoring` | Load the reference for writing a Claude Code plugin mod; requires v2.1.287 or later |
| `/powerup` | Launch quick interactive lessons for Claude Code features |
| `/pr-comments [PR]` | Removed in v2.1.91 (ask Claude directly to view pull request comments) |
| `/privacy-settings` | View and update privacy settings |
| `/radio` | Open Claude FM lo-fi radio in your browser |
| `/rate-limit-options` | Show ways to keep working after reaching a claude.ai usage limit; type the command in full because it does not appear in the command menu |
| `/recap` | Generate a one-line summary of the current session |
| `/release-notes` | View the full changelog |
| `/restart` | Restart Claude Code and resume the current session, applying an installed update; alias for `/update` |
| `/reload-plugins [--force]` | Reload all active plugins, optionally forcing MCP tool changes that invalidate the prompt cache |
| `/reload-skills` | Re-scan skill and command directories without restarting |
| `/remote-control`, `/rc` | Make session available for remote control from claude.ai |
| `/remote-env` | Configure the default remote environment |
| `/rename [name]` | Rename the current session |
| `/resume [session]`, `/continue [session]` | Resume a conversation by ID or name, or open the session picker |
| `/review [low\|medium\|high\|xhigh\|max\|ultra] [--fix] [--comment] [pr#\|branch\|path]` | Alias for `/code-review`, reviewing the current diff or a specified PR, branch, or path |
| `/rewind`, `/checkpoint`, `/undo` | Rewind conversation and/or code to a previous point |
| `/run` | Skill command to launch and drive your project app to verify changes in the running app |
| `/run-skill-generator` | Skill command to teach `/run` and `/verify` how to build, launch, and drive your project app |
| `/sandbox` | Toggle sandbox mode |
| `/schedule [description]`, `/routines [description]` | Create, update, list, or run routines |
| `/scroll-speed` | Adjust mouse wheel scroll speed interactively |
| `/security-review` | Analyze pending changes for security vulnerabilities |
| `/skill-doctor` | Show what each skill costs in context and how often it gets used |
| `/setup-bedrock` | Configure Amazon Bedrock authentication and model settings |
| `/setup-vertex` | Configure Google Vertex AI authentication and model settings |
| `/ship [level] [pr] [+bot]` | Skill command to commit and push work, open a GitHub pull request when needed, review the change, and watch the pull request for feedback and failing checks; `/ship stop` ends the watch |
| `/ship:review` | Alias for `/code-review` |
| `/simplify [target]` | Skill command to review changed code for cleanup opportunities and apply fixes |
| `/skills` | List available skills |
| `/slides [brief]` | Skill command to create a presentation as a Claude Slides artifact; requires v2.1.265 or later |
| `/stats` | Alias for `/usage`, opening on the Stats tab |
| `/status` | Show version, model, account, and connectivity |
| `/statusline` | Configure Claude Code's status line |
| `/steward [pr] [+bot]` | Skill command to watch an open GitHub pull request and push fixes for review feedback and failing checks without running the review first; `/steward stop` ends the watch |
| `/stickers` | Order Claude Code stickers |
| `/stop` | Stop the current background session while preserving its transcript and worktree |
| `/subtask <task>` | Spawn a forked background subagent that inherits the full conversation and reports its result back to the current session |
| `/tasks`, `/bashes` | List and manage background tasks |
| `/team-onboarding` | Generate a team onboarding guide from recent Claude Code usage |
| `/teleport`, `/tp` | Pull a Claude Code on the web session into your local terminal |
| `/terminal-setup` | Configure terminal keybindings |
| `/theme` | Change the color theme |
| `/tui [classic\|fullscreen]` | Set the terminal UI renderer and relaunch with the current conversation |
| `/ultraplan <prompt>` | Removed; use plan mode instead |
| `/ultrareview [PR or branch]` | Run a deep multi-agent code review in a cloud sandbox; `/code-review ultra` is the preferred invocation |
| `/update-config [request]` | Skill command to describe a settings change for Claude to apply to the matching `settings.json` file |
| `/upgrade` | Open the upgrade page for a higher plan tier |
| `/usage` | Show session cost, plan usage limits, and activity stats |
| `/usage-credits` | Configure usage credits to keep working when you hit a limit; previously `/extra-usage` |
| `/vim` | Removed in v2.1.92 (toggle editor mode through `/config`) |
| `/verify` | Skill command to confirm a code change works by building, running, and observing the app |
| `/voice [hold\|tap\|off]` | Toggle voice dictation or enable a specific mode |
| `/web-setup` | Connect your GitHub account to Claude Code on the web |
| `/whiteboard [brief]` | Skill command to create a whiteboard from a brief as a Claude Whiteboards artifact; requires Claude Code v2.1.323 or later and an available Whiteboards template |
| `/workflow-authoring` | Skill command to load reference material for writing and editing dynamic workflow scripts |
| `/workflows` | Open the workflow progress view to watch, pause, resume, or save workflows |

---

## Gemini CLI

**Version:** v0.71.1
**Vendor:** Google
**Documentation:** [geminicli.com/docs](https://geminicli.com/docs/)
**Commands Docs:** [Commands Reference](https://geminicli.com/docs/reference/commands)
**Install:** `npm install -g @google/gemini-cli`
**Requires:** Google account (free tier: 60 req/min, 1,000 req/day) or Gemini API key

Gemini CLI is an open-source AI agent by Google that brings the power of Gemini models directly into the terminal. It features a 1M token context window, built-in tools for file operations, shell command execution, Google Search grounding, and web fetching. It supports MCP for custom integrations, hooks, agent skills, and session management with conversation checkpoints.

### Slash Commands

| Command | Description |
|---------|-------------|
| `/about` | Show version info; share it when filing issues |
| `/agents` | Manage local and remote subagents |
| `/auth` | Open a dialog that lets you change the authentication method |
| `/bug` | File an issue about Gemini CLI; text after `/bug` becomes the issue headline |
| `/chat` | Alias for `/resume`, with the same session browser and checkpoint subcommands |
| `/clear` | Clear the conversation context and visible terminal screen, history, and scrollback, then start a new session |
| `/commands` | Manage custom slash commands loaded from `.toml` files, including listing and reloading definitions |
| `/compress` | Replace the entire chat context with a summary |
| `/copy` | Copy the last output produced by Gemini CLI to your clipboard |
| `/directory` (or `/dir`) | Manage workspace directories for multi-directory support |
| `/docs` | Open Gemini CLI documentation in your browser |
| `/editor` | Open a dialog for selecting supported editors |
| `/extensions` | Manage extensions |
| `/help` (or `/?`) | Display help information about Gemini CLI, including available commands |
| `/hooks` | Manage hooks to intercept and customize behavior |
| `/ide` | Manage IDE integration |
| `/init` | Analyze the current directory and generate a tailored `GEMINI.md` context file for project-specific instructions |
| `/mcp` | Manage configured Model Context Protocol (MCP) servers |
| `/memory` | Manage the AI's instructional context loaded from `GEMINI.md` files |
| `/model` | Manage model configuration |
| `/permissions` | Manage folder trust settings and other permissions |
| `/plan` | Switch to Plan Mode and view the current plan if one has been generated |
| `/policies` | Manage policies |
| `/privacy` | Display the Privacy Notice and consent preferences |
| `/quit` (or `/exit`) | Exit Gemini CLI |
| `/restore [tool_call_id]` | Restore project files to their state before a tool was executed, or list available checkpoints |
| `/resume` | Browse and resume previous conversation sessions, and manage manual chat checkpoints |
| `/rewind` | Navigate backward through conversation history and potentially revert chat state or file changes |
| `/settings` | Open the settings editor to view and modify Gemini CLI settings |
| `/shells` (or `/bashes`) | Toggle the background shells view |
| `/setup-github` | Set up GitHub Actions to triage issues and review PRs with Gemini |
| `/skills` | Manage Agent Skills for specialized workflows |
| `/stats` | Display detailed statistics for the current Gemini CLI session |
| `/terminal-setup` | Configure terminal keybindings for multiline input |
| `/theme` | Open a dialog that lets you change the visual theme |
| `/tools` | Display a list of tools that are currently available |
| `/upgrade` | Open the Gemini Code Assist upgrade page |
| `/vim` | Toggle vim mode on or off |

---

## Pi Coding Agent

**Version:** v1.7.0
**Vendor:** Earendil
**Documentation:** [pi.dev/docs](https://pi.dev/docs/latest)
**Commands Docs:** [Slash Commands](https://pi.dev/docs/latest/slash-commands)
**Install:** `npm install -g --ignore-scripts @earendil-works/pi-coding-agent`
**Requires:** API key or OAuth login for a supported provider (Anthropic, OpenAI, Google, Azure, Bedrock, OpenRouter, and more), or a local model (e.g. Ollama)

Pi is an open-source, minimal terminal coding agent harness. Its core stays small and is extended through extensions, skills, prompt templates, and themes, which can be bundled and shared as Pi packages via npm or git. It runs as an interactive TUI, in print/JSON mode for scripts, over RPC, or embedded via an SDK, supports 15+ model providers with mid-session model switching, and stores sessions as trees that can be branched, exported, or shared.

### Slash Commands

| Command | Description |
|---------|-------------|
| `/settings` | Open settings |
| `/model [provider/model]` | Select a model |
| `/thinking [level]` | Set the thinking level |
| `/scoped-models` | Configure the models used by interactive cycling |
| `/login [provider]` | Add provider authentication |
| `/logout` | Remove provider authentication |
| `/llama` | Manage models on the configured llama.cpp router |
| `/new` | Start a new session |
| `/resume` | Resume another session |
| `/name [name]` | Set the session display name, or show the current name when omitted |
| `/session` | Show current session information and statistics |
| `/tree` | Navigate the session tree |
| `/fork` | Create a new session from an earlier user message |
| `/clone` | Duplicate the current session at its current position |
| `/compact [instructions]` | Compact the current context, optionally with custom instructions |
| `/import <path>` | Import a JSONL session, preserving its ID and working directory |
| `/copy` | Copy the last assistant message |
| `/export [path]` | Export the session as HTML or JSONL |
| `/share` | Upload the session and return a viewer link |
| `/bug [description]` | Prepare a private bug report for the Pi developers |
| `/trust` | Save a project trust decision for future Pi processes |
| `/mcp` | Manage MCP servers: sign in, reconnect, enable or disable, and change exposure |
| `/reload` | Reload keybindings, extensions, skills, templates, themes, and context files |
| `/hotkeys` | Show active keyboard shortcuts |
| `/changelog` | Show changelog entries |
| `/quit` | Quit Pi |

Extensions, prompt templates (`/template-name`), and skills (`/skill:name`) can add more commands.

---

## Documentation Sources

All content sourced exclusively from official vendor documentation:

- **GitHub:** [docs.github.com/copilot](https://docs.github.com/en/copilot/reference/cli-command-reference)
- **OpenAI:** [developers.openai.com/codex](https://developers.openai.com/codex/cli/slash-commands)
- **Anthropic:** [code.claude.com/docs](https://code.claude.com/docs/en/commands)
- **Google:** [geminicli.com/docs](https://geminicli.com/docs/reference/commands)
- **Earendil:** [pi.dev/docs](https://pi.dev/docs/latest/slash-commands)
