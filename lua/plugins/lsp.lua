return {
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      {
        "mason-org/mason.nvim",
        opts = {
          -- 非 LSP 工具（格式化器等）也统一由 Mason 安装管理
          ensure_installed = {
            "clang-format", -- c/cpp
            "cmakelang",    -- cmake: cmake-format / cmake-lint
            "ruff",         -- python
            "shfmt",        -- bash
            "stylua",       -- lua
          },
        },
      },
      "neovim/nvim-lspconfig",
    },
    opts = {
      -- c/cpp/make/cmake/python/bash/lua
      ensure_installed = {
        "clangd",  -- c / cpp
        "neocmake", -- cmake（neocmakelsp）
        "pylsp",   -- python
        "bashls",  -- bash
        "lua_ls",  -- lua
      },
      -- 自动启用这些 LSP
      automatic_enable = {
        "clangd",
        "neocmake",
        "pylsp",
        "bashls",
        "lua_ls",
      },
    },
    init = function()
      vim.lsp.config("clangd", {
        cmd = {
          "clangd",
          "--query-driver=/usr/bin/gcc*,/usr/bin/g++*", -- 用 gcc/g++ 查询系统头文件
          "--header-insertion=never", -- 关闭自动插入头文件
        },
      })
    end,
  },
}
