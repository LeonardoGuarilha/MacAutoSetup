--!strict
-- OmniWM keybinds (migrado de [mode.*.binding] do aerospace.toml)
-- Docs: https://omniwm.app/config/init-luau/
-- `launch` executa o argv direto (sem shell), por isso os caminhos absolutos.

local wm = omniwm
local cmd = wm.cmd
local set = wm.keymap.set

local DIRS = { H = "left", J = "down", K = "up", L = "right" }

---------------------------------------------------------------------------
-- Apps / ações
---------------------------------------------------------------------------
set("Option+Return", wm.act.launch({ "/usr/bin/open", "-n", "-a", "rex" }))
set("Option+B", wm.act.launch({ "/usr/bin/open", "-n", "-a", "zen" }))
set("Option+E", wm.act.launch({ "/bin/sh", "-c", 'open "$HOME"' }))
set("Option+C", wm.act.launch({ "/usr/sbin/screencapture", "-i", "-c" }))
-- AeroSpace: close --quit-if-last-window (OmniWM só fecha a janela)
set("Option+Q", cmd.closeFocusedWindow())

---------------------------------------------------------------------------
-- Foco / mover
---------------------------------------------------------------------------
for key, dir in DIRS do
    set("Option+" .. key, cmd.focus(dir))
    set("Option+Shift+" .. key, cmd.move(dir))
end

-- resize smart -50 / +50
set("Option+Minus", cmd.resizeFocused("shrink"), { repeatWhileHeld = true })
set("Option+Equal", cmd.resizeFocused("grow"), { repeatWhileHeld = true })

set("Option+F", cmd.toggleFullscreen())

-- Não há accordion no dwindle: alt-s alterna a orientação do split, alt-w troca os lados
set("Option+S", cmd.toggleSplit())
set("Option+W", cmd.swapSplit())

-- layout floating tiling
set("Option+Shift+Space", cmd.toggleFocusedWindowFloating())

---------------------------------------------------------------------------
-- Workspaces
---------------------------------------------------------------------------
for i = 1, 9 do
    set("Option+" .. i, cmd.switchWorkspace(i))
    set("Option+Shift+" .. i, cmd.moveToWorkspace(i))
end

-- move-workspace-to-monitor --wrap-around next
-- Monitores ordenados da esquerda para a direita; depois do último volta ao primeiro.
-- force = true: os workspaces têm monitorAssignment fixo no settings.luau.
-- reads "details"/"frames" são necessários para vir focused/current e frame.
set("Option+Shift+Tab", function(ctx)
    local ws = nil
    for _, w in ctx.workspaces or {} do
        if w.focused or (ws == nil and w.current) then ws = w end
    end
    local monitors = {}
    for _, m in ctx.monitors or {} do
        if m.frame then table.insert(monitors, m) end
    end
    if ws == nil or ws.monitor == nil or #monitors < 2 then return end
    table.sort(monitors, function(a, b)
        local fa, fb = a.frame :: any, b.frame :: any
        if fa.x ~= fb.x then return fa.x < fb.x end
        return fa.y < fb.y
    end)
    local idx = nil
    for i, m in monitors do
        if m.id == ws.monitor then idx = i end
    end
    if idx == nil then return end
    local cur = monitors[idx].frame :: any
    local nxt = monitors[idx % #monitors + 1].frame :: any
    local dx = (nxt.x + nxt.width / 2) - (cur.x + cur.width / 2)
    local dy = (nxt.y + nxt.height / 2) - (cur.y + cur.height / 2)
    local dir
    if math.abs(dx) >= math.abs(dy) then
        dir = if dx > 0 then "right" else "left"
    else
        dir = if dy > 0 then "down" else "up"
    end
    wm.dispatch("workspace", "move-to-monitor", { id = ws.id }, dir, { force = true })
end, { reads = { "workspaces", "monitors", "frames", "details" } })

---------------------------------------------------------------------------
-- Modo resize (alt-r). Escape ou Return voltam ao modo normal.
---------------------------------------------------------------------------
set("Option+R", wm.keymap.mode("resize"))
set("H", cmd.resize("horizontal", "shrink"), { mode = "resize", repeatWhileHeld = true })
set("L", cmd.resize("horizontal", "grow"), { mode = "resize", repeatWhileHeld = true })
set("J", cmd.resize("vertical", "grow"), { mode = "resize", repeatWhileHeld = true })
set("K", cmd.resize("vertical", "shrink"), { mode = "resize", repeatWhileHeld = true })
set("Return", cmd.exitKeyboardMode(), { mode = "resize" })

---------------------------------------------------------------------------
-- Modo service (alt-shift-;). oneShot: volta ao normal após uma ação.
---------------------------------------------------------------------------
set("Option+Shift+Semicolon", wm.keymap.mode("service", { oneShot = true }))
set("R", cmd.balanceSizes(), { mode = "service" }) -- flatten-workspace-tree
set("F", cmd.toggleFocusedWindowFloating(), { mode = "service" })

-- close-all-windows-but-current
set("Delete", function(ctx)
    for _, w in ctx.workspaceWindows or {} do
        if w.id ~= ctx.windowId then
            wm.dispatch("window", "close", w.id)
        end
    end
end, { mode = "service", reads = { "workspaceWindows" } })

-- join-with <dir> → preselect: a próxima janela abre nessa direção.
-- No AeroSpace era alt-shift-hjkl, mas o OmniWM recusa o mesmo atalho no modo normal e
-- num modo (alt-shift-hjkl já move janelas), e um erro descarta o init.luau inteiro.
for key, dir in DIRS do
    set("Shift+" .. key, cmd.preselect(dir), { mode = "service" })
end
