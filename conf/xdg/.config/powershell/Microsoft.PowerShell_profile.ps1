# Microsoft.PowerShell_profile.ps1
# This is the PowerShell profile script that runs at the start of each PowerShell session.

$omp_config = Join-Path $PSScriptRoot "atomic.omp.json"
oh-my-posh --init --shell pwsh --config $omp_config | Invoke-Expression

Invoke-Expression (& { (zoxide init powershell | Out-String) })

Import-Module -Name Terminal-Icons

# PSReadLine
Set-PSReadLineOption -EditMode Emacs
Set-PSReadLineOption -BellStyle None
Set-PSReadLineKeyHandler -Chord 'Ctrl+d' -Function DeleteChar

# Fzf
Import-Module PSFzf
# replace 'Ctrl+t' and 'Ctrl+r' with your preferred bindings:
Set-PsFzfOption -PSReadlineChordProvider 'Ctrl+t' -PSReadlineChordReverseHistory 'Ctrl+r'

# Alias
function listAllItemsWithEzaIcons {
    eza -a --color=always --group-directories-first --icons
}
Set-Alias la listAllItemsWithEzaIcons
function listItemsWithEzaIcons {
    eza -l --color=always --group-directories-first --icons
}
Set-Alias ll listItemsWithEzaIcons
function listItemsWithEzaIconsAndTree {
    eza -aT --color=always --group-directories-first --icons
}
Set-Alias llt listItemsWithEzaIconsAndTree

Set-Alias ps1.reload '. $profile'
Set-Alias posh.theme 'Set-PoshPrompt'

# Custom key handlers
Set-PSReadLineKeyHandler -Key UpArrow -Function HistorySearchBackward
Set-PSReadLineKeyHandler -Key DownArrow -Function HistorySearchForward
Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete
Set-PSReadLineKeyHandler -Chord 'Ctrl+d' -Function DeleteChar
Set-PSReadLineKeyHandler -Chord 'Ctrl+w' -Function BackwardDeleteWord
Set-PSReadLineKeyHandler -Chord 'Alt+d' -Function DeleteWord
Set-PSReadLineKeyHandler -Chord 'Ctrl+LeftArrow' -Function BackwardWord
Set-PSReadLineKeyHandler -Chord 'Ctrl+RightArrow' -Function ForwardWord
Set-PSReadLineKeyHandler -Chord 'Ctrl+z' -Function Undo
Set-PSReadLineKeyHandler -Chord 'Ctrl+y' -Function Redo