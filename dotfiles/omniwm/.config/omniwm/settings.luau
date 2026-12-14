--!strict
-- OmniWM settings (migrado do aerospace.toml + JankyBorders)
-- Docs: https://omniwm.app/config/settings-reference/
-- OmniWM recarrega este arquivo ao salvar. Um erro de sintaxe faz o arquivo inteiro ser ignorado.

return {
    general = {
        defaultLayoutType = "dwindle",
        hotkeysEnabled = true,
        ipcEnabled = true, -- necessário para o omniwmctl
    },

    -- Sem atalhos padrão do OmniWM: todos os atalhos vêm do init.luau
    hotkeys = {},

    -- Workspaces persistentes 1..9 (persistent-workspaces do AeroSpace)
    workspaces = {
        { id = "E98C671C-E961-479C-A90D-7A63D863A5FE", name = "1", layoutType = "dwindle", monitorAssignment = { type = "main" } },
        { id = "6116475E-26A5-4725-B9D3-5A032CB12BE8", name = "2", layoutType = "dwindle", monitorAssignment = { type = "main" } },
        { id = "D8EB4D70-77A5-4E9A-9E73-1CE29C0F2633", name = "3", layoutType = "dwindle", monitorAssignment = { type = "main" } },
        { id = "EBDCD9E3-5A34-4593-9608-32FB01ADD4EC", name = "4", layoutType = "dwindle", monitorAssignment = { type = "main" } },
        { id = "5D1D5278-D3E0-41F4-99FA-B0CCD95591E8", name = "5", layoutType = "dwindle", monitorAssignment = { type = "main" } },
        { id = "19084C83-4B1C-4BFB-89FB-3605231FD4E5", name = "6", layoutType = "dwindle", monitorAssignment = { type = "main" } },
        { id = "ABF8984C-1F59-4B65-9BC6-B7451568DF28", name = "7", layoutType = "dwindle", monitorAssignment = { type = "main" } },
        { id = "F6003FCB-4C20-496C-83C8-95E0A72F9685", name = "8", layoutType = "dwindle", monitorAssignment = { type = "main" } },
        { id = "34036456-0E63-4666-B8ED-B2D2CB00B067", name = "9", layoutType = "dwindle", monitorAssignment = { type = "main" } },
    },

    -- [gaps] do AeroSpace: inner 5 / outer 5.
    -- O outer.top=40 existia para o SketchyBar; a barra nativa reserva o próprio espaço.
    gaps = {
        size = 5,
        outer = { left = 5, right = 5, top = 5, bottom = 5 },
    },

    dwindle = {
        useGlobalGaps = true,
        smartSplit = true,
    },

    -- JankyBorders: width=8 active_color=0xffc4a7e7 (Rose Pine "iris")
    borders = {
        enabled = true,
        width = 8,
        color = { red = 0.7686, green = 0.6549, blue = 0.9059, alpha = 1.0 },
        darkColor = { red = 0.7686, green = 0.6549, blue = 0.9059, alpha = 1.0 },
        -- inactive_color (0xff26233a) não tem equivalente; o mais próximo é escurecer as janelas sem foco.
        inactiveWindowDimming = { enabled = false, direction = "dark", strength = 0.2 },
    },

    focus = {
        -- AeroSpace: on-focused-monitor-changed = move-mouse monitor-lazy-center (aproximação)
        moveMouseToFocusedWindow = false,
        crossesMonitorAtEdge = true,
    },
}
