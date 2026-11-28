return {
  {
    "saghen/blink.cmp",
    version = "1.*",
    event = "InsertEnter",
    dependencies = {
      "rafamadriz/friendly-snippets",
    },
    opts = {
      -- 快捷键预设：Enter 确认补全，Tab/S-Tab 或 C-n/C-p 切换候选项
      keymap = { preset = "enter" },

      appearance = {
        nerd_font_variant = "mono",
      },

      completion = {
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 200,
        },
      },

      -- 函数签名参数提示（写 C 函数调用时非常有用）
      signature = { enabled = true },

      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
    },
    opts_extend = { "sources.default" },
  },
}
