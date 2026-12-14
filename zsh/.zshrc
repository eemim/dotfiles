export PATH=~/.npm-global/bin:$PATH
export PATH="$HOME/.cargo/bin:$PATH"

# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY HIST_IGNORE_SPACE HIST_IGNORE_ALL_DUPS HIST_SAVE_NO_DUPS HIST_FIND_NO_DUPS

# zinit (clones itself on first start)
ZINIT_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/zinit/zinit.git"
[[ -d $ZINIT_HOME/.git ]] || { mkdir -p "${ZINIT_HOME:h}"; git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"; }
typeset -gA ZINIT; ZINIT[NO_ALIASES]=1   # don't let zinit's `zi` alias hide zoxide's `zi`
source "$ZINIT_HOME/zinit.zsh"

# Vi mode, loaded right away (not turbo) so the plugins below can add their keys on top.
# Key bindings must go in zvm_after_init, or zsh-vi-mode wipes them.
ZVM_INIT_MODE=sourcing
zvm_after_init() {
  source <(fzf --zsh)   # Ctrl-R history, Ctrl-T files, Alt-C dirs
  bindkey '^[[A' history-beginning-search-backward   # Up/Down: search by typed prefix
  bindkey '^[[B' history-beginning-search-forward
}
zinit ice depth=1
zinit light jeffreytse/zsh-vi-mode

# Plugins, loaded right after the prompt (turbo mode).
# fzf-tab must come after compinit but before plugins that wrap widgets.
zinit wait lucid for \
  blockf \
    zsh-users/zsh-completions \
  atinit"ZINIT[COMPINIT_OPTS]=-C; zicompinit; zicdreplay" \
    Aloxaf/fzf-tab \
    zdharma-continuum/fast-syntax-highlighting \
  atload"!_zsh_autosuggest_start" \
    zsh-users/zsh-autosuggestions

# eza
alias ls='eza --icons=auto'
alias ll='eza -lh --icons=auto --git'
alias la='eza -lah --icons=auto --git'
alias lt='eza --tree --icons=auto'

# fzf (fd as source, bat/eza previews)
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
export FZF_DEFAULT_OPTS='--layout=reverse --border=rounded --info=inline-right'
export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range :500 {}'"
export FZF_ALT_C_OPTS="--preview 'eza --tree --color=always --icons=auto -L 2 {}'"

# Man pages through bat
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export MANROFFOPT="-c"

# Completion behaviour (fzf-tab)
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
zstyle ':completion:*' menu no
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':fzf-tab:complete:(cd|__zoxide_z):*' fzf-preview 'eza -1 --color=always --icons=auto $realpath'

alias zup="zinit self-update && zinit update --all"

eval "$(starship init zsh)"

function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}

python-dev() {
	if [ ! -f pyproject.toml ]; then
		uv init
	fi
	uv add --dev python-lsp-server ruff
	source .venv/bin/activate
}

alias activate="source .venv/bin/activate"

# mkdir + cd
mkcd() { mkdir -p -- "$1" && cd -- "$1"; }

# Pick a file with fzf and open it in nvim
fe() {
	local f
	f=$(fzf --preview 'bat --color=always --style=numbers --line-range :500 {}') && nvim -- "$f"
}

# Search with ripgrep, pick a match in fzf, open nvim on that line
rgf() {
	[[ -z $1 ]] && { echo "usage: rgf <pattern>"; return 1; }
	local sel
	sel=$(rg --line-number --no-heading --color=always --smart-case -- "$@" |
		fzf --ansi --delimiter : \
			--preview 'bat --color=always --highlight-line {2} {1}' \
			--preview-window '+{2}/2') || return
	local file=${sel%%:*} rest=${sel#*:}
	nvim "+${rest%%:*}" -- "$file"
}

# zoxide: z <dir>, zi (keep last)
eval "$(zoxide init zsh)"
