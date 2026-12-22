# Exports
export PATH="$HOME/.local/bin:$PATH"
export EXA_COLORS="di=35:ln=92:ex=93:*.rs=31"
export PNPM_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# Source
source /usr/share/fzf/completion.zsh
source /usr/share/fzf/key-bindings.zsh
# Plugins Zap
[ -f "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh" ] && source "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh"
plug "zsh-users/zsh-autosuggestions"
plug "zsh-users/zsh-syntax-highlighting"
plug "zsh-users/zsh-history-substring-search"

# Alias Pacman / Paru
alias update="paru -Syu"
alias pac="paru -S"
alias yeet="paru -Rns"
alias pacls="pacman -Q"
alias aurls="pacman -Qm"
# alias yay="paru"
alias orphan="pacman -Qdtq"
alias killorphan="pacman -Qtdq | sudo pacman -Rns -"

# Archivos & procesos
alias c="clear"
alias ls='eza --icons --color=auto --group-directories-first'
alias ll='eza -alF --icons --color=auto --group-directories-first'
alias la='eza -a --icons --color=auto --group-directories-first'
alias l='eza -F --icons --color=auto --group-directories-first'
alias l.='eza -a | grep -E "^\."'
alias untar="tar -zxvf"
# alias lobby="rm -rf"        # peligroso: mejor rm con confirmación
# alias fuckoff="pkill -u"    # peligroso: mata todos tus procesos
alias reload='source "${ZDOTDIR:-$HOME/.config/zsh}/.zshrc"'
# alias mkdir="mkdir -pv"     # evita romper scripts que usan mkdir
alias mounts="mount | column -t"
# alias mount="mount | column -t"  # no shadows el comando real mount
alias ..="cd .."
alias ff="fastfetch"

# Flatpak (no instalado actualmente; descomentar si se instala)
# alias upak="flatpak update"
# alias pak="flatpak install"
# alias rmpak="flatpak uninstall"
# alias lspak="flatpak list"

# Git
alias gc="git clone"
alias gst="git status"
alias ga="git add"
alias gall="git add -A"
alias gcm="git commit -m"
alias gp="git push"
alias gl="git pull"

# VPN (wireguard-tools no está instalado actualmente)
# alias vpnon="sudo wg-quick up proton"
# alias vpnoff="sudo wg-quick down proton"
alias ping5="ping -c 5"
# alias ping="ping -c 5"  # no shadows el comando real ping
alias fastping="ping -c 100 -i 0.2"

# Compinit
autoload -Uz compinit
zcompdump="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump-${ZSH_VERSION}"
[[ -d "${zcompdump:h}" ]] || mkdir -p "${zcompdump:h}"
if [[ -f "$zcompdump" && $(($(date +%s) - $(stat -c %Y "$zcompdump"))) -lt 86400 ]]; then
  compinit -C -d "$zcompdump"
else
  compinit -d "$zcompdump"
fi

# Prompt Themes (clean-detailed, atomic, tokyonight_storm, tokyo, easy-term, gruvbox, broski)
eval "$(oh-my-posh init zsh --config ${XDG_CONFIG_HOME:-$HOME/.config}/ohmyposh/broski-theme.omp.json)"

# theFUCK
if (( ${+commands[thefuck]} )); then
  eval "$(thefuck --alias FUCK)"
fi

# Spicetify Update (spicetify no está instalado actualmente)
# alias spiceupdate="spicetify update && spicetify restore && spicetify backup && spicetify backup apply"
# export PATH=$PATH:/home/wan/.spicetify

# WGET
alias  wget="wget --hsts-file=$XDG_DATA_HOME/wget-hsts"

# Histfile config
export HISTFILE="${XDG_STATE_HOME:-$HOME/.local/state}/zsh/history"
[[ -d "${HISTFILE:h}" ]] || mkdir -p "${HISTFILE:h}"
export HISTSIZE=10000
export SAVEHIST=10000
setopt EXTENDED_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS

# Niri-session

if [[ -z "$DISPLAY" && -z "$WAYLAND_DISPLAY" && "$XDG_VTNR" -eq 1 ]]; then
  exec niri-session -l
fi

