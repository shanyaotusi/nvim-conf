return {
    ----- color theme -----
    {
        "rose-pine/neovim",
        name = "rose-pine",
        lazy = false,
        priority = 1000,
        config = function()
            require("rose-pine").setup({
                cursorline = true,
                variant = "auto",
                dark_variant = "main",
            })
            -- load color scheme
            vim.cmd("colorscheme rose-pine")
        end,
    },
    ----- status line -----
    {
        "nvim-lualine/lualine.nvim",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        opts = {},
        config = function()
            -- load lualine
            require("lualine").setup({
                options = {
                    always_divide_middle = true,
                    always_show_tabline = true,
                    globalstatus = false,
                    component_separators = "",
                    section_separators = { left = "", right = "" },
                },
                sections = {
                    lualine_a = { { "mode", separator = { left = "", right = "" } } },
                    lualine_b = { { "branch", icon = "" }, "diff" },
                    lualine_c = { "diagnostics" },
                    lualine_x = { { "searchsount", max_count = 99, timeout = 500 }, "selectioncount" },
                    lualine_y = {
                        { "encoding" },
                        { "fileformat", symbols = { unix = "LF", dos = "CRLF", mac = "CR" } },
                    },
                    lualine_z = {
                        { "progress", separator = { left = "", right = "" } },
                    },
                },
                inactive_sections = {
                    lualine_a = { { "filetype", separator = { left = "", right = "" } } },
                    lualine_b = { "filename" },
                    lualine_c = {},
                    lualine_x = {},
                    lualine_y = {},
                    lualine_z = { { "location", separator = { left = "", right = "" } } },
                },
            })
        end,
    },
    ----- barbar ------
    {
        "romgrk/barbar.nvim",
        dependencies = {
            "lewis6991/gitsigns.nvim", -- OPTIONAL: for git status
            "nvim-tree/nvim-web-devicons", -- OPTIONAL: for file icons
        },
        init = function()
            vim.g.barbar_auto_setup = false
        end,
        event = { "VeryLazy" },
        keys = {
            { "<A-H>", "<CMD>BufferPrevious<CR>", mode = { "n" }, desc = "Move Buffer Previous" },
            { "<A-L>", "<CMD>BufferNext<CR>", mode = { "n" }, desc = "Move Buffer Next" },
            { "<A-,>", "<CMD>BufferMovePrevious<CR>", mode = { "n" }, desc = "cursor Move Previous" },
            { "<A-.>", "<CMD>BufferMoveNext<CR>", mode = { "n" }, desc = "cursor Move next" },

            { "<A-1>", "<CMD>BufferGoto 1<CR>", mode = { "n" }, desc = "Goto 1st Buffer" },
            { "<A-2>", "<CMD>BufferGoto 2<CR>", mode = { "n" }, desc = "Goto 2nd Buffer" },
            { "<A-3>", "<CMD>BufferGoto 3<CR>", mode = { "n" }, desc = "Goto 3rd Buffer" },
            { "<A-4>", "<CMD>BufferGoto 4<CR>", mode = { "n" }, desc = "Goto 4rd Buffer" },
            { "<A-5>", "<CMD>BufferGoto 5<CR>", mode = { "n" }, desc = "Goto 5rd Buffer" },
            { "<A-6>", "<CMD>BufferGoto 6<CR>", mode = { "n" }, desc = "Goto 6rd Buffer" },

            { "<A-c>", "<CMD>BufferClose<CR>", mode = { "n" }, desc = "Close Buffer" },
        },
        opts = {
            -- lazy.nvim will automatically call setup for you. put your options here,
            -- anything missing will use the default
            animation = false,
            insert_at_start = false,
            auto_hide = 0,
            sidebar_filetypes = {
                NvimTree = true, -- use the default value
            },
        },
    },
    ----- noice.nvim -----
    {
        "folke/noice.nvim",
        event = "VeryLazy",
        dependencies = {
            "MunifTanjim/nui.nvim",
            "rcarriga/nvim-notify",
        },
        keys = {
            { "<leader>N", "<CMD>Noice<CR>", desc = "Open Noice" },
        },
        opts = {
            presets = {
                botton_search = false,
                command_palette = true,
                lsp_doc_border = true,
            },
            routes = {
                -- Hide written message
                { filter = { event = "msg_show", kind = "" }, opts = { skip = true } },
            },
        },
    },
    ----- file tree -----
    {
        "nvim-tree/nvim-tree.lua",
        version = "*",
        denpendencies = {
            "nvim-tree/nvim-web-devicons",
        },
        keys = {
            { "<leader>e", "<CMD>NvimTreeToggle<CR>", mode = { "n" }, desc = "Toggle NvimTree" },
        },
        opts = {},
    },
    ----- rainbow delimiters ------
    {
        "HiPhish/rainbow-delimiters.nvim",
        lazy = false,
        main = "rainbow-delimiters.setup",
        opts = {},
        config = function()
            require("rainbow-delimiters.setup").setup({
                strategy = {
                    [""] = "rainbow-delimiters.strategy.global",
                    -- ...
                },
                query = {
                    [""] = "rainbow-delimiters",
                    -- ...
                    -- ...
                    -- ...
                },
                priority = {
                    [""] = 110,
                },
                highlight = {
                    "RainbowDelimiterOrange",
                    "RainbowDelimiterBlue",
                    -- "RainbowDelimiterGreen",
                    "RainbowDelimiterRed",
                    "RainbowDelimiterYellow",
                    "RainbowDelimiterViolet",
                    -- "RainbowDelimiterCyan",
                    -- ...
                },
            })
        end,
    },
    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        config = true,
    },
}
