return {
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo", "Ft" },
		init = function()
			-- 用户命令必须以大写开头，所以用 :ft 缩写到 :Ft
			vim.cmd([[cnoreabbrev <expr> ft (getcmdtype() ==# ':' && getcmdline() ==# 'ft') ? 'Ft' : 'ft']])
		end,
		opts = {
			formatters_by_ft = {
				c = { "clang-format" },
				cpp = { "clang-format" },
				cmake = { "cmake_format" },
				python = { "ruff_format" },
				sh = { "shfmt" },
				bash = { "shfmt" },
				lua = { "stylua" },
			},
			-- disable auto formatting
			format_on_save = false,
		},
		config = function(_, opts)
			require("conform").setup(opts)
			vim.api.nvim_create_user_command("Ft", function()
				require("conform").format({ async = true })
			end, { desc = "Format current buffer" })
		end,
	},
}
