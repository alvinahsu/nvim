return {
  {
    'nvim-telescope/telescope.nvim',
    version = '*',
    dependencies = {
      'nvim-lua/plenary.nvim',
      -- Make search faster
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    config = function()
      require('telescope').setup {
        extensions = {
          fzf = {}
        }
      }

      require('telescope').load_extension('fzf')
      -- Search help tags
      vim.keymap.set("n", "<space>fh", require('telescope.builtin').help_tags)
      -- Search file directory
      vim.keymap.set("n", "<space>fd", require('telescope.builtin').find_files)
      -- Search edit neovim
      vim.keymap.set("n", "<space>en", function()
        require("telescope.builtin").find_files {
          cwd = vim.fn.stdpath("config")
        }
      end)

      require "config.telescope.multigrep".setup()
    end
  }
}
