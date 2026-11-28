-- 设置 Leader 键（必须在加载 lazy.nvim 和任何按键映射之前设置）
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- 加载核心配置与插件管理器
require("config.options")
require("config.lazy")
require("config.keymaps")
require("config.autocmds")
require("config.lsp")
