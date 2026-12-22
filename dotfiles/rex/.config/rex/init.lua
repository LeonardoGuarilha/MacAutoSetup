-- Rex: configuração padrão + atalhos importados do ~/.tmux.conf
-- (e da tabela de teclas padrão do tmux, que o seu tmux.conf usa por baixo).
-- Tudo fica atrás do prefixo, então os atalhos nativos do Rex continuam iguais.

local P = "ctrl+a"  -- set-option -g prefix C-a

local function bind(key, action, args)
  rex.bind(P .. ">" .. key, action, args)
end

---------------------------------------------------------------------------
-- Ações customizadas (equivalentes aos comandos do tmux.conf)
---------------------------------------------------------------------------

-- #{pane_current_path}: the directory of the pane's foreground program ("pwd"
-- only knows what the shell reports, and this zsh reports nothing).
local function current_dir()
  local r = rex.block.call("com.superlogical.terminal", "process", {})
  local dir = r and r.foreground and r.foreground.cwd
  if dir and dir ~= "" then return dir end
  return os.getenv("HOME")
end

-- bind D neww -c "#{pane_current_path}" "... nvim TODO.md ..."
rex.action{
  name = "tmux_todo",
  title = "tmux: Open TODO in nvim",
  run = function(ctx, args)
    rex.session.new_window{
      layout = rex.layout.block{
        flavor = "com.superlogical.terminal.shell",
        options = {
          cwd = current_dir(),
          command = { "sh", "-c",
            '[ -e TODO.md ] && exec nvim TODO.md || exec nvim "$HOME/.dotfiles/personal/todo.md"' },
        },
      },
    }
  end,
}

-- display-popup -E: opens a command in a floating pane that closes with it.
-- The action must return right away: the app holds the keyboard until it does,
-- so waiting here for the popup to close would leave it unable to get any key.
-- The scripts switch the visible session themselves (see rex-select), which
-- needs Settings > Remote Control on.
local HOME = os.getenv("HOME")

local function popup(name, title, w, h, command)
  rex.action{
    name = name,
    title = title,
    run = function(ctx, args)
      local argv = { "env", "REX_POPUP=1" }
      for _, a in ipairs(command) do table.insert(argv, a) end
      local layer, err = rex.session.new_layer{
        focus = true,
        bounds = { (1 - w) / 2, (1 - h) / 2, w, h },
        layout = rex.layout.block{
          flavor = "com.superlogical.terminal.shell",
          options = { cwd = current_dir(), command = argv },
        },
      }
      if not layer then error(err, 0) end
    end,
  }
end

local BIN = HOME .. "/.local/bin/"
popup("tmux_sessionizer", "tmux: Sessionizer",          0.8,  0.8,  { HOME .. "/.config/tmux-sessionizer" })
popup("tmux_sesh",        "tmux: Sessions (sesh)",      0.8,  0.75, { BIN .. "tmux-sesh-picker" })
popup("tmux_branches",    "tmux: Branches (workmux)",   0.85, 0.75, { BIN .. "tmux-git-branches" })
popup("tmux_lazygit",     "tmux: lazygit",              0.9,  0.9,  { "lazygit" })
popup("tmux_worktrees",   "tmux: workmux worktrees",    0.9,  0.8,  { "workmux", "dashboard", "--tab", "worktrees" })
popup("tmux_agents",      "tmux: workmux agents",       0.9,  0.8,  { "workmux", "dashboard" })

-- bind L run-shell "sesh last"
rex.action{
  name = "tmux_last_session",
  title = "tmux: Last session",
  run = function(ctx, args)
    local r, err = rex.call("focus_history.reverse", { not_session_id = ctx.session_id })
    if not r then error(err, 0) end
    if r.reversed then
      rex.client.queue("session.select", { session_id = r.session_id })
    end
    return r.session_id
  end,
}

---------------------------------------------------------------------------
-- ~/.tmux.conf
---------------------------------------------------------------------------
bind("ctrl+a",  "pane.send_key", { key = "ctrl+a" })  -- bind-key C-a send-prefix
bind("r",       "client.config.reload")               -- bind r source-file
bind("shift+6", "client.navigate.back")               -- bind ^ last-window
bind("h", "pane.focus", { direction = "left" })       -- select-pane -L
bind("j", "pane.focus", { direction = "down" })       -- select-pane -D
bind("k", "pane.focus", { direction = "up" })         -- select-pane -U
bind("l", "pane.focus", { direction = "right" })      -- select-pane -R
bind("shift+d", "tmux_todo")                          -- bind D
-- dev flow (same popups as .tmux.conf)
bind("f",       "tmux_sessionizer")                   -- bind f
bind("s",       "tmux_sesh")                          -- bind s
bind("shift+s", "session.switch")                     -- bind S choose-tree
bind("shift+l", "tmux_last_session")                  -- bind L
bind("b",       "tmux_branches")                      -- bind b
bind("g",       "tmux_lazygit")                       -- bind g
bind("ctrl+w",  "tmux_worktrees")                     -- bind C-w
bind("ctrl+s",  "tmux_agents")                        -- bind C-s
-- set -g base-index 1: prefix 1..9 vai para a aba 1..9
for i = 1, 9 do bind(tostring(i), "client.tab.goto", { index = i }) end

---------------------------------------------------------------------------
-- Tabela padrão do tmux (com o prefixo acima)
---------------------------------------------------------------------------
bind("c",       "client.tab.new")                         -- new-window
bind("shift+7", "client.tab.close")                       -- & kill-window
bind(",",       "client.tab.rename")                      -- rename-window
bind("n",       "client.tab.next")                        -- next-window
bind("p",       "client.tab.previous")                    -- previous-window
bind("w",       "session.switch")                         -- choose-tree
bind("shift+4", "session.rename")                         -- $ rename-session
bind("shift+9", "session.previous")                       -- ( switch-client -p
bind("shift+0", "session.next")                           -- ) switch-client -n
bind("shift+'", "pane.split", { direction = "down" })     -- " split-window -v
bind("shift+5", "pane.split", { direction = "right" })    -- % split-window -h
bind("left",  "pane.focus", { direction = "left" })
bind("down",  "pane.focus", { direction = "down" })
bind("up",    "pane.focus", { direction = "up" })
bind("right", "pane.focus", { direction = "right" })
bind("o",       "pane.focus_next")                        -- select-pane next
bind(";",       "client.navigate.back")                   -- last-pane
bind("z",       "pane.zoom")                              -- resize-pane -Z
bind("x",       "pane.close")                             -- kill-pane
bind("shift+1", "pane.move_to_new_tab")                   -- ! break-pane
bind("space",   "pane.balance")                           -- next-layout (aprox.)
for _, d in ipairs({ "left", "right", "up", "down" }) do  -- resize-pane
  bind("ctrl+" .. d, "pane.resize", { direction = d, amount = 1 })
  bind("alt+" .. d,  "pane.resize", { direction = d, amount = 5 })
end
bind("[",       "pane.copy_mode.enter")                   -- copy-mode (mode-keys vi)
bind("]",       "pane.paste")                             -- paste-buffer
bind("d",       "client.visibility.toggle")               -- detach (esconde o Rex)
bind("shift+;", "client.palette.toggle")                  -- : command-prompt
bind("shift+/", "client.palette.toggle")                  -- ? list-keys
