# 🛠️ MacAutoSetup

A lean, modern development environment for macOS that brings the Linux tiling window manager experience to Mac — with minimal fuss.

## ✨ Core Features

- 🚀 Zsh with Zap — plugin manager for a clean, fast shell
- 🧠 Raycast — fast launcher & automation
- 🪟 OmniWM — tiling window manager (dwindle layout) with built-in focus borders and a native status bar
- 🧑‍💻 Astronvim — full-featured, sane Neovim IDE config
- 🧘 Minimal Vim config — if you want to keep it light
- 🖋️ GNU Stow — simple, modular dotfile management
- 🧰 Essential GNU utilities — sed, coreutils, gawk, etc.
- brew bundle

## 🎯 Philosophy

- Terminal-first, keyboard-driven workflow
- Get up and running fast
- Modular, understandable configuration — no hidden magic
- LOW configuration (I use tmux a lot but 0 config for it) for improved portability
- Dotfile hygiene - I yoinked the .zsh.d idea from a youtube video that I have
  forgotten but would LOVE to credit. If someone knows the video on "the dot problem"
  or something like that, please point that out to me and let me know!

### You may be asking, why astronvim? Aren't you a vim nerd who handles his own config

Okay ... so, here's my thinking about astronvim.

I have run my own vim configs for almost 10 years now. I love it. It's fun. It breaks a lot!

I've come to some conclusions about **CONFIGURATION**:

1. The less you configure things, the more portable your knowledge of the thing is.
2. The less you configure things, the more you learn THE TOOL ITSELF, instead of YOUR CONFIGURATION of that tool
3. Leverage Defaults and Leverage Community

So I prefer to use defaults as much as possible OR leverage things maintained by a community.

Astronvim is the latter. I keep 0 plugin, minimal configuration Vim too for lightweight editing.

- together, these require next to no configuration on my part and give me 99% of the workflow I was used to with a home-grown config

It feels, to me, as if the neovim community has converged on a mostly consistent set of tools and hotkeys
for the general flow of neovim as pseudo-IDE. I ran the Primeagen's Neovim setup tutorial + my own tweaks
for a few years, and it was great but eventually things broke. I just got tired of fixing my editor instead of
editing.

Given, that I feel neovim as a pseudo-IDE has mostly converged ... most "neovim distributions" feel pretty close
to what I'd expect and what I was already using with my home-grown config.

So Astronvim gives me what I expect and mostly already had, while off-loading maintenance to a community.

I would, however, HIGHLY RECOMMEND, if you don't know Vim or, have never managed your own config, to run vanilla vim
as well as try managing your own config for a bit. You will learn things. Also read practical vim.

## 🔧 Installation

### ✅ If you have Git

```sh
git clone https://github.com/NLaundry/MacAutoSetup.git ~/Projects/MacAutoSetup
cd ~/Projects/MacAutoSetup
./bootstrap.sh
```

### 🌀 If you only have curl (fresh macOS install)

```
bash <(curl -fsSL https://raw.githubusercontent.com/NLaundry/MacAutoSetup/main/bootstrap-nogit.sh)
```

This will:

1. Install Xcode CLI tools (for Git)
2. Install Homebrew
3. Clone this repo
4. Run the full setup

## 📦 What Gets Installed

The Brewfile covers all the essentials:

### 🧰 CLI Tools

git, fzf, ripgrep, bat, htop, lazygit, lazysql, awscli, jq, gh, tmux, sesh, zoxide, eza, workmux, stow, neovim, kubectl, tailscale, coreutils, gnu-sed, findutils, gawk

### 💻 GUI Apps

raycast, omniwm, ghostty, iterm2, visual-studio-code, docker, caffeine

### 🖥️ Fonts

JetBrains Mono Nerd Font (for beautiful glyphs and coding ligatures)

### 🧪 Dev Environment

python, pipx, node, nvm

## 🪟 Window Manager (OmniWM)

[OmniWM](https://github.com/OmniNull/OmniWM) replaces the old AeroSpace + SketchyBar + JankyBorders setup.
Its config lives in `dotfiles/omniwm/.config/omniwm/` and `bootstrap.sh` symlinks it to `~/.config/omniwm`.
OmniWM reloads the files when you save them.

| File | What it configures |
|---|---|
| `settings.luau` | Dwindle layout, workspaces 1–9, gaps, focus border (Rosé Pine iris) |
| `init.luau` | Keybindings and modes (ported from the AeroSpace config) |
| `shell/shell.luau` | Native bar: Apple menu, workspaces, active app, volume, battery, clock (rose-pine theme) |

### ⌨️ Keybindings

| Keys | Action |
|---|---|
| `Alt+Enter` / `Alt+B` / `Alt+E` | Open rex / Zen / Finder in `$HOME` |
| `Alt+C` | Screenshot a region to the clipboard |
| `Alt+Q` | Close the focused window |
| `Alt+H/J/K/L` | Focus left / down / up / right |
| `Alt+Shift+H/J/K/L` | Move the window |
| `Alt+-` / `Alt+=` | Shrink / grow the focused window |
| `Alt+F` | Fullscreen |
| `Alt+S` / `Alt+W` | Toggle split orientation / swap the split |
| `Alt+Shift+Space` | Toggle floating |
| `Alt+1…9` / `Alt+Shift+1…9` | Go to workspace / move the window to workspace |
| `Alt+Shift+Tab` | Move the current workspace to the next monitor (wraps around) |
| `Alt+R` | Resize mode: `H/J/K/L` resize, `Enter`/`Esc` exit |
| `Alt+Shift+;` | Service mode (one shot): `R` balance sizes, `F` toggle floating, `Backspace` close other windows, `Shift+H/J/K/L` choose where the next window opens |

### ⚠️ Config gotchas

- Workspace `id`s in `settings.luau` must be UUIDs. If any value is invalid, OmniWM ignores the whole file and uses its defaults.
- Options in `shell.luau` go inside `profiles = { default = { ... } }`.
- In `init.luau`, a key combination can't be bound in the main mode and inside another mode at the same time. If it is, the whole file is discarded.
- `omniwmctl query shell-widgets --format json` lists bar config problems.

## 🧑‍💻 Dev Flow (tmux + nvim + Claude)

Every project opens as a tmux session with two windows. Window and pane share the name:

| Window | Pane | Runs |
|--------|------|------|
| 1 `vim` | `vim` | `nvim .` |
| 2 `claude` | `claude` | `claude` |

Quitting nvim/claude leaves a shell in that window.

- **tmux-sessionizer** (`Ctrl+f` in zsh, `prefix f` in tmux): fzf tree of `~/development`. It shows each language folder and the projects inside it (`dotnet/ → CQRSBasic`). Searching `dotnet cqrs` works. If two projects share a folder name, the second session gets `<parent>-<name>`.
- **sesh** (`prefix s`): lists, switches to and kills sessions. It also lists configured sessions and zoxide history. Opening a `~/development/*/*` folder through sesh gives the same vim/claude layout.
- **workmux** (`prefix b`, `prefix C-w`): one worktree per branch, each in its own session `<project>@<branch>` with the same layout. Worktrees go in `<project>__worktrees/`, which the sessionizer hides.

The layout is defined in one script, `dotfiles/tmux/bin/tmux-dev-session`. The sessionizer and sesh both call it. workmux has the same layout in `dotfiles/workmux/.config/workmux/config.yaml`.

### ⌨️ Keybindings (prefix = `Ctrl+a`)

| Keys | Action |
|------|--------|
| `Ctrl+f` (zsh) | tmux-sessionizer: pick a project → session vim + claude |
| `prefix f` | tmux-sessionizer in a popup |
| `prefix s` | sesh: sessions picker (popup) |
| `prefix S` | tmux's built-in session tree |
| `prefix L` | previous session (`sesh last`) |
| `prefix 1` / `prefix 2` | `vim` / `claude` window |
| `prefix b` | git branches of the current repo → open as a worktree session |
| `prefix g` | lazygit (popup) |
| `prefix C-w` | workmux dashboard, worktrees tab |
| `prefix C-s` | workmux dashboard, agents tab (Claude status per worktree) |

Inside the **sesh** picker: `enter` connect, `ctrl-d` kill session, `ctrl-a` all, `ctrl-t` running, `ctrl-g` configured, `ctrl-x` zoxide, `ctrl-f` `~/development` projects.

Inside the **branches** picker (`prefix b`): `enter` open the branch as a worktree session (reuses an existing one), `ctrl-n` new branch + worktree named after the query, `ctrl-s` plain `git switch`, `ctrl-r` show remote branches. `*` marks the current branch and `◆` marks branches that already have a worktree.

workmux from the shell (`wm` alias): `wm add <branch>`, `wm add <branch> -p "prompt for claude"`, `wm list`, `wm merge`, `wm remove`.

### 🦖 Same flow in Rex

`dotfiles/rex/.config/rex/init.lua` binds the same keys (`Ctrl+a` prefix) in the Rex app, and the same picker scripts run in its floating panes. In a Rex terminal outside tmux, they create Rex sessions instead of tmux ones: `tmux-dev-session` hands over to `rex-dev-session`, and sesh and workmux detect Rex through `$REX_BLOCK`.

- The popups' actions in `init.lua` only open the pane and return: Rex holds the keyboard until an action ends, so one that waited for its popup would freeze it.
- `prefix f`, `s` and `b`, `Ctrl+f` in zsh, `wm add` and jumping to an agent from the workmux dashboard need **Remote Control** (Rex Settings) to switch sessions. Without it they only create the session; open it with `prefix S`.
- `prefix S` opens Rex's own session switcher.

#### ⌨️ Rex keybindings (prefix = `Ctrl+a`)

A Rex tab is a tmux window. Symbols are bound by their position on a US keyboard (`^` is `Shift+6`), so they may be on other keys in another layout. `rex keymap | grep 'ctrl+a'` prints the live list.

From `.tmux.conf`:

| Keys | Action |
|------|--------|
| `prefix f` | tmux-sessionizer: pick a project → session vim + claude |
| `prefix s` | sesh: connect to, create and kill sessions |
| `prefix S` | Rex's session switcher |
| `prefix L` | last session |
| `prefix b` | git branches of the current repo → open as a worktree session |
| `prefix g` | lazygit |
| `prefix C-w` | workmux dashboard, worktrees tab |
| `prefix C-s` | workmux dashboard, agents tab (Claude status per worktree) |
| `prefix D` | open the folder's `TODO.md` in nvim, or the personal todo |
| `prefix h` / `j` / `k` / `l` | focus the pane to the left / below / above / to the right |
| `prefix ^` | go back to the previous location |
| `prefix 1` … `9` | go to tab 1 … 9 |
| `prefix r` | reload the Rex config |
| `prefix C-a` | send a literal `Ctrl+a` to the terminal |

From tmux's default key table:

| Keys | Action |
|------|--------|
| `prefix c` | new tab |
| `prefix n` / `p` | next / previous tab |
| `prefix ,` | rename the tab |
| `prefix &` | close the tab |
| `prefix %` / `"` | split to the right / below |
| `prefix` + arrows | focus the pane in that direction |
| `prefix o` | focus the next pane |
| `prefix ;` | go back to the previous location (same as `^`) |
| `prefix z` | toggle pane zoom |
| `prefix x` | close the pane |
| `prefix !` | move the pane to a new tab |
| `prefix Space` | balance pane sizes (tmux: next layout) |
| `prefix C-arrows` / `M-arrows` | resize the pane by 1 / 5 |
| `prefix w` | Rex's session switcher (same as `S`) |
| `prefix $` | rename the session |
| `prefix (` / `)` | previous / next session |
| `prefix [` / `]` | copy mode / paste |
| `prefix d` | hide or show Rex (tmux: detach) |
| `prefix :` / `?` | command palette |

## 📁 Dotfiles & Config

Dotfiles are managed using GNU Stow.

Directory structure:

```
dotfiles/
├── zsh/
├── nvim/        # Minimal Neovim config
├── vim/         # Classic Vim config (optional)
├── tmux/        # .tmux.conf, tmux-sessionizer, bin/ (dev flow scripts)
├── rex/         # Rex init.lua and dev flow scripts (same keys as tmux)
├── sesh/        # Session manager config
├── workmux/     # Git worktree + tmux config
├── omniwm/      # Tiling window manager, borders and status bar config
├── aerospace/   # Legacy (replaced by OmniWM, kept for reference)
├── sketchybar/  # Legacy (replaced by OmniWM's bar, kept for reference)
├── iterm2/
├── ghostty/
└── …
```

Each folder maps to $HOME. For example:

```
stow –target=$HOME zsh nvim ghostty
```

creates symlinks for config files in your home directory.

## ✅ Result

- Feels like a Linux tiling WM (i3/bspwm style), but polished for Mac
- Astronvim or minimal Vim: pick your workflow
- Tiling window control and keybindings
- Clean terminal with Nerd Font and modern CLI tools
- Shell and dev tools ready for Python, Node, AWS, and Kubernetes

# Change vim distro

# required

mv ~/.config/nvim{,.bak}

# optional but recommended

mv ~/.local/share/nvim{,.bak}
mv ~/.local/state/nvim{,.bak}
mv ~/.cache/nvim{,.bak}
