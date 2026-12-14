-- OmniWM shell (barra nativa, substitui o SketchyBar)
-- Estilo baseado no perfil "nocturne" de:
-- https://gist.github.com/Sin-cy/be3293c5d1a386ae5e47b9d671a0ba12

return {
    profile = "default",
    profiles = {
        default = {
            theme = "rose-pine",

            leading = { "omniwm", "apple-menu", "app-menu", "workspaces" },
            center = { "scratchpads" },
            trailing = {
                "calendar",
                "control-center",
                "wifi",
                "system-stats",
                "battery-details",
                "clock",
            },

            -- Gaveta lateral (direita) com o Bluetooth
            drawer = {
                Bluetooth = {
                    edge = "right",
                    widgets = { "bluetooth" },
                },
            },

            widgets = {
                ["active-window"] = { maxWidth = 160 },
                workspaces = {
                    indicator = "minimal", -- pills | underline | dots | numbers | minimal
                    compact = false, -- mostra os ícones dos apps abertos em cada workspace
                    occupiedBackground = false,
                    showColumnGroups = false,
                },
                ["battery-details"] = { percent = "beside" }, -- porcentagem ao lado do ícone
                clock = { date = true, icon = false },
                volume = { step = 5.0 },
                stats = { variant = "graph" },
            },

            workspaceBar = {
                revealModifier = "option",
                solidBlackBackground = true, -- força a barra escura (senão segue o brilho do papel de parede)
                autoHide = false,
                edgeReveal = true,
                hideEmptyWorkspaces = false, -- sempre mostra 1..9
            },

            -- Ajustes por monitor (casados pelo UUID do display)
            monitorBarOverrides = {
                {
                    id = "379A46CA-7BE9-407B-9C13-CF7EDF0F57A4",
                    monitorDisplayUUID = "37D8832A-2D66-02CA-B9F7-8F30A301B230",
                    monitorName = "Built-in Retina Display",
                    position = "belowMenuBar",
                    height = 44,
                    fullWidth = false,
                    reserveLayoutSpace = true,
                    backgroundOpacity = 0.85,
                    inactiveIconOpacity = 0.8,
                    notchActiveZoneWidth = 160,
                    yOffset = -8, -- desce a barra (negativo = para baixo), desgrudando do notch
                    showItemBackgrounds = true,
                    showLabels = true,
                    showAccentHighlights = true,
                    solidBlackBackground = true,
                    transparentBackground = false,
                    windowLevel = "popup",
                    autoHide = false,
                    hideEmptyWorkspaces = false,
                },
                {
                    id = "6312AF64-E0EE-4212-AA82-06290F8C12EF",
                    monitorDisplayUUID = "FAC2AC57-84A0-4438-899C-171E34508CBD",
                    monitorName = "VG27AQL3A",
                    enabled = true,
                    position = "belowMenuBar",
                    height = 44,
                    fullWidth = false,
                    reserveLayoutSpace = true,
                    backgroundOpacity = 1.0,
                    notchActiveZoneWidth = 170,
                    showItemBackgrounds = true,
                    showLabels = true,
                    showAccentHighlights = true,
                    solidBlackBackground = true,
                    transparentBackground = false,
                    autoHide = false,
                    hideEmptyWorkspaces = false,
                },
            },
        },
    },
}
