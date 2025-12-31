-- lsp
local go = "gopls"
local lua = "lua_ls"

local capabilities = vim.lsp.protocol.make_client_capabilities()
local ok, cmp = pcall(require, "cmp_nvim_lsp")
if ok then
  capabilities = cmp.default_capabilities(capabilities)
end

return {
  {
    "williamboman/mason.nvim",
    config = true,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = {
      "williamboman/mason.nvim",
      "neovim/nvim-lspconfig",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          go,
          lua,
        },
      })

      -- Go
      vim.lsp.config(go, {
        capabilities = capabilities,
      })
      vim.lsp.enable(go)

      -- Lua
      vim.lsp.config(lua, {
        capabilities = capabilities,
      })
      vim.lsp.enable(lua)
    end,
  }
}
