dotfiles
==============

## Usage

```
$ cd ~/dotfiles
$ ./install.py [PROFILE]
$ ./regenzshrc.py
```

On Windows, run it from Git Bash or PowerShell as `py install.py all`, with Developer Mode on so non-admin symlinks work. Install Neovim there with `winget install Neovim.Neovim`.

`install.py` creates symbolic links defined in `install.conf`.
A `[name.<platform>]` section (`linux`, `macos`, `windows`) replaces `[name]` on that platform, and an empty one skips the component. WSL counts as Linux.
On native Windows, `zsh`, `tmux`, `kitty`, `env` and `xkb` are skipped and nvim links to `%LOCALAPPDATA%\nvim`. macOS skips `env` and `xkb`.
`regenzshrc.py` generates `.zshrc` from `zshrc.d/**/*.zsh`. After the first generation, `.zshrc` auto-regenerates when files under `.zshrc.d/` change.

## Profiles

| Profile | Description |
|---------|-------------|
| `all`   | Full desktop setup |
| `server`| Minimal server setup |

## Components

| Component | Description |
|-----------|-------------|
| `zsh`     | zsh config, modular `zshrc.d/` |
| `bash`    | bash config |
| `nvim`    | Neovim config (Lua) |
| `tmux`    | tmux config |
| `git`     | gitconfig, gitignore |
| `kitty`   | Kitty terminal config |
| `python`  | Python startup |
| `claude`  | Claude Code settings |
| `env`     | Environment variables (`environment.d`) |
| `xkb`     | Custom keyboard layout |
| `bin`     | Utility scripts |
