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
    end
  }
}
