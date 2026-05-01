return {
  {
    "ellisonleao/gruvbox.nvim",
    priority = 1000, -- Make sure this loads first
    config = function()
      -- 1. Configure the plugin options
      require("gruvbox").setup({})

      -- 2. Initialize the colorscheme
      vim.cmd("colorscheme gruvbox")

      -- 3. Custom Contrast Fixes (Optional but recommended for your visibility issue)
      -- This makes comments and line numbers much easier to see
      vim.api.nvim_set_hl(0, "Comment", { fg = "#bdae93", italic = true })
      vim.api.nvim_set_hl(0, "LineNr", { fg = "#ebdbb2" })
      vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#fabd2f", bold = true })
    end,
  },
}
