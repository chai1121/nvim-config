local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- 复制高亮提示
autocmd("TextYankPost", {
  group = augroup("highlight_yank", { clear = true }),
  callback = function()
    vim.hl.on_yank({ timeout = 150 })
  end,
})

-- 嵌入式常见文件后缀识别（如汇编、链接脚本、Kconfig 等）
vim.filetype.add({
  extension = {
    ld = "ld",
    lds = "ld",
    S = "asm",
    s = "asm",
  },
})

-- Makefile 必须使用真实 Tab
autocmd("FileType", {
  group = augroup("makefile_tabs", { clear = true }),
  pattern = { "make", "automake" },
  callback = function()
    vim.opt_local.expandtab = false
  end,
})
