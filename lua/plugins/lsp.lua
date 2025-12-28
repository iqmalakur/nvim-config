-- lsp
local go = "gopls"
local lua = "lua_ls"
local ts = "tsserver"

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
    },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          go,
          lua,
        },
      })

      vim.lsp.config(go, {})
      vim.lsp.enable(go)

      vim.lsp.config(lua, {})
      vim.lsp.enable(lua)

      -- vim.lsp.config("tsserver", {})
      vim.lsp.config("tsserver", {
        root_dir = function(fname)
          return vim.fs.find({ "package.json", "tsconfig.json", ".git" }, { upward = true, path = fname })[1]
        end,
      })
      vim.lsp.enable("tsserver")
    end,
  }
}
