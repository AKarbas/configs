# ZVM_SYSTEM_CLIPBOARD_ENABLED also copies deletes and changes.

functions[_zvm_yank_orig]=$functions[zvm_yank]
function zvm_yank() {
  _zvm_yank_orig "$@"
  _zvm_copy_cutbuffer
}

functions[_zvm_change_surround_text_object_orig]=$functions[zvm_change_surround_text_object]
function zvm_change_surround_text_object() {
  _zvm_change_surround_text_object_orig "$@"
  local keys=($(zvm_parse_surround_keys))
  [[ ${1:-$keys[1]} == y* ]] && _zvm_copy_cutbuffer
}

function _zvm_copy_cutbuffer() {
  if [[ -n $SSH_CONNECTION ]]; then
    local osc52_payload=$(print -rn -- "$CUTBUFFER" | base64 | tr -d '\n')
    printf '\e]52;c;%s\a' "$osc52_payload"
  else
    ZVM_SYSTEM_CLIPBOARD_ENABLED=true zvm_clipboard_copy_buffer
  fi
}
