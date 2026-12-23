vim.pack.add({
  {
    src = 'https://github.com/nvim-neo-tree/neo-tree.nvim',
    version = vim.version.range('3')
  },
  -- dependencies
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/MunifTanjim/nui.nvim",
})

require("neo-tree").setup({
    close_if_last_window = true,
});

vim.keymap.set("n", "<leader>x", "<cmd>Neotree filesystem left reveal<CR>")
