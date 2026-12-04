# sh.rustup.rs does not target Windows; use rustup-init.exe there
case $(uname) in MINGW*|MSYS*|CYGWIN*) ;; *)
  if [ ! -d "$HOME/.cargo" ]; then
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
  fi
esac

[ -f "$HOME/.cargo/env" ] && source "$HOME/.cargo/env"
