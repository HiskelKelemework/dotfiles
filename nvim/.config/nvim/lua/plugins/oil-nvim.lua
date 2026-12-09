return {
  'stevearc/oil.nvim',
  opts = {
    view_options = {
      show_hidden = true,
      is_hidden_file = function(_, _)
        return false
      end,
    },
    win_options = {
      signcolumn = "yes:2",
    },
  },
  -- Optional dependencies
  dependencies = { { "echasnovski/mini.icons", opts = {} } },
  -- dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
  -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
  lazy = false,
  keys = {
    { '-', '<cmd>Oil<CR>', desc = 'Open parent directory' },
  },
}
