#!/usr/bin/env zsh

# Path to your oh-my-zsh installation.

export DEFAULT_USER="$USER"
export LANG="en_US.UTF-8"
export TERM="screen-256color"
export EDITOR=/usr/bin/vim
export VISUAL=/usr/bin/vim

## History wrapper
function zsh_history {
  local clear list
  zparseopts -E c=clear l=list

  if [[ -n "$clear" ]]; then
    # if -c provided, clobber the history file
    echo -n >| "$HISTFILE"
    fc -p "$HISTFILE"
    echo >&2 History file deleted.
  elif [[ -n "$list" ]]; then
    # if -l provided, run as if calling `fc' directly
    builtin fc "$@"
  else
    # unless a number is provided, show all history events (starting from 1)
    [[ ${@[-1]-} = *[0-9]* ]] && builtin fc -l "$@" || builtin fc -l "$@" 1
  fi
}

# Timestamp format
case ${HIST_STAMPS-} in
  "mm/dd/yyyy") alias history='zsh_history -f' ;;
  "dd.mm.yyyy") alias history='zsh_history -E' ;;
  "yyyy-mm-dd") alias history='zsh_history -i' ;;
  "") alias history='zsh_history' ;;
  *) alias history="zsh_history -t '$HIST_STAMPS'" ;;
esac

## History file configuration
[ -z "$HISTFILE" ] && HISTFILE="$HOME/.zsh_history"
[ "$HISTSIZE" -lt 50000 ] && HISTSIZE=500000
[ "$SAVEHIST" -lt 10000 ] && SAVEHIST=100000

source ~/.zplug/init.zsh

# Supports oh-my-zsh plugins and the like
zplug "plugins/git",   from:oh-my-zsh
zplug "plugins/alias-finder",   from:oh-my-zsh
zplug "plugins/fasd",   from:oh-my-zsh
# zplug "plugins/command-not-found", from:oh-my-zsh
zplug "b4b4r07/emoji-cli"
# Set the priority when loading
# e.g., zsh-syntax-highlighting must be loaded
# after executing compinit command and sourcing other plugins
# (If the defer tag is given 2 or above, run after compinit command)
zplug "zsh-users/zsh-autosuggestions"
zplug "zsh-users/zsh-completions"
zplug "zsh-users/zsh-history-substring-search"
zplug "zsh-users/zsh-syntax-highlighting"
# Install plugins if there are plugins that have not been installed
if ! zplug check --verbose; then
    printf "Install? [y/N]: "
    if read -q; then
        echo; zplug install
    fi
fi

# Then, source plugins and add commands to $PATH
zplug load

# Arch Linux command-not-found support, you must have package pkgfile installed
# https://wiki.archlinux.org/index.php/Pkgfile#.22Command_not_found.22_hook
[[ -e /usr/share/doc/pkgfile/command-not-found.zsh ]] && source /usr/share/doc/pkgfile/command-not-found.zsh


## Options configuration
setopt extended_history               # record timestamp of command in HISTFILE
setopt hist_expire_dups_first         # delete duplicates first when HISTFILE size exceeds HISTSIZE
setopt hist_ignore_dups               # ignore duplicated commands history list
setopt hist_ignore_space              # ignore commands that start with space
setopt histignorealldups              # If a new command is a duplicate, remove the older one
setopt hist_verify                    # show command with history expansion to user before running it
setopt share_history                  # share command history da
setopt correct                      # Auto correct mistakes
setopt extendedglob                 # Extended globbing. Allows using regular expressions with *
setopt nocaseglob                   # Case insensitive globbing
setopt rcexpandparam                # Array expension with parameters
setopt nocheckjobs                  # Don't warn about running processes when exiting
setopt numericglobsort              # Sort filenames numerically when it makes sense
setopt nobeep                       # No beep
setopt appendhistory                # Immediately append history instead of overwriting
setopt autocd                       # if only directory path is entered, cd there.
setopt auto_pushd
setopt pushd_ignore_dups
setopt pushdminus

export PATH="$HOME/.local/bin:/usr/bin/:/usr/local/bin:$HOME/.bun/bin"
[[ -f ~/.bash_aliases ]] && source ~/.bash_aliases

source <(fzf --zsh)
eval "$(fasd --init auto)"
eval "$(oh-my-posh init zsh --config ~/.cache/oh-my-posh/themes/atomic.omp.json)"
eval "$(mise activate zsh)"
