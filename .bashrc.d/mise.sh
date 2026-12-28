# https://github.com/jdx/mise
command -v mise &> /dev/null || return

export PATH="$HOME/.local/share/mise/shims:$PATH"
