-- lua/plugins/rose-pine.lua
return {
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
}
