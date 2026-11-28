# PJ

PowerShell project launcher. Register a project with a name, path, and command, then launch it from anywhere with one shortcut.

## How it works

1. Register a project with `pj add` or `pj save`, or a global command with `pj alias`
2. PJ creates a PowerShell function with the shortcut name
3. Type the shortcut name to run it (projects switch directory first, aliases run in place)

## Install

Clone the repo and run the installer:

```powershell
git clone https://github.com/indraprhmbd/PJ.git
cd PJ
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
.\install.ps1
. $PROFILE
```

## Register a project

`pj add` requires a path argument. `pj save` uses your current directory instead.

From anywhere:

```powershell
pj add myapp D:\Projects\myapp "code ."
pj add                  # interactive prompt for name, path, and command
```

Or from the project directory:

```powershell
cd D:\Projects\myapp
pj save myapp "npm run dev"
pj save                 # interactive prompt for name and command (uses current dir)
```

Then from anywhere:

```powershell
myapp
```

## Global aliases

Run commands directly in your current directory without switching to a fixed path:

```powershell
pj alias gco "git checkout"
pj alias killnode "Get-Process node* | Stop-Process"
pj alias                # interactive prompt for name and command
```

Aliases forward extra arguments:

```powershell
gco main
```

## Manage projects

```powershell
pj list
pj edit myapp           # edit command or path of a shortcut
pj edit                 # interactive menu to pick shortcut to edit
pj rm myapp             # delete single shortcut
pj rm app1 app2 app3    # batch delete multiple shortcuts
pj rm                   # interactive menu (supports: 1, 1 3 5, 1-4, or names)
```

## Project names

Names can only contain letters, digits, hyphens, and underscores. Examples: `my-app`, `web_app`, `project1`.

## Files

- Registry: `%USERPROFILE%\.pj\projects.json`
- Backup: `%USERPROFILE%\.pj\projects.json.bak`
- Shortcuts: `%USERPROFILE%\.pj\shortcuts.ps1`
