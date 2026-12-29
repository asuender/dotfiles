-- Personal plugin setup on top of LazyVim, with a quiet, TJ-DeVries-style UI.
return {
    { "LazyVim/LazyVim", opts = { colorscheme = "catppuccin-mocha" } },

    -- plain tab line, plain command line
    { "akinsho/bufferline.nvim", enabled = false },
    { "folke/noice.nvim", enabled = false },

    {
        "neovim/nvim-lspconfig",
        opts = {
            inlay_hints = { enabled = false },
            diagnostics = {
                virtual_text = false,
                -- plain letters in the left column instead of icons
                signs = {
                    text = {
                        [vim.diagnostic.severity.ERROR] = "E",
                        [vim.diagnostic.severity.WARN] = "W",
                        [vim.diagnostic.severity.INFO] = "I",
                        [vim.diagnostic.severity.HINT] = "H",
                    },
                },
            },
            servers = {
                vtsls = {
                    keys = {
                        {
                            "K",
                            function()
                                require("ts_expand_hover").hover()
                            end,
                            desc = "TypeScript expandable hover",
                        },
                    },
                },
                -- let mason use mise's ty install instead of installing its own
                ty = { mason = false },
                nil_ls = { enabled = false },
            },
        },
    },

    {
        "nemanjamalesija/ts-expand-hover.nvim",
        ft = { "typescript", "typescriptreact" },
        opts = {
            keymaps = { hover = false },
        },
    },

    {
        "folke/trouble.nvim",
        opts = {
            auto_close = true,
            restore = true,
        },
    },

    {
        "folke/snacks.nvim",
        ---@type snacks.Config
        opts = {
            dashboard = { enabled = false },
            indent = { enabled = false },
            scroll = { enabled = false },
            picker = {
                sources = {
                    files = { hidden = true },
                    grep = { hidden = true },
                    explorer = {
                        hidden = true,
                        jump = { close = true },
                        layout = {
                            preset = "sidebar",
                            preview = false,
                            layout = {
                                position = "float",
                                col = 0,
                                row = 0,
                                width = 40,
                                min_width = 40,
                                height = 0, -- 0 = full height
                                border = true,
                            },
                        },
                    },
                },
            },
        },
        keys = {
            {
                "<leader>ff",
                function()
                    Snacks.picker.files()
                end,
                desc = "Find files",
            },
            {
                "<leader>fg",
                function()
                    Snacks.picker.grep()
                end,
                desc = "Grep files",
            },
            {
                "<leader>fz",
                function()
                    Snacks.picker.grep()
                end,
                desc = "Fuzzy grep",
            },
            {
                "<leader>fc",
                function()
                    Snacks.picker.grep_word()
                end,
                desc = "Search current word",
            },
        },
    },

    -- completion menu rows: name, icon + type, source
    {
        "saghen/blink.cmp",
        opts = {
            completion = {
                menu = {
                    draw = {
                        columns = {
                            { "label", "label_description", gap = 1 },
                            { "kind_icon", "kind" },
                            { "source_name" },
                        },
                    },
                },
            },
        },
    },

    -- edit directories like a buffer; "-" opens the parent directory
    {
        "stevearc/oil.nvim",
        lazy = false,
        opts = { view_options = { show_hidden = true } },
        keys = { { "-", "<cmd>Oil<cr>", desc = "Open parent directory" } },
    },

    { "numToStr/Comment.nvim", opts = {} },

    -- [mode] branch[diff]        file        [filetype][line:col]
    {
        "nvim-lualine/lualine.nvim",
        opts = {
            options = {
                icons_enabled = false,
                section_separators = "",
                component_separators = "",
            },
            sections = {
                lualine_a = { "mode" },
                lualine_b = { "branch", "diff" },
                lualine_c = { "%=", { "filename", path = 1 } },
                lualine_x = { "filetype", "location" },
                lualine_y = {},
                lualine_z = {},
            },
        },
    },
}
