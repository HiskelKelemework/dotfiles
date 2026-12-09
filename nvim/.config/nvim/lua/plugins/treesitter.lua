return {
  'nvim-treesitter/nvim-treesitter',
  -- nvim-treesitter main must load before ftplugins call vim.treesitter.start();
  -- lazy-loading leaves only Nvim's bundled parser on rtp → query/parser mismatch (e.g. lua `operator`).
  lazy = false,
  branch = 'main',
  build = ':TSUpdate',
  dependencies = {
    'windwp/nvim-ts-autotag',
  },
  config = function()
    local langs = {
      'json',
      'html',
      'javascript',
      'typescript',
      'tsx',
      'yaml',
      'css',
      'prisma',
      'markdown',
      'markdown_inline',
      'svelte',
      'graphql',
      'bash',
      'lua',
      'vim',
      'dockerfile',
      'gitignore',
      'query',
      'vimdoc',
      'c',
      'elixir',
      'gleam',
      'rust',
      'odin',
    }

    local install_dir = vim.fn.stdpath 'data' .. '/site'
    require('nvim-treesitter').setup {
      install_dir = install_dir,
    }
    -- Queries live under install_dir/queries; until they're copied here Nvim falls back to
    -- $VIMRUNTIME/queries while the parser comes from nvim-treesitter → highlight errors (lua `operator`).
    local lua_hi = vim.fs.joinpath(install_dir, 'queries', 'lua', 'highlights.scm')
    local installed = require('nvim-treesitter').install(langs)
    if vim.fn.filereadable(lua_hi) == 0 then
      installed:wait(180000)
    end

    require('nvim-ts-autotag').setup()

    vim.api.nvim_create_autocmd('FileType', {
      callback = function(ev)
        local ft = ev.match
        local lang = vim.treesitter.language.get_lang(ft)
        if not lang then
          return
        end
        if vim.treesitter.query.get(lang, 'indents') then
          vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
