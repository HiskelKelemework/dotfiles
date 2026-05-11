-- Plugin configuration for nvim-surround
return {
  'kylechui/nvim-surround',
  version = '*', -- Use latest release
  config = function()
    require('nvim-surround').setup {}
  end,
}
