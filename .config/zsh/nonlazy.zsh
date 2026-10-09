# Current Directory env
ZSHRC_DIR=${${(%):-%N}:A:h}

# options
HISTFILE=$HOME/.zsh_history
if [ $UID = 0 ]; then
	unset HISTFILE
	SAVEHIST=0
fi

setopt hist_ignore_all_dups
setopt hist_reduce_blanks
zstyle ":completion:*:commands" rehash 1
export DO_NOT_TRACK=1

path=($HOME/.local/bin(N-/) $path)

# cargo
path=($HOME/.cargo/bin(N-/) $path)

# mise
export MISE_CONFIG_DIR="$HOME/.config/mise"
export MISE_GLOBAL_CONFIG_FILE="$MISE_CONFIG_DIR/config.toml"
if type "mise" &>/dev/null; then
	mise_path=$(command -v mise)
	mise_cache="$ZSHRC_DIR/mise.zsh"
	if [[ ! -r "$mise_cache" || "$mise_path" -nt "$mise_cache" ]]; then
		command "$mise_path" activate zsh> $mise_cache
	fi
	source "$mise_cache"
	unset mise_path
	unset mise_cache
fi

# load sheldon
export SHELDON_CONFIG_DIR="$HOME/.config/sheldon"
export SHELDON_CONFIG_FILE="$SHELDON_CONFIG_DIR/plugins.toml"
if type "sheldon" &>/dev/null; then
	sheldon_cache="$ZSHRC_DIR/sheldon.zsh"
	if [[ ! -r "$sheldon_cache" || "$SHELDON_CONFIG_FILE" -nt "$sheldon_cache" ]]; then
		command sheldon source > $sheldon_cache
	fi
	source $sheldon_cache
	unset sheldon_cache sheldon_toml
fi

# load starship
export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
if type "starship" &>/dev/null; then
	starship_path=$(command -v starship)
	starship_cache="$ZSHRC_DIR/starship.zsh"
	if type "prompt" &>/dev/null; then
		prompt off
	fi
	if [[ ! -r "$starship_cache" || "$starship_path" -nt "$starship_cache" ]]; then
		command "$starship_path" init zsh > $starship_cache
	fi
	source $starship_cache
	unset starship_path
	unset starship_cache
fi
