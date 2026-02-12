-- Git related plugins for lazy.nvim

return {
  -- Git commands like :Git, :Gcommit, etc.
  {
    "tpope/vim-fugitive",
    cmd = { "Git", "Gstatus", "Gdiffsplit", "Gwrite", "Gcommit", "Gpush" },
    keys = {
      { "<leader>gs", "<cmd>Git<CR>", desc = "Git Status" },
    },
  },

  -- Git diff signs in gutter
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("gitsigns").setup()
    end,
  },
}
