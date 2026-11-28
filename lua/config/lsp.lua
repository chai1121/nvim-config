-- 诊断显示配置
vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
  float = { border = "rounded" },
})

-- 为所有 LSP 注入 blink.cmp 的补全能力
local ok_blink, blink = pcall(require, "blink.cmp")
if ok_blink then
  vim.lsp.config("*", {
    capabilities = blink.get_lsp_capabilities(),
  })
end

-- 配置 clangd（针对嵌入式 C 优化）
vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--header-insertion=never", -- 禁止自动插入头文件，避免嵌入式项目误插系统头
    "--query-driver=**/*gcc*,**/*g++*,**/*clang*", -- 允许读取交叉编译工具链的头文件和宏定义
  },
  filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
  root_markers = { "compile_commands.json", ".clangd", "Makefile", "CMakeLists.txt", ".git" },
})

-- 配置 pyright（Python 类型检查与智能补全）
vim.lsp.config("pyright", {
  settings = {
    python = {
      analysis = {
        typeCheckingMode = "basic", -- 可选: off / basic / strict
        autoImportCompletions = true,
        diagnosticMode = "openFilesOnly",
      },
    },
  },
  root_markers = { "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", ".git" },
})

-- 配置 ruff（Python lint + 格式化）
vim.lsp.config("ruff", {
  root_markers = { "pyproject.toml", "ruff.toml", ".ruff.toml", ".git" },
})

vim.lsp.enable({ "clangd", "pyright", "ruff" })

-- LSP 附加到 buffer 时绑定快捷键
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    local opts = { buffer = ev.buf }

    -- 常用 LSP 跳转与操作
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "Go to definition" }))
    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, vim.tbl_extend("force", opts, { desc = "Go to declaration" }))
    vim.keymap.set("n", "gr", vim.lsp.buf.references, vim.tbl_extend("force", opts, { desc = "List references" }))
    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, vim.tbl_extend("force", opts, { desc = "Go to implementation" }))
    vim.keymap.set("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "Hover documentation" }))
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, vim.tbl_extend("force", opts, { desc = "Rename symbol" }))
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, vim.tbl_extend("force", opts, { desc = "Code action" }))
    vim.keymap.set("n", "<leader>f", function()
      vim.lsp.buf.format({ async = true })
    end, vim.tbl_extend("force", opts, { desc = "Format buffer" }))

    -- .c / .h 头文件与源文件快速切换（clangd 专属）
    -- Python：用 ruff 负责格式化/代码操作，避免与 pyright 冲突
    if client and client.name == "pyright" then
      client.server_capabilities.documentFormattingProvider = false
      client.server_capabilities.documentRangeFormattingProvider = false
    end

    if client and client.name == "clangd" then
      vim.keymap.set("n", "<leader>ch", function()
        local params = vim.lsp.util.make_text_document_params(ev.buf)
        client:request("textDocument/switchSourceHeader", params, function(err, result)
          if err then
            vim.notify("Switch source/header failed: " .. err.message, vim.log.levels.ERROR)
            return
          end
          if not result then
            vim.notify("Corresponding file not found", vim.log.levels.INFO)
            return
          end
          vim.cmd.edit(vim.uri_to_fname(result))
        end, ev.buf)
      end, vim.tbl_extend("force", opts, { desc = "Switch source/header (.c <-> .h)" }))
    end
  end,
})
