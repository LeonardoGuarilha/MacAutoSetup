return {
        "folke/trouble.nvim",
        config = function()
            require("trouble").setup({ })

            vim.keymap.set("n", "<leader>tt", "<cmd>Trouble diagnostics toggle<cr>")

            -- LSP References
            vim.keymap.set("n", "gX", "<cmd>Trouble lsp_references toggle<cr>")

            -- Document Symbols (Outline)
            vim.keymap.set("n", "<leader>cs", "<cmd>Trouble symbols toggle<cr>")



            vim.keymap.set("n", "[t", function()
                require("trouble").next({skip_groups = true, jump = true});
            end)

            vim.keymap.set("n", "]t", function()
                require("trouble").previous({skip_groups = true, jump = true});
            end)

        end
}
