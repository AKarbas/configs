# Not bat's README global aliases: those also expand in sourced code, e.g. `[[ -h $file ]]`.

function _accept_line_with_bat_help() {
  [[ $BUFFER =~ '[[:space:]](-h|--help)[[:space:]]*$' ]] && BUFFER+=' |& bat -plhelp'
  zle .accept-line
}
zle -N accept-line _accept_line_with_bat_help
