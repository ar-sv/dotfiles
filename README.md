# Dotfiles

Shared macOS development environment.

## Before You Start

- Use macOS.
- Make sure your GitHub SSH key can clone `git@github.com:ar-sv/dotfiles.git`.
- If the installer opens the Xcode Command Line Tools prompt, finish that install and run `./install.sh` again.

## New Machine Setup

Clone the repo and run the installer:

```bash
git clone git@github.com:ar-sv/dotfiles.git ~/dev/dotfiles
cd ~/dev/dotfiles
./install.sh
```

The installer is safe to re-run. It checks Xcode Command Line Tools, installs Homebrew if needed, installs Homebrew packages, links shell/git/editor config, and applies app settings.

## Personal Config

After the installer finishes, create local config files for values that should not be committed:

```bash
cp examples/gitconfig.local.example ~/.gitconfig.local
cp examples/zshrc.local.example ~/.zshrc.local
```

Then edit them:

- `~/.gitconfig.local`: set your Git name, email, and signing key.
- `~/.zshrc.local`: add machine-specific paths, aliases, and environment variables.

Restart your terminal after editing local shell config.

## Raycast Script Commands

Raycast stores its script directories in its own database, so the installer cannot
register them. Add the directory once per machine:

Raycast Settings → Extensions → Script Commands → Add Script Directory →
`~/dev/dotfiles/apps/raycast/scripts`

New scripts dropped into that directory are picked up automatically.

## Rex

Install [Rex for Mac](https://www.superlogical.com/rex/docs/installation)
separately. Before the first install, back up any standalone
`~/.config/rex/init.lua`. The installer links [the Rex package](packages/rex/.config/rex)
into `~/.config/rex/` and installs JetBrainsMono Nerd Font.

With Rex open, run `rex config check && rex config reload`. Press **Cmd+Shift+P**
and choose **Apply Warp Dark** once per Mac. This imports the palette, sets
14 pt text and 8 pt padding, and enables a steady block cursor and copy on
selection. Repeat the action after changing the palette or Mac preferences
in [init.lua](packages/rex/.config/rex/init.lua). It works from the palette
with Remote Control off.

| Shortcut | Action |
| --- | --- |
| `Cmd+\` | Show or hide Rex from any app |
| Cmd+D / Cmd+Shift+D | Split right / down |
| Cmd+Option+Arrow / Cmd+Control+Arrow | Focus / resize a pane |
| Cmd+Shift+Enter | Zoom or restore a pane |
| `Option+Cmd+[` / `Option+Cmd+]` | Previous / next tab in the current session |
| `Ctrl+Option+Cmd+[` / `Ctrl+Option+Cmd+]` | Previous / next session |
| `Cmd+Shift+[` / `Cmd+Shift+]` | Previous / next tab |
| Cmd+Left / Cmd+Right | Start / end of the command line |
| Cmd+Up / Cmd+Down | Previous / next prompt |
| Cmd+K / Cmd+Z | Clear the terminal / undo close |
| Shift+Enter | Send a newline |
| Cmd+Shift+, | Reload the Lua config |

New Zsh shells in Rex report commands lasting at least 10 seconds to Rex's
activity indicators and notifications. The installer pins the quick terminal
to the top at 45% of the screen height. Assign a separate quick terminal
shortcut in Rex settings if you want one.

To relink only Rex, run `stow --dir=packages --target="$HOME" --restow rex`
from the repo root. Run `rex keymap` to inspect the configured bindings.

## Common Commands

```bash
./install.sh  # Set up or re-apply this repo
make update   # Pull latest changes and re-run setup
make help     # Show maintenance commands
```

## Updating Tools

Edit `Brewfile`, then run:

```bash
./install.sh
```

Commit and push the Brewfile change after confirming the install works.

## What Gets Configured

- CLI tools and apps from `Brewfile`
- Zsh, Git, Starship, shell defaults, Neovim, and Rex via GNU Stow
- fzf shell integration
- VS Code and Cursor user settings when those files do not already exist
- Raycast script commands (directory added manually once, see above)

## How It Works

- `install.sh` is the main onboarding entry point.
- `Brewfile` declares Homebrew dependencies.
- `packages/` contains files that GNU Stow symlinks into `$HOME`.
- `apps/` contains app-specific config that is copied or loaded separately.
- `examples/` contains templates for local-only personal config.

## Structure

```text
dotfiles/
├── packages/           # Stow packages symlinked into $HOME
│   ├── git/            # ~/.config/git/
│   ├── nvim/           # ~/.config/nvim/
│   ├── rex/            # ~/.config/rex/
│   ├── shell/          # ~/.fzf.zsh, ~/.hushlogin, ~/.gemrc
│   ├── starship/       # ~/.config/starship.toml
│   └── zsh/            # ~/.zshrc
├── apps/               # App configs not managed by Stow
│   ├── raycast/        # Raycast script commands
│   ├── vscode/
│   └── cursorrules/
├── examples/           # Local config templates
├── Brewfile
├── Makefile
└── install.sh
```
