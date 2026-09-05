# PJ

PowerShell project launcher. Register a project with a name, path, and command, then launch it from anywhere with one shortcut.

## How it works

1. Register a project with `pj add` or `pj save`
2. PJ creates a PowerShell function with the project name
3. Type the project name to cd into its directory and run the command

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
```

Or from the project directory:

```powershell
cd D:\Projects\myapp
pj save myapp "npm run dev"
```

Then from anywhere:

```powershell
myapp
```

## Manage projects

```powershell
pj list
pj rm myapp
```

## Project names

Names can only contain letters, digits, hyphens, and underscores. Examples: `my-app`, `web_app`, `project1`.

## Files

- Registry: `%USERPROFILE%\.pj\projects.json`
- Shortcuts: `%USERPROFILE%\.pj\shortcuts.ps1`
