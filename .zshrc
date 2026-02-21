# histfile config
HISTFILE=~/.zsh_history
HISTSIZE=100000
SAVEHIST=100000
setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt INC_APPEND_HISTORY

# omzsh settings
ZSH_THEME="xiong-chiamiov-plus"

# alias setting
alias ls='ls --color=auto'
alias ll='ls -l --color=auto'
alias la='ls -a --color=auto'
alias vim=nvim

# set display of current directory
PS1='%n@%m:%~%# '

# set custom wpg theming
source ~/.config/wpg/wp_init.sh &> /dev/null

# source custom zsh functions
for f in ~/.zsh_funcs/*; do [[ -f "$f" ]] && source "$f"; done

# render fastfetch
fastfetch

# append to path
export PATH=$PATH:/home/admin/.spicetify


# define compdef
autoload -Uz compinit && compinit -u


