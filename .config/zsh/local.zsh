# Current Directory env
ZSHRC_DIR=${${(%):-%N}:A:h}

# override source
function source {
	ensure_zcompiled $1
	builtin source $1
}

# compile only file changed
function ensure_zcompiled {
	local compiled="$1.zwc"
	if [[ ! -r "$compiled" || "$1" -nt "$compiled" ]]; then
		echo "\033[1;36mCompiled\033[m $1"
		zcompile $1
	fi
}

if [ -f "$ZSHRC_DIR/nonlazy.zsh" ]; then
	source $ZSHRC_DIR/nonlazy.zsh
fi

if type "zsh-defer" &>/dev/null; then
	if [ -f "$ZSHRC_DIR/lazy.zsh" ]; then
		zsh-defer source $ZSHRC_DIR/lazy.zsh
	fi
	zsh-defer unfunction source
else
	if [ -f "$ZSHRC_DIR/lazy.zsh" ]; then
		source $ZSHRC_DIR/lazy.zsh
	fi
	unfunction source
fi
