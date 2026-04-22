# gwts - fuzzy git worktree switcher
# Requires: fzf

gwts() {
  local selected
  # Color palette for worktree groups (cyan, magenta, green, blue, red, yellow)
  local -a palette=('\033[36m' '\033[35m' '\033[32m' '\033[34m' '\033[31m' '\033[33m')
  local -A group_colors
  local color_idx=0
  local lines wt_path group

  # Build the formatted lines with column alignment first
  lines="$({ echo "PATH COMMIT BRANCH"; git worktree list | sed "s|$HOME|~|"; } | column -t)"

  # First pass: assign colors to each unique group
  while IFS= read -r line; do
    [[ "$line" == "PATH "* ]] && continue
    wt_path="${line%% *}"
    group="${wt_path%/*}"
    group="${group:l}"
    [[ "$wt_path" == "$group" ]] && group="__bare__"
    if [[ -z "${group_colors[$group]}" ]]; then
      group_colors[$group]="${palette[$((color_idx % ${#palette[@]}))]}"
      color_idx=$((color_idx + 1))
    fi
  done <<< "$lines"

  # Second pass: colorize and pipe to fzf
  selected="$(while IFS= read -r line; do
    if [[ "$line" == "PATH "* ]]; then
      printf '\033[1;37m%s\033[0m\n' "$line"
    else
      wt_path="${line%% *}"
      group="${wt_path%/*}"
      group="${group:l}"
      [[ "$wt_path" == "$group" ]] && group="__bare__"
      printf "${group_colors[$group]}%s\033[0m\n" "$line"
    fi
  done <<< "$lines" | fzf --ansi --header-lines=1 | awk '{print $1}')"

  selected="${selected/#\~/$HOME}"
  [[ -n "$selected" ]] && cd "$selected"
}
