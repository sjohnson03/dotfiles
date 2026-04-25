if status is-interactive
# Commands to run in interactive sessions can go here
end

# Node version manager
fnm env --use-on-cd | source

# asdf / java
source ~/.asdf/plugins/java/set-java-home.fish 
set -Ux JAVA_HOME ~/.asdf/plugins/java/set-java-home.fish
set -Ux PATH $JAVA_HOME/bin $PATH

fish_add_path $HOME/.config/tmux-sessionizer/
bind \cf 'tmux-sessionizer; commandline -f repaint'

# Shell related
fish_config prompt choose minimalist
fish_config theme choose catppuccin-frappe
set -g fish_greeting

# use neovim over vim
alias vi 'nvim'
alias vim 'nvim'

# List files
alias ll 'ls -lah'
alias la 'ls -A'
# Git shortcuts
alias g 'git'
alias gs 'git status'
alias ga 'git add'
alias gc 'git commit'
alias gco 'git checkout'
alias gp 'git push'
alias gpu 'git pull'
alias gpum 'git pull origin master'
alias gl 'git log --oneline'
alias gd 'git diff'
alias gbr 'git branch'
# kubectl
alias k 'kubectl'

# zoxide setup
zoxide init fish | source


# uv
fish_add_path "/Users/sjohnson8/.local/bin"
