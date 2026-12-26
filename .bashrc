if [[ $- != *i* ]]; then
  return 0
fi

if command -v zsh >/dev/null 2>&1; then
  exec zsh
fi
