local bufnr = vim.api.nvim_get_current_buf()

local function map(key, action, description)
  vim.keymap.set("n", "<leader>" .. key, action, { buffer = bufnr, desc = description })
  vim.b.undo_ftplugin = (vim.b.undo_ftplugin or ":") .. (" | silent! execute 'nunmap <buffer> <leader>%s'"):format(key)
end

map("tp", "<cmd>TypstPreviewToggle<CR>", "Toggle Typst preview")
map("ts", "<cmd>TypstPreviewStop<CR>", "Stop Typst preview")
map("tf", function()
  vim.lsp.buf.format {
    async = true,
    bufnr = bufnr,
    name = "tinymist",
  }
end, "Format Typst with typstyle")

map("to", function()
  if vim.fn.executable "zathura" ~= 1 then
    vim.notify("Zathura is not installed", vim.log.levels.WARN)
    return
  end

  local source = vim.api.nvim_buf_get_name(bufnr)
  local pdf = vim.fn.fnamemodify(source, ":r") .. ".pdf"
  if source == "" or vim.fn.filereadable(pdf) == 0 then
    vim.notify("Save and compile this Typst document first", vim.log.levels.WARN)
    return
  end

  vim.fn.jobstart({ "zathura", pdf }, { detach = true })
end, "Open Typst PDF in Zathura")
