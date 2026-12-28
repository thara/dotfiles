# https://github.com/junegunn/fzf
command -v fzf &>/dev/null || return

export FZF_DEFAULT_COMMAND='fd --type f --hidden'
export FZF_DEFAULT_OPTS='--border'
export FZF_TMUX_HEIGHT="50%"
export FZF_CTRL_R_OPTS="--preview 'echo {}' --preview-window down:3:hidden:wrap --bind '?:toggle-preview'"
export FZF_CTRL_T_COMMAND="rg --files --hidden --follow --glob '!.git/*'"
export FZF_CTRL_T_OPTS="--preview 'bat  --color=always --style=header,grid --line-range :100 {}'"
export FZF_ALT_C_COMMAND="fd -t d . | sort"
export FZF_ALT_C_OPTS="--preview 'tree -C {} | head -200'"

eval "$(fzf --bash)"

function fzf-select-session {
  local selected_dir
  selected_dir=$(ghq list | fzf-tmux --query "$LBUFFER" --preview "bat --color=always --style=header,grid --line-range :80 $(ghq root)/{}/README.*")
  echo "$selected_dir"
  if [ -n "$selected_dir" ]; then
    local project_path
    project_path="$(ghq root)/${selected_dir}"
    if [[ -n ${TMUX} ]]; then
      local name=${selected_dir##*/}
      local session=${name//./-}
      tmux new-session -d -c "$project_path" -s "$session" 2>/dev/null
      tmux switch-client -t "$session" 2>/dev/null
    else
      cd "$project_path"
    fi
  fi
}

function fzf-select-repos {
  local selected_dir
  selected_dir=$(ghq list | fzf-tmux --query "$LBUFFER" --preview "bat --color=always --style=header,grid --line-range :80 $(ghq root)/{}/README.*")
  if [ -n "$selected_dir" ]; then
    cd "$(ghq root)/${selected_dir}"
  fi
}

function fzf-git-fixup {
  local commit_hash
  commit_hash=$(git log --pretty=format:'%h - %s' --abbrev-commit | fzf --height 40% --reverse --ansi | awk '{print $1}')
  if [ -n "$commit_hash" ]; then
    git commit --fixup "$commit_hash"
  else
    echo "No commit selected"
  fi
}
