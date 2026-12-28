# https://rust-lang.org/
export RUST_BACKTRACE=1

command -v cargo &> /dev/null || return

export PATH=$HOME/.cargo/bin:$PATH
[ -f $HOME/.cargo/env ] && . "$HOME/.cargo/env"

