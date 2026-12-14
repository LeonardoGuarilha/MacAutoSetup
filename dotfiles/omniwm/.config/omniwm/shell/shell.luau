-- OmniWM shell (barra nativa, substitui o SketchyBar)
-- Layout espelha o sketchybarrc: Apple menu + workspaces + app em foco | volume, bateria, relógio

return {
    profile = "default",
    profiles = {
        default = {
            theme = "rose-pine",
            leading = { "apple-menu", "workspaces", "active-window" },
            center = {},
            trailing = { "volume", "battery", "clock" },
            priority = { "workspaces", "apple-menu", "clock", "battery", "volume", "active-window" },
            workspaceBar = {
                position = "overlappingMenuBar",
                height = 32,
                fullWidth = true,
                reserveLayoutSpace = true,
                hideEmptyWorkspaces = false, -- mostra sempre 1..9, como o SketchyBar
                showAccentHighlights = true,
                showItemBackgrounds = false,
                showLabels = true,
                systemStatsButton = false,
            },
        },
    },
}
