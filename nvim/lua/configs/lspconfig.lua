-- load defaults i.e lua_lsp
require("nvchad.configs.lspconfig").defaults()

vim.lsp.enable {
  "html",
  "cssls",
  "gopls",
  "clangd",
  "ts_ls",
  "basedpyright",
  "eslint",
  "luau_lsp",
  "texlab",
  "julials",
  "asm_lsp",
  "docker_compose_language_service",
  "dockerls",
}

vim.lsp.config("asm_lsp", { filetypes = { "asm", "s", "vmasm" } })
vim.lsp.config("dockerls", {
  filetypes = { "Dockerfile", "dockerfile" },
  root_markers = { "Dockerfile" },
})

if vim.fn.executable "julia-lsp" == 1 then
  vim.lsp.config("julials", {
    cmd = function(dispatchers, config)
      return vim.lsp.rpc.start({ "julia-lsp", config.root_dir or vim.uv.cwd() }, dispatchers)
    end,
  })
end

local solidity = vim.fn.executable "nomicfoundation-solidity-language-server" == 1 and "solidity_ls_nomicfoundation"
  or "solidity"
vim.lsp.enable(solidity)

vim.lsp.config("tinymist", {
  root_dir = function(bufnr, on_dir)
    local path = vim.api.nvim_buf_get_name(bufnr)
    if path ~= "" then
      on_dir(require("configs.typst").root(path))
    end
  end,
  -- NvChad's default on_init disables semantic tokens.
  on_init = function() end,

  settings = {
    exportPdf = "onSave",
    outputPath = "$dir/$name",

    formatterMode = "typstyle",
    formatterIndentSize = 2,
    formatterPrintWidth = 80,
    formatterProseWrap = "none",

    semanticTokens = "enable",
  },
})

vim.lsp.enable "tinymist"
