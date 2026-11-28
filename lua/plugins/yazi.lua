return {
  {
    "mikavilpas/yazi.nvim",
    version = "*", -- 使用最新稳定版
    event = "VeryLazy",
    dependencies = {
      "folke/snacks.nvim", -- 已安装，用于 UI 增强
    },
    keys = {
      -- <leader>e 已被 snacks explorer 占用，yazi 使用以下快捷键
      {
        "<leader>-",
        "<cmd>Yazi<cr>",
        desc = "Open yazi at current file",
      },
      {
        "<leader>E",
        "<cmd>Yazi cwd<cr>",
        desc = "Open yazi in working directory",
      },
    },
    opts = {
      -- 在 yazi 中打开文件的方式
      open_for_directories = false,
      keymaps = {
        show_help = "~",
      },
    },
  },
}
