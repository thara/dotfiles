export HOMEBREW_NO_ANALYTICS=1
export HOMEBREW_NO_AUTO_UPDATE=1

command -v brew &>/dev/null || return

brew_prefix=$(brew --prefix)

export PATH="${brew_prefix}/bin:$PATH"
export PKG_CONFIG_PATH="${brew_prefix}/lib/pkgconfig:${brew_prefix}/lib:$PKG_CONFIG_PATH"

[[ -r "${brew_prefix}/etc/profile.d/bash_completion.sh" ]] && . "${brew_prefix}/etc/profile.d/bash_completion.sh"
