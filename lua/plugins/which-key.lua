return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "helix",
      spec = {
        { "<leader>f", group = "Find / File" },
        { "<leader>b", group = "Buffer" },
        { "<leader>h", group = "Git Hunk" },
        { "<leader>c", group = "Code" },
        { "<leader>r", group = "Rename" },
      },
    },
    keys = {
      {
        "<leader>?",
        function()
          require("which-key").show({ global = false })
        end,
        desc = "Buffer Local Keymaps (which-key)",
      },
    },
  },
}
