# Start Sway automatically on the first virtual console
if [ -z "$WAYLAND_DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
	unset LC_ALL

	export LANG=ja_JP.UTF-8
	export XDG_CURRENT_DESKTOP=sway
	export XDG_SESSION_DESKTOP=sway
	export XDG_SWSSION_TYPE=wayland

	exec dbus-run-session sway
fi

if [[ -z "$ZSH_FIRST_SHELL" ]]; then
	export ZSH_FIRST_SHELL=1
	export ZSH_SUBSHELL_LEVEL=0
else
	export ZSH_SUBSHELL_LEVEL=$((ZSH_SUBSHELL_LEVEL + 1))
fi

# Oh My Zsh base
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="self"

plugins=(
	git
	docker # Docker 使うなら便利
	zsh-autosuggestions
	zsh-syntax-highlighting
	z # ディレクトリ移動を賢く
	# さらに必要なら node, kubectl, rust, cargo_plugins など
)

source $ZSH/oh-my-zsh.sh

export TERM=xterm-256color
export VISUAL="$HOME/.local/opt/nvim/bin/nvim"
export EDITOR="$HOME/.local/opt/nvim/bin/nvim"
export SUDO_EDITOR="$HOME/.local/opt/nvim/bin/nvim"

export PATH="$HOME/.local/opt/nvim/bin:$PATH"

if [ -n "$SSH_CONNECTION" ]; then

	CLIENT_IP=$(echo $SSH_CONNECTION | awk '{print $1}')
	SERVER_IP=$(echo $SSH_CONNECTION | awk '{print $3}')

	echo ""
	echo " === SSH Connection ==="
	echo " Client IP: $CLIENT_IP"
	echo " Server IP: $SERVER_IP"
	echo " ======================"
	echo ""
	echo " YOU HAVE CONTROL, $USER !"
	echo " GOOD LUCK !"
	echo ""
fi

if [[ -n "$SSH_TTY" && -z "$TMUX" && -z "$NO_TMUX" ]]; then
	exec tmux new-session -A -s main
fi

if [ -n "$TMUX" ]; then
	echo "=== CURRENT SESSIINS ==="
	tmux ls
	echo ""
fi

if command -v direnv >/dev/null 2>&1; then
	eval "$(direnv hook zsh)"
fi
