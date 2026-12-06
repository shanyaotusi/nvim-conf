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
                dark_variant = "moon"
            })
            -- load color scheme
	        vim.cmd("colorscheme rose-pine")
	    end
    },
    ----- status line -----
    {
        "nvim-lualine/lualine.nvim",
        dependencies = {
            "nvim-tree/nvim-web-devicons"
        },
        opts = { }
    },
    ----- barbar ------
    {
	    "romgrk/barbar.nvim",
        dependencies = {
        	"lewis6991/gitsigns.nvim", -- OPTIONAL: for git status
        	"nvim-tree/nvim-web-devicons", -- OPTIONAL: for file icons
        },
        init = function() vim.g.barbar_auto_setup = false end,
        opts = {
        -- lazy.nvim will automatically call setup for you. put your options here, 
	    -- anything missing will use the default:
            animation = true,
        -- insert_at_start = true,
        -- …etc.
        },
        version = '^1.0.0' -- optional: only update when a new 1.x version is released
    },	
    ----- noice.nvim -----
    {
        
        "folke/noice.nvim",
        event = "VeryLazy",
        dependencies = {
            "MunifTanjim/nui.nvim",
            "rcarriga/nvim-notify",
        },
        opts = {
	        presets = {
                command_palette = true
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
            { "<leader>e", "<CMD>NvimTreeToggle<CR>", mode = {"n"}, desc = "Toggle NvimTree"},
	    },
	    opts= { }
    },
	----- rainbow delimiters ------
	{
		"HiPhish/rainbow-delimiters.nvim",
		lazy = false,
		main = "rainbow-delimiters.setup",
		opts = { }
		-- config = function()
		-- 	require("rainbow-delimiters.setup").setup {
    	-- 		strategy = {
        -- 			[''] = "rainbow-delimiters.strategy.global",
        -- 			['c'] = "rainbow-delimiters.strategy.global",
        -- 			['cpp'] = "rainbow-delimiters.strategy.global",
		-- 			-- ...
    	-- 		},
    	-- 		query = {
		-- 			[''] = "rainbow-delimiters",
		-- 			['c'] = "rainbow-delimiters",
		-- 			['cpp'] = "rainbow-delimiters",
        -- 			-- ...
        -- 			-- ...
        -- 			-- ...
    	-- 		},
		-- 		priority = {
		-- 			[''] = 110,
		-- 		},
    	-- 		highlight = {	
        -- 			-- 'RainbowDelimiterRed',
        -- 			"RainbowDelimiterYellow",
        -- 			"RainbowDelimiterBlue",
        -- 			"RainbowDelimiterOrange",
        -- 			-- 'RainbowDelimiterGreen",
        -- 			"RainbowDelimiterViolet",
        -- 			-- 'RainbowDelimiterCyan',
        -- 			-- ...
    	-- 		},
		-- 	}
		-- end
	},
	{
    	"windwp/nvim-autopairs",
    	event = "InsertEnter",
    	config = true
	}
}
