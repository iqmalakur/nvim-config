local keymap = vim.keymap

-- basic
keymap.set("n", "<leader>w", "<cmd>w<CR>")
keymap.set("n", "<leader>q", "<cmd>q<CR>")
keymap.set("n", "<leader>Q", "<cmd>q!<CR>")
keymap.set("n", "<leader>ZZ", "<cmd>wq<CR>")
keymap.set("n", "<leader>r", "<cmd>set relativenumber<CR>")
keymap.set("n", "<leader>R", "<cmd>set norelativenumber<CR>")

-- terminal
keymap.set("n", "<leader>t", "<cmd>terminal<CR>")

-- nvim-tree
keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<CR>")
keymap.set("n", "<leader>E", "<cmd>NvimTreeFocus<CR>")

-- buffer
keymap.set("n", "<leader>bn", "<cmd>bn<CR>")
keymap.set("n", "<leader>bp", "<cmd>bp<CR>")
keymap.set("n", "<leader>bl", "<cmd>ls<CR>")
keymap.set("n", "<leader>bd", "<cmd>bd<CR>")

-- nvim-telescope
local telescope = "telescope.builtin"
keymap.set("n", "<leader>ff", function()
  require(telescope).find_files()
end)
keymap.set("n", "<leader>fg", function()
  require(telescope).live_grep()
end)
keymap.set("n", "<leader>fb", function()
  require(telescope).buffers()
end)
keymap.set("n", "<leader>fh", function()
  require(telescope).help_tags()
end)

-- lsp (language server protocol)
keymap.set("n", "<leader>K", vim.lsp.buf.hover)
keymap.set("n", "K", vim.diagnostic.open_float)
keymap.set("n", "gd", function()
  require(telescope).lsp_definitions()
end, { noremap = true, silent = true })
keymap.set("n", "gr", function()
  require(telescope).lsp_references()
end, { noremap = true, silent = true })
keymap.set("n", "gi", function()
  require(telescope).lsp_implementations()
end, { noremap = true, silent = true })
keymap.set("n", "gt", function()
  require(telescope).lsp_type_definitions()
end, { noremap = true, silent = true })

-- refactor
keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename symbol" })
keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })
