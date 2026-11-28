local opt = vim.opt

-- 界面与行号
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.termguicolors = true

-- 缩进（嵌入式 C 常用 4 空格；项目根目录有 .editorconfig 时会自动覆盖）
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

-- 搜索
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- 分屏方向
opt.splitright = true
opt.splitbelow = true

-- 剪贴板与持久化
opt.clipboard = "unnamedplus"
opt.undofile = true
opt.swapfile = false
opt.updatetime = 250
opt.timeoutlen = 400

-- 原生补全菜单行为
opt.completeopt = { "menu", "menuone", "noselect" }
