return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("nvim-treesitter").setup({
        install_dir = vim.fn.stdpath("data") .. "/site",
      })

      -- 为常见嵌入式语言开启 Treesitter 语法高亮
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "c", "cpp", "lua", "vim", "make", "cmake", "ld", "python" },
        callback = function(ev)
          pcall(vim.treesitter.start, ev.buf)
        end,
      })
    end,
  },
}
