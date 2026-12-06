return {
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "neovim/nvim-lspconfig",
    },
    opts = {
      	ensure_installed = {
        	"bashls",
        	"neocmake",
        	"lua_ls",
        	"ts_ls",
		},
      automatic_enable = true, -- 自动启用已安装的服务器（默认即为 true）
    },
    init = function()
      vim.lsp.config("clangd", {
        cmd = {
          "clangd",
          "--query-driver=/usr/bin/gcc*,/usr/bin/g++*", -- 用 gcc/g++ 查询系统头文件
          "--header-insertion=never", -- 关闭自动插入头文件
        },
      })
      vim.lsp.enable("clangd") -- 使用系统自带的 clangd
    end,
  },
}
