-- SPDX-License-Identifier: GPL-2.0-only
-- Copyright (C) 2026 OmniNull — https://github.com/OmniNull/OmniWM

local button = require("../lib/menu-button")

function render(ctx: Context)
    -- Original só aparecia quando a barra cobre a barra de menus (hidesMenuBar).
    -- Aqui aparece sempre, mesmo com a barra abaixo da barra de menus.
    return button.render(ctx, { symbol = "applelogo", action = "menu apple", help = "Apple Menu" })
end
