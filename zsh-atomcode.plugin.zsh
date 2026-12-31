# TAB completion for AtomCode (https://github.com/atomgit-atomcode/atomcode).
# Adapted from the codex plugin in Oh My Zsh (MIT License).

(( $+commands[atomcode] )) || return 0

() {
  # Oh My Zsh sets ZSH_CACHE_DIR and has its completions folder in fpath already.
  local dir="${ZSH_CACHE_DIR:-${XDG_CACHE_HOME:-$HOME/.cache}/zsh-atomcode}/completions"
  [[ -d "$dir" ]] || command mkdir -p "$dir" || return 0
  (( $fpath[(Ie)$dir] )) || fpath=("$dir" $fpath)

  # compinit only knows files that existed when it ran, so bind the command here if it missed ours.
  typeset -gA _comps
  if (( ! $+_comps[atomcode] )); then
    autoload -Uz _atomcode
    _comps[atomcode]=_atomcode
  fi

  # Refresh in the background. Keep the old file if AtomCode fails or prints nothing.
  {
    local tmp="$dir/._atomcode.$$"
    if atomcode completion zsh < /dev/null >| "$tmp" && [[ -s "$tmp" ]]; then
      command mv -f "$tmp" "$dir/_atomcode"
    else
      command rm -f "$tmp"
    fi
  } &> /dev/null &|
}
