$ErrorActionPreference='Stop';$InstallDir=Join-Path $HOME 'bin\pj';$HomeDir=Join-Path $HOME '.pj';$ProfilePath=$PROFILE;New-Item -ItemType Directory -Path $InstallDir,$HomeDir -Force|Out-Null;Copy-Item (Join-Path $PSScriptRoot 'pj.ps1') (Join-Path $InstallDir 'pj.ps1') -Force;if(!(Test-Path $ProfilePath)){New-Item -ItemType File -Path $ProfilePath -Force|Out-Null};$m='# >>> PJ PROJECT LAUNCHER >>>';if(-not ((Get-Content $ProfilePath -Raw)-match [regex]::Escape($m))){Add-Content $ProfilePath @"
$m
function pj { & "$(Join-Path $InstallDir 'pj.ps1')" @args }
`$pjShortcuts=Join-Path `$HOME '.pj\shortcuts.ps1';if(Test-Path `$pjShortcuts){. `$pjShortcuts}
# <<< PJ PROJECT LAUNCHER <<<
"@};Write-Host 'PJ installed. Run: . $PROFILE'
