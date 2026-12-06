return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      -- load treesitter
      require("nvim-treesitter").setup {
        -- Directory to install parsers and queries to 
        install_dir = vim.fn.stdpath("data") .. "/site"
      }
      require("nvim-treesitter").install {
        "c",
        "cpp",
        "make",
        "cmake",
        -- "javascript",
        -- "typescript",
        -- "python",
        "lua"
      }
      -- main 分支不会自动开启 treesitter 高亮（Lua 由 Neovim 自带的 ftplugin 开启），
      -- C/C++ 等需要手动启动，否则 rainbow-delimiters 等基于 treesitter 的插件不生效
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "c", "cpp", "cuda", "objc", "objcpp", "make", "cmake" },
        callback = function()
          pcall(vim.treesitter.start)
        end,
      })
    end
  }
}
