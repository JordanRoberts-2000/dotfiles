# Suppress the login message
touch ~/.hushlogin

source ~/.zshrc.local

# History settings
setopt EXTENDED_HISTORY
setopt HIST_IGNORE_ALL_DUPS     # Ignore all duplicate commands
setopt HIST_SAVE_NO_DUPS        # Don't save duplicate commands to history
setopt HIST_REDUCE_BLANKS       # Remove leading/trailing blanks
setopt HIST_IGNORE_SPACE        # Ignore commands that start with a space
HISTORY_IGNORE="(git commit -m*|grab *)"

# =========================
# Yazi
# =========================
export EDITOR=nano

#cd into dir on exit
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

# fzf
source <(fzf --zsh)

# Zsh Plugins
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# Zsh auto-suggestions
source ~/.zsh/suggestionStrategies.zsh

# Emscripten
export EMSDK_QUIET=1
source /Users/jordanroberts/emsdk/emsdk_env.sh

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
