# My NeoVim Configuration

Leader 键：`<Space>`

## Keymaps

### 通用

| 快捷键 | 模式 | 功能 |
|--------|------|------|
| `jk` | Insert | 退出插入模式 |

### 自动补全（blink.cmp，Insert）

| 快捷键 | 模式 | 功能 |
|--------|------|------|
| `<C-space>` | i | 打开补全菜单 / 显示文档 |
| `<C-n>` / `<C-p>` | i | 下一个 / 上一个候选 |
| `<C-y>` | i | 接受当前候选 |
| `<C-e>` | i | 关闭补全菜单 |
| `<Tab>` / `<S-Tab>` | i | 在 snippet 占位符间前进 / 后退 |
| `<C-b>` / `<C-f>` | i | 文档向上 / 向下滚动 |
| `<C-k>` | i | 显示 / 隐藏函数签名 |

### Buffer（barbar.nvim）

| 快捷键 | 模式 | 功能 |
|--------|------|------|
| `<A-H>` | n | 上一个 buffer |
| `<A-L>` | n | 下一个 buffer |
| `<A-,>` | n | 向左移动 buffer |
| `<A-.>` | n | 向右移动 buffer |
| `<A-1>` ~ `<A-6>` | n | 跳转到第 1–6 个 buffer |
| `<A-c>` | n | 关闭当前 buffer |

### 文件树 / 文件管理器

| 快捷键 | 模式 | 功能 |
|--------|------|------|
| `<leader>e` | n | 切换 NvimTree |
| `<leader>Y` | n, v | 在当前文件位置打开 Yazi |
| `<leader>cw` | n | 在 Neovim 工作目录打开 Yazi |
| `<c-up>` | n | 恢复上次 Yazi 会话 |
| `<f1>` | - | Yazi 内打开帮助 |

### 查找 / Picker（snacks.nvim）

| 快捷键 | 模式 | 功能 |
|--------|------|------|
| `<leader><space>` | n | Smart Find Files |
| `<leader>ff` | n | 查找文件 |
| `<leader>fb` | n | 切换 buffer |
| `<leader>fr` | n | 最近打开的文件 |
| `<leader>sg` | n | 全局搜索（Grep） |
| `<leader>sB` | n | 在已打开的 buffer 中搜索 |
| `<leader>sw` | n, x | 搜索光标下单词 / 选区 |
| `<leader>sb` | n | 当前 buffer 内搜索行 |
| `<leader>sc` | n | 命令历史 |
| `<leader>sC` | n | 搜索所有命令 |
| `<leader>sd` | n | 诊断列表 |
| `<leader>sD` | n | 当前 buffer 的诊断 |
| `<leader>sM` | n | Man Pages |
| `<leader>ss` | n | LSP Symbols |
| `<leader>sS` | n | LSP Workspace Symbols |

### Git

| 快捷键 | 模式 | 功能 |
|--------|------|------|
| `<leader>gb` | n | Git Branches |
| `<leader>gl` | n | Git Log |
| `<leader>gs` | n | Git Status |
| `<leader>gd` | n | Git Diff (Hunks) |
| `<leader>gB` | n, v | Git Browse |

### LSP

| 快捷键 | 模式 | 功能 |
|--------|------|------|
| `gd` | n | Goto Definition |
| `gD` | n | Goto Declaration |
| `gr` | n | References |
| `gI` | n | Goto Implementation |
| `gt` | n | Goto Type Definition |

### 终端 / 其它

| 快捷键 | 模式 | 功能 |
|--------|------|------|
| ``<c-`>`` | n | 切换终端 |
| `<c-_>` | n | 切换终端（同 ``<c-`>``） |
| `]]` | n, t | 下一个引用 |
| `[[` | n, t | 上一个引用 |
| `<leader>ud` | n | 切换 diagnostics |
| `<leader>uT` | n | 切换 treesitter |
| `<leader>N` | n | Open Noice |

## Commands

| 命令 | 功能 |
|------|------|
| `:ft` / `:Ft` | 格式化当前文件（clang-format / ruff / shfmt / stylua / cmake-format） |
| `:ConformInfo` | 查看 formatter 状态 |
| `:Mason` | Mason 管理界面 |
| `:Lazy` | Lazy.nvim 管理界面 |
| `:checkhealth` | 健康检查 |
