export LANG=C
export LC_CTYPE=en_US.UTF-8

export PATH=$HOME/bin:$PATH
export PATH=/usr/local/bin:$PATH

# no limit
HISTSIZE=-1
HISTFILESIZE=-1

export CDPATH=".:..:~"

export EDITOR=vim
export VISUAL=vim

export TERM=xterm-256color

# update history in real time
shopt -s histappend

PROMPT_DIRTRIM=2
PS1='\[\e[90m\][\t]\[\e[0m\] \[\e[32m\]\u\[\e[0m\]:\[\e[34m\]\W\[\e[0m\]\$ '
PROMPT_COMMAND="history -a;$PROMPT_COMMAND"

function get_os {
  case "$(uname | awk '{print tolower($0)}')" in
      *'linux'*)  echo 'linux'   ;;
      *'darwin'*) echo 'osx'     ;;
      *'bsd'*)    echo 'bsd'     ;;
      *)          echo 'unknown' ;;
  esac
}

if [ -n "$(get_os)" ]; then
  f="$HOME/.bashrc.$(get_os)"
  if [ -f "$f" ]; then
    source "$f"
  fi
fi

if [ -d "$HOME/.bashrc.d" ]; then
  for rc in "$HOME/.bashrc.d"/*.sh; do
    if [ -r "$rc" ]; then
        . "$rc"
    fi
  done
  unset rc
fi

bind -m vi-insert '"\C-x\C-e": edit-and-execute-command'

if command -v fzf &> /dev/null; then
  bind -m vi-command -x '"\C-o":fzf-select-session'
  bind -m vi-insert -x '"\C-o":fzf-select-session'
  bind -m vi-command -x '"\C-[":fzf-select-repos'
  bind -m vi-command -x '"\C-f":fzf-git-fixup'
fi

[ -f ~/.bashrc.local ] && source ~/.bashrc.local

alias bk='bookmark.sh'
alias ls='ls -G'
alias ll='ls -alFh'
