# https://github.com/ajeetdsouza/zoxide
command -v zoxide &> /dev/null || return

eval "$(zoxide init bash)"
