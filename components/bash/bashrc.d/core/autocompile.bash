# auto compile
function regenbashrc() {
  echo regenbashrc
  # Windows installs python, not python3
  $(command -v python3 || command -v python) ~/dotfiles/regenbashrc.py
}
