
local augroup = vim.api.nvim_create_augroup("LspFormatOnSave", {})

vim.api.nvim_create_autocmd("LspAttach", {
  group = augroup,
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)

    -- hanya aktif kalau server support formatting
    if client and client.server_capabilities.documentFormattingProvider then
      vim.api.nvim_clear_autocmds({
        group = augroup,
        buffer = ev.buf,
      })

      vim.api.nvim_create_autocmd("BufWritePre", {
        group = augroup,
        buffer = ev.buf,
        callback = function()
          vim.lsp.buf.format({
            bufnr = ev.buf,
            timeout_ms = 2000,
          })
        end,
      })
    end
  end,
})
