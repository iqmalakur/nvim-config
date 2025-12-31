return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    signs = {
      add = { text = "+" },
      change = { text = "|" },
      delete = { text = "-" },
      topdelete = { text = "‾" },
      changedelete = { text = "~" },
    },
    current_line_blame = true,
    on_attach = function(bufnr)
      local gs = package.loaded.gitsigns

      -- navigation among hunk
      vim.keymap.set("n", "]h", gs.next_hunk, { buffer = bufnr, desc = "Next git hunk" })
      vim.keymap.set("n", "[h", gs.prev_hunk, { buffer = bufnr, desc = "Prev git hunk" })

      -- changes preview
      vim.keymap.set("n", "<leader>hp", gs.preview_hunk, { buffer = bufnr, desc = "Preview git hunk" })

      -- rollback/stage
      vim.keymap.set("n", "<leader>hs", gs.stage_hunk, { buffer = bufnr, desc = "Stage git hunk" })
      vim.keymap.set("n", "<leader>hr", gs.reset_hunk, { buffer = bufnr, desc = "Reset git hunk" })

      -- rollback/stage in file level
      vim.keymap.set("n", "<leader>hS", gs.stage_buffer, { buffer = bufnr, desc = "Stage git buffer" })
      vim.keymap.set("n", "<leader>hR", gs.reset_buffer, { buffer = bufnr, desc = "Reset git buffer" })

      -- blame
      vim.keymap.set("n", "<leader>hb", gs.toggle_current_line_blame, { buffer = bufnr, desc = "Toggle git blame" })

      -- diff
      vim.keymap.set("n", "<leader>hd", gs.diffthis, { buffer = bufnr, desc = "Git diff" })
    end
  },
}
