# PJ

PowerShell project and global command launcher. Register projects or shell aliases once, then launch them from anywhere with a single shortcut.

```text
██████╗      ██╗
██╔══██╗     ██║
██████╔╝     ██║
██╔═══╝ ██   ██║
██║     ╚█████╔╝
╚═╝      ╚════╝  PowerShell Project & Shortcut Launcher
```

## Features

- **Project Launcher**: Automatically cd into a project directory and run your dev stack (`code .`, `npm run dev`, Docker, etc.).
- **Global Aliases**: Create reusable commands that execute in your current directory without switching paths.
- **Argument Forwarding**: Pass trailing flags and arguments to shortcuts seamlessly.
- **Interactive Prompts**: Call any command without arguments (`pj add`, `pj save`, `pj alias`, `pj edit`, `pj rm`) to launch an interactive menu.
- **Safe Storage**: Atomic JSON writes with automatic `.bak` backups to prevent data loss.
- **Command Protection**: Warns you if a shortcut name shadows an existing PowerShell cmdlet or system executable.

## Installation

Clone the repository and run the setup script:

```powershell
git clone https://github.com/indraprhmbd/PJ.git
cd PJ
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
.\install.ps1
. $PROFILE
```

## Quick Start

### 1. Register a Project

#### Specify a path explicitly:
```powershell
pj add myapp D:\Projects\myapp "code ."
```

#### Or register from inside the project folder:
```powershell
cd D:\Projects\myapp
pj save myapp "npm run dev"
```

#### Interactive registration:
```powershell
pj add
pj save
```

#### Launch from anywhere:
```powershell
myapp
```

---

### 2. Global Aliases (No Fixed Path)

Aliases execute commands directly in whichever folder your terminal is currently open:

```powershell
pj alias gco "git checkout"
pj alias killnode "Get-Process node* | Stop-Process"
pj alias            # interactive creation
```

Aliases forward arguments directly:
```powershell
gco main
gco -b feature-auth
```

---

### 3. Manage Shortcuts

#### List all shortcuts:
```powershell
pj list
```

#### Edit a shortcut:
```powershell
pj edit myapp       # edit command or path for 'myapp'
pj edit             # interactive numbered menu to pick and edit
```

#### Delete shortcuts:
```powershell
pj rm myapp             # delete single shortcut with confirmation
pj rm app1 app2 app3    # batch delete multiple shortcuts
pj rm                   # interactive menu with multi-select (1, 1 3 5, 1-4)
```

---

## Command Reference

| Command | Fast CLI Mode | Interactive Mode (No Args) |
|---|---|---|
| `pj add` | `pj add <name> <path> <cmd>` | Prompts for name, path, and command |
| `pj save` | `pj save <name> <cmd>` | Prompts for name and command (uses current folder) |
| `pj alias` | `pj alias <name> <cmd>` | Prompts for name and command (runs in place) |
| `pj open` | `pj open <name>` | Runs the registered shortcut |
| `pj list` | `pj list` | Shows formatted shortcut list and target paths |
| `pj edit` | `pj edit <name>` | Interactive menu to select and update |
| `pj rm` | `pj rm [names...]` | Interactive menu with range & multi-select |

---

## Naming Rules

Names can only contain alphanumeric characters, hyphens, and underscores:
- Valid: `myapp`, `web-api`, `dev_server`, `k8s`
- Reserved/System warnings: PJ will notify you if a name conflicts with an existing PowerShell cmdlet or alias (e.g. `dir`, `sc`, `cp`).

---

## Configuration & Storage

Shortcuts and backups are stored in your user profile:

- Registry: `%USERPROFILE%\.pj\projects.json`
- Backup: `%USERPROFILE%\.pj\projects.json.bak`
- Generated Functions: `%USERPROFILE%\.pj\shortcuts.ps1`

---

## License

MIT License. Free for personal and commercial use.
