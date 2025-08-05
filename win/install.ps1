# Bootstrap installation with scoop and configure development environment

# Install Scoop
# iex (New-Object Net.WebClient).DownloadString('https://get.scoop.sh')

# # Install essential tools
# scoop install git curl sudo jq bat eza btop yazi duf zig

# # Add Scoop buckets
# scoop bucket add extras
# scoop bucket add Versions
# scoop bucket add nerd-fonts
# scoop bucket add Ash258 'https://github.com/Ash258/scoop-Ash258.git'

# # Install developer tools and utilities
# $apps = @(
#     'neovim', 'python', 'ripgrep', 'Iosevka-NF', 'winfetch'
# )
# foreach ($app in $apps) { scoop install $app }

# # echo "Installation of neovim plugins"
# Write-Host "Backing up and setting up Neovim configuration..."

# # Backup existing Neovim config/data if present
# if (Test-Path "$env:LOCALAPPDATA\nvim") {
#     Move-Item "$env:LOCALAPPDATA\nvim" "$env:LOCALAPPDATA\nvim.bak" -Force
# }
# if (Test-Path "$env:LOCALAPPDATA\nvim-data") {
#     Move-Item "$env:LOCALAPPDATA\nvim-data" "$env:LOCALAPPDATA\nvim-data.bak" -Force
# }

# # Clone LazyVim starter config
# git clone https://github.com/LazyVim/starter "$env:LOCALAPPDATA\nvim"
# Remove-Item "$env:LOCALAPPDATA\nvim\.git" -Recurse -Force

# Update LazyVim plugins
nvim --headless +LazyVimUpdate +qa

# Install PowerShell modules
Install-Module Javinizer -Scope CurrentUser -Force
Install-Module posh-git -Scope CurrentUser -Force
Install-Module oh-my-posh -Scope CurrentUser -Force
Install-Module PSReadLine -Scope CurrentUser -Force
Install-Module PSFzf -Scope CurrentUser -Force
Install-Module Terminal-Icons -Scope CurrentUser -Force

# Copy user PowerShell profile
# $profileSource = "$env:USERPROFILE\.config\powershell\user_profile.ps1"
# $profileDest = $PROFILE.CurrentUserCurrentHost
# if (Test-Path $profileSource) {
#     Copy-Item -Path $profileSource -Destination $profileDest -Force
#     Write-Host "PowerShell profile copied to $profileDest"
# } else {
#     Write-Host "User PowerShell profile not found at $profileSource"
# }