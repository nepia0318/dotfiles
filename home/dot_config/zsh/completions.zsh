# Dynamic completion cache under XDG_CACHE_HOME
_zsh_cache_dir="${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
_zsh_comp_dir="${_zsh_cache_dir}/completions"
mkdir -p "${_zsh_comp_dir}"

fpath=("${_zsh_comp_dir}" $fpath)

# Generate tool completions on demand (avoids committing static completion files)
if (( $+commands[gh] )) && [[ ! -s "${_zsh_comp_dir}/_gh" ]]; then
  gh completion -s zsh >| "${_zsh_comp_dir}/_gh" 2>/dev/null
fi

if (( $+commands[mise] )) && [[ ! -s "${_zsh_comp_dir}/_mise" ]]; then
  mise completion zsh >| "${_zsh_comp_dir}/_mise" 2>/dev/null
fi

# Completion styles
zstyle ':completion:*:default' menu select=2
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}

# Load compinit using a daily cached zcompdump
autoload -Uz compinit
autoload -Uz colors && colors

_zcompdump="${_zsh_cache_dir}/zcompdump"
_zcompdump_fresh=( "${_zcompdump}"(N.mh-24) )
if (( ${#_zcompdump_fresh} )); then
  compinit -C -d "${_zcompdump}"
else
  compinit -i -d "${_zcompdump}"
fi

unset _zsh_cache_dir _zsh_comp_dir _zcompdump _zcompdump_fresh
