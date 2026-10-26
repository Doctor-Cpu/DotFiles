# Editor
export EDITOR=nvim
export VISUAL=nvim

# Theme
export _JAVA_OPTIONS='-Dawt.useSystemAAFontSettings=on -Dswing.aatext=true -Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel -Dswing.crossplatformlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel'X
export QT_STYLE_OVERRIDE=kvantum

# PS1 Prompts
alias egrep="grep -E"
alias fgrep="grep -F"
source ~/.config/zsh/alien/alien.zsh
export ALIEN_THEME="blue"
export ALIEN_SECTION_USER_HOST=1
export ALIEN_USE_NERD_FONT=1
export ALIEN_GIT_MOD_SYM= 
export ALIEN_GIT_SYM=󰊢 
export ALIEN_BRANCH_SYM=
export ALIEN_GIT_ADD_SYM= 
export ALIEN_GIT_DEL_SYM= 
export ALIEN_GIT_NEW_SYM=󰎔 
export ALIEN_GIT_PUSH_SYM=  
export ALIEN_GIT_PULL_SYM= 
export ALIEN_SECTIONS_LEFT=(
	exit
	user
	path
	newline
	vcs_branch:async
	vcs_dirty:async
	vcs_status:async
	prompt
)

# XDG
export XDG_CONFIG_HOME=$HOME/.config
export XDG_CACHE_HOME=$HOME/.cache
export XDG_DATA_HOME=$HOME/.local/share
export XDG_STATE_HOME=$HOME/.local/state

export CARGO_HOME="$XDG_DATA_HOME"/cargo
export GRADLE_USER_HOME="$XDG_DATA_HOME"/gradle
export GTK2_RC_FILES="$XDG_CONFIG_HOME"/gtk-2.0/gtkrc
export NPM_CONFIG_USERCONFIG=$XDG_CONFIG_HOME/npm/npmrc
export PYTHON_HISTORY=$XDG_STATE_HOME/python/history
export PYTHONPYCACHEPREFIX=$XDG_CACHE_HOME/python
export PYTHONUSERBASE=$XDG_DATA_HOME/python
export RUSTUP_HOME="$XDG_DATA_HOME"/rustup
export WINEPREFIX="$XDG_DATA_HOME"/wineprefix

# SSH
export SSH_AUTH_SOCK=$XDG_RUNTIME_DIR/ssh-agent.socket

# GNU Replacements
alias ls="eza -F --icons -a --color=always --hyperlink always"
alias lsa="eza -F --icons -a --color=always --hyperlink always -l"
alias grep="rga"

export PATH="$PATH:$HOME/.dotnet/tools"

alias fucking=doas

# Copy working dir
bindkey -s '^l' "pwd | wl-copy -p\n"
bindkey -s '^o' 'cd "$(wl-paste -p)"\n'

# Tab Completion
autoload -U compinit
zstyle ':completion:*' menu select
zmodload zsh/complist
compinit
_comp_options+=(globdots)
bindkey "^[[B" down-line-or-beginning-search

# Arrow Key Completion
autoload -U up-line-or-beginning-search
autoload -U down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey "^[[A" up-line-or-beginning-search
bindkey "^[[B" down-line-or-beginning-search

# Arrow Key Words
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word


# LF CD
lfcd () {
    tmp="$(mktemp)"
    lf -last-dir-path="$tmp" "$@"
    if [ -f "$tmp" ]; then
        dir="$(cat "$tmp")"
        rm -f "$tmp"
        [ -d "$dir" ] && [ "$dir" != "$(pwd)" ] && cd "$dir"
    fi
}
bindkey -s '^p' 'lfcd\n'

# Delete Key
bindkey "^[[3~" delete-char

# Git alias
alias="git log"="git log --all --color --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit"

# Shell History
export HISTFILE="$HOME/.zsh_history"
export HISTSIZE=9999999
export SAVEHIST=$HISTSIZE
setopt INC_APPEND_HISTORY
setopt INC_APPEND_HISTORY
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS

# rm Safety
alias rm="trash-put"

# Vim
export PATH="$HOME/.local/share/nvim/mason/bin/:$PATH"

export PATH="$HOME/.dotnet/tools/:$PATH"

# Syntax
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
eval $(thefuck --alias)

# cow say startup
fortune -a | cowsay -r -C
