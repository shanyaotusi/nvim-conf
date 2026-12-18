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
        "python",
        "bash",
        "lua",
      }
      -- 启动treesitter
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "c", "cpp", "make", "cmake", "python", "sh", "bash", "lua" },
        callback = function()
          pcall(vim.treesitter.start)
        end,
      })
    end
  }
}
