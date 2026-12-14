-- OmniWM shell (barra nativa, substitui o SketchyBar)
-- Estilo baseado no perfil "nocturne" de:
-- https://gist.github.com/Sin-cy/be3293c5d1a386ae5e47b9d671a0ba12
--
-- Dois estilos inspirados na waybar. Para trocar, mude ESTILO:
--   "ilhas"  -> barra transparente, cada widget numa cápsula escura
--   "solida" -> barra sólida clássica: faixa preta de ponta a ponta, sem cápsulas
local ESTILO = "ilhas"

-- Estilo visual de cada perfil (aplicado nos dois monitores)
local STYLES = {
    ilhas = {
        transparentBackground = true,
        solidBlackBackground = false,
        showItemBackgrounds = true,
        indicator = "minimal",
    },
    solida = {
        transparentBackground = false,
        solidBlackBackground = true, -- no Mac o notch some dentro da faixa preta
        showItemBackgrounds = false,
        indicator = "underline", -- workspace ativo sublinhado, como na waybar
    },
}

local function monitor(base, style)
    base.position = "overlappingMenuBar"
    base.height = 36 -- um pouco maior que a barra de menus (32)
    base.fullWidth = true
    base.reserveLayoutSpace = true
    base.backgroundOpacity = 0
    base.showItemBackgrounds = style.showItemBackgrounds
    base.showLabels = true
    base.showAccentHighlights = true
    base.solidBlackBackground = style.solidBlackBackground
    base.transparentBackground = style.transparentBackground
    base.windowLevel = "floating" -- abaixo das notificações do macOS
    base.autoHide = false
    base.hideEmptyWorkspaces = false
    return base
end

local function profile(style)
    return {
        theme = "rose-pine-dark",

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
                indicator = style.indicator, -- pills | underline | dots | numbers | minimal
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
            autoHide = false,
            edgeReveal = true,
            hideEmptyWorkspaces = false, -- sempre mostra 1..9
        },

        -- Ajustes por monitor (casados pelo UUID do display)
        monitorBarOverrides = {
            monitor({
                id = "379A46CA-7BE9-407B-9C13-CF7EDF0F57A4",
                monitorDisplayUUID = "37D8832A-2D66-02CA-B9F7-8F30A301B230",
                monitorName = "Built-in Retina Display",
                fullWidthNotchMode = "splitAroundNotch", -- itens dos dois lados do notch
            }, style),
            monitor({
                id = "6312AF64-E0EE-4212-AA82-06290F8C12EF",
                monitorDisplayUUID = "FAC2AC57-84A0-4438-899C-171E34508CBD",
                monitorName = "VG27AQL3A",
                enabled = true,
            }, style),
        },
    }
end

return {
    profile = "default",
    profiles = {
        default = profile(STYLES[ESTILO]),
    },
}
