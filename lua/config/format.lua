local augroup = vim.api.nvim_create_augroup("LspFormatOnSave", {})

vim.api.nvim_create_autocmd("LspAttach", {
  group = augroup,
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)

    -- check if client support formatting
    if client and client.server_capabilities.documentFormattingProvider then
      vim.api.nvim_clear_autocmds({
        group = augroup,
        buffer = ev.buf,
      })

      vim.api.nvim_create_autocmd("BufWritePre", {
        group = augroup,
        buffer = ev.buf,
        callback = function()
          -- Go: organize imports
          if vim.bo[ev.buf].filetype == "go" then
            vim.lsp.buf.code_action({
              context = { only = { "source.organizeImports" } },
              apply = true,
            })
          end

          -- format
          vim.lsp.buf.format({
            bufnr = ev.buf,
            timeout_ms = 2000,
          })
        end,
      })
    end
  end,
})
