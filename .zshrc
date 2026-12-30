#!/usr/bin/env zsh
# Sensible, short .zshrc

# OS specific bindings
if [ "$(uname)" = "Darwin" ]; then
  # Do something under Mac OS X platform
  COLOR_FLAG="-GF"
  FOLDER_DEPTH="-d 1"
  export CLICOLOR=1
elif [ "$(expr substr $(uname -s) 1 5)" = "Linux" ]; then
  # Do something under GNU/Linux platform
  COLOR_FLAG="--color=auto"
  FOLDER_DEPTH="--max-depth=1"
fi

# Aliases
alias ls="ls ${COLOR_FLAG}"
alias ll="ls ${COLOR_FLAG} -lh"
alias la="ls ${COLOR_FLAG} -lha"
alias lh="ls ${COLOR_FLAG} -lhd .*"
alias ld="ls ${COLOR_FLAG} -d */"
alias dirsize="du -h ${FOLDER_DEPTH} | sort -hr"   # folder sizes, largest first
alias filetype="find . -type f -name '?*.*' | sed 's/.*\.//' | sort | uniq -c | sort -rn"   # count files by extension, most common first

# More suitable for .zshenv
export PAGER='less -FRX'   # keep paged output on screen after quitting less
EDITOR=vim
setopt prompt_subst             # allow $(...) and $var to be evaluated in the prompt
PROMPT=$'%F{green}%n@%m%f %F{blue}%3~%f%(!.#.)%(?.. %F{red}[%?]%f)\n%(!.#.$) '   # green user@host, blue path, red exit code on error; command on new line

# History settings
HISTFILE=~/.history-zsh
HISTSIZE=10000                  # lines kept in memory
SAVEHIST=10000                  # lines saved to file
HISTORY_IGNORE="(ls|ll|la|cd|pwd|exit|clear)"   # don't record trivial commands
setopt append_history           # allow multiple sessions to append to one history
setopt bang_hist                # treat ! special during command expansion
setopt extended_history         # Write history in :start:elasped;command format
setopt hist_expire_dups_first   # expire duplicates first when trimming history
setopt hist_find_no_dups        # When searching history, don't repeat
setopt hist_ignore_dups         # ignore duplicate entries of previous events
setopt hist_ignore_all_dups     # remove older duplicate when a command is re-run
setopt hist_ignore_space        # prefix command with a space to skip its recording
setopt hist_reduce_blanks       # Remove extra blanks from each command added to history
setopt hist_verify              # Don't execute immediately upon history expansion
setopt inc_append_history       # Write to history file immediately, not when shell quits
setopt share_history            # Share history among all sessions

# Tab completion
autoload -Uz compinit && compinit
setopt complete_in_word         # cd /ho/sco/tm<TAB> expands to /home/scott/tmp
setopt auto_menu                # show completion menu on successive tab presses
setopt autocd                   # cd to a folder just by typing its name
ZLE_REMOVE_SUFFIX_CHARS=$' \t\n;&' # These "eat" the auto prior space after a tab complete

# MISC
setopt interactive_comments     # allow # comments in shell; good for copy/paste
unsetopt correct_all            # I don't care for 'suggestions' from ZSH

# PATH
typeset -U path                 # keep duplicates out of the path
path=($HOME/.bin $HOME/.local/bin $path)   # personal bins take priority over system ones

# BINDKEY
bindkey -e                              # emacs-style line editing
bindkey '\e[3~' delete-char             # Delete key
bindkey '^p' history-search-backward    # Ctrl-P: search history for typed prefix
bindkey '^n' history-search-forward     # Ctrl-N: same, forward
bindkey ' '  magic-space                # expand !history on space

[[ -f ~/.zshrc_local ]] && source ~/.zshrc_local
