#!/usr/bin/env bash
# Claude Code status line. Claude Code sends the session data as JSON on stdin.
#   Row 1: folder, git, Azure   (starship, the "claude" profile in starship.toml)
#   Row 2: model, context used, plan limits, lines changed
export LC_ALL=C.UTF-8

IFS=$'\x1f' read -r dir model effort fast ctx five five_at week week_at cost added removed < <(
  jq -r '[
    .workspace.current_dir, .model.display_name, .effort.level,
    (if .fast_mode then "fast" else "" end),
    (.context_window.used_percentage // 0 | round),
    (.rate_limits.five_hour | (.used_percentage | if . then round else . end), .resets_at),
    (.rate_limits.seven_day | (.used_percentage | if . then round else . end), .resets_at),
    .cost.total_cost_usd, .cost.total_lines_added, .cost.total_lines_removed
  ] | map(. // "" | tostring) | join("\u001f")'
)

reset=$'\e[0m' dim=$'\e[37m' red=$'\e[31m' green=$'\e[32m' yellow=$'\e[33m' blue=$'\e[1;34m'

level() { # colour for a percentage
  if (($1 >= 80)); then printf %s "$red"; elif (($1 >= 60)); then printf %s "$yellow"; else printf %s "$green"; fi
}

limit() { # label, percent, reset time (epoch), time format
  local at=""
  [[ $3 ]] && printf -v at " ↻ %($4)T" "$3"
  printf '%s' "${dim}$1 $(level "$2")$2%${dim}${at}${reset}"
}

# Row 1. STARSHIP_SHELL is inherited from zsh and would add zsh escapes.
if cd "$dir" 2>/dev/null; then
  where=$(STARSHIP_SHELL=sh starship prompt --profile claude 2>/dev/null)
  [[ $where ]] && printf '%s\n' "${where#$'\n'}"
fi

# Row 2
filled=$((ctx > 100 ? 10 : (ctx + 5) / 10))
printf -v on '%*s' "$filled" ''
printf -v off '%*s' "$((10 - filled))" ''
parts=(
  "${blue}${model}${reset}${dim}${effort:+ $effort}${fast:+ $fast}${reset}"
  "$(level "$ctx")${on// /█}${dim}${off// /░} $(level "$ctx")${ctx}%${dim} context${reset}"
)
[[ $five ]] && parts+=("$(limit 5h "$five" "$five_at" %H:%M)")
[[ $week ]] && parts+=("$(limit week "$week" "$week_at" '%a %H:%M')")
# Cost is only an estimate, so show it just when there are no plan limits
[[ ! $five && ! $week && $cost ]] && parts+=("${yellow}\$$(printf %.2f "$cost")${reset}")
((added + removed)) && parts+=("${green}+${added:-0} ${red}-${removed:-0}${dim} lines${reset}")

row=${parts[0]}
for part in "${parts[@]:1}"; do row+="${dim} │ ${reset}${part}"; done
printf '%s\n' "$row"
