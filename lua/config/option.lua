local opt = vim.opt

-- line number
opt.number = true
-- tab
opt.expandtab = false
opt.tabstop = 4
opt.shiftwidth = 4
opt.autoindent = true
opt.smartindent = true
-- wrap words
opt.wrap = true
-- hightlight line
opt.cursorline = true
-- activate mouse
opt.mouse:append("a")
-- use system clipboard
opt.clipboard = "unnamedplus"
-- search ignore case
opt.ignorecase = true
opt.smartcase = true
-- spelling (markdown/text): ignore CJK text, keep English spell checking
opt.spelllang = { "en", "cjk" }
-- appearance
opt.termguicolors = true
opt.signcolumn = "yes"

-- .editorconfig
vim.g.editorconfig = true
