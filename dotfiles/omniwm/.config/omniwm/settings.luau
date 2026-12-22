--!strict
-- OmniWM settings (migrado do aerospace.toml + JankyBorders)
-- Docs: https://omniwm.app/config/settings-reference/
-- OmniWM recarrega este arquivo ao salvar. Um erro de sintaxe faz o arquivo inteiro ser ignorado.

return {
    general = {
        defaultLayoutType = "dwindle",
        hotkeysEnabled = true,
        ipcEnabled = true, -- necessário para o omniwmctl
        preventSleepEnabled = false,
        hyperKeyModifiers = "Control+Option+Shift+Command",
    },

    -- Sem atalhos padrão do OmniWM: todos os atalhos vêm do init.luau
    hotkeys = {
        {
            binding = "Hyper+Z",
            id = "redo",
        },
    },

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
        -- Janela sozinha no workspace usa o modo "fill" (tela cheia), que ignora os gaps externos sem isto
        fullscreenUsesOuterGaps = true,
        outer = { left = 5, right = 5, top = 12, bottom = 5 }, -- top: espaço entre a barra e as janelas
    },

    -- outerGapTop por monitor = espaço entre a barra do OmniWM e as janelas.
    -- Notebook: a barra desce 8pt (yOffset no shell.luau), o espaço reservado não conta isso,
    -- e a altura da barra de menus (32) é descontada do outerGapTop.
    monitorGapOverrides = {
        {
            id = "531DFB44-BD1C-4441-BF73-1DE7DCD27C30",
            monitorDisplayUUID = "37D8832A-2D66-02CA-B9F7-8F30A301B230",
            monitorName = "Built-in Retina Display",
            innerGap = 5,
            outerGapTop = 42, -- 32 menu bar (subtraido) + 12 da barra de 44 que sobra + 10 de espaco
            outerGapLeft = 5,
            outerGapRight = 5,
            outerGapBottom = 5,
        },
        {
            id = "C2B01FE3-610F-4FB3-BD7C-DB2AFC0D2560",
            monitorDisplayUUID = "FAC2AC57-84A0-4438-899C-171E34508CBD",
            monitorName = "VG27AQL3A",
            innerGap = 5,
            outerGapTop = 10,
            outerGapLeft = 5,
            outerGapRight = 5,
            outerGapBottom = 5,
        },
    },

    dwindle = {
        useGlobalGaps = true,
        smartSplit = true,
    },

    -- JankyBorders: width=8 active_color=0xffc4a7e7 (Rose Pine "iris")
    borders = {
        enabled = true,
        width = 4,
        color = { red = 0.7686, green = 0.6549, blue = 0.9059, alpha = 1.0 },
        darkColor = { red = 0.7686, green = 0.6549, blue = 0.9059, alpha = 1.0 },
        -- inactive_color (0xff26233a) não tem equivalente; o mais próximo é escurecer as janelas sem foco.
        inactiveWindowDimming = { enabled = false, direction = "dark", strength = 0.2 },
    },

    focus = {
        -- AeroSpace: on-focused-monitor-changed = move-mouse monitor-lazy-center (aproximação)
        moveMouseToFocusedWindow = true,
        crossesMonitorAtEdge = true,
        followsWindowToMonitor = true,
        followsMouse = true,
    },
}
