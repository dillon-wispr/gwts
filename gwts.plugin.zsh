# gwts - fuzzy git worktree switcher
# Requires: fzf

gwts() {
  local selected
  selected="$({ echo "PATH COMMIT BRANCH"; git worktree list | sed "s|$HOME|~|"; } | column -t | while IFS= read -r line; do
    if [[ "$line" == "PATH "* ]]; then
      printf '\033[1;37m%s\033[0m\n' "$line"
    elif [[ "$line" == *"/conductor/"* ]]; then
      printf '\033[35m%s\033[0m\n' "$line"
    elif [[ "$line" == *"/.claude/worktrees/"* ]]; then
      printf '\033[36m%s\033[0m\n' "$line"
    else
      printf '\033[33m%s\033[0m\n' "$line"
    fi
  done | fzf --ansi --header-lines=1 | awk '{print $1}')"

  selected="${selected/#\~/$HOME}"
  [[ -n "$selected" ]] && cd "$selected"
}
