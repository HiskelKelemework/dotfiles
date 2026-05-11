return {
  'nvim-treesitter/nvim-treesitter-textobjects',
  branch = 'main',
  dependencies = { 'nvim-treesitter/nvim-treesitter' },
  config = function()
    local sel = require 'nvim-treesitter-textobjects.select'
    local move = require 'nvim-treesitter-textobjects.move'
    local swap = require 'nvim-treesitter-textobjects.swap'
    local ts_repeat_move = require 'nvim-treesitter-textobjects.repeatable_move'

    require('nvim-treesitter-textobjects').setup {
      select = {
        lookahead = true,
      },
      move = {
        set_jumps = true,
      },
    }

    local smodes = { 'x', 'o' }
    local mmodes = { 'n', 'x', 'o' }

    ---@param keys string
    ---@param query string
    ---@param group? string
    local function mapsel(keys, query, group)
      vim.keymap.set(smodes, keys, function()
        sel.select_textobject(query, group or 'textobjects')
      end)
    end

    mapsel('a=', '@assignment.outer')
    mapsel('i=', '@assignment.inner')
    mapsel('l=', '@assignment.lhs')
    mapsel('r=', '@assignment.rhs')

    mapsel('a:', '@property.outer')
    mapsel('i:', '@property.inner')
    mapsel('l:', '@property.lhs')
    mapsel('r:', '@property.rhs')

    mapsel('aa', '@parameter.outer')
    mapsel('ia', '@parameter.inner')

    mapsel('ai', '@conditional.outer')
    mapsel('ii', '@conditional.inner')

    mapsel('al', '@loop.outer')
    mapsel('il', '@loop.inner')

    mapsel('af', '@call.outer')
    mapsel('if', '@call.inner')

    mapsel('am', '@function.outer')
    mapsel('im', '@function.inner')

    mapsel('ac', '@class.outer')
    mapsel('ic', '@class.inner')

    vim.keymap.set('n', '<leader>na', function()
      swap.swap_next '@parameter.inner'
    end)
    vim.keymap.set('n', '<leader>n:', function()
      swap.swap_next '@property.outer'
    end)
    vim.keymap.set('n', '<leader>nm', function()
      swap.swap_next '@function.outer'
    end)
    vim.keymap.set('n', '<leader>pa', function()
      swap.swap_previous '@parameter.inner'
    end)
    vim.keymap.set('n', '<leader>p:', function()
      swap.swap_previous '@property.outer'
    end)
    vim.keymap.set('n', '<leader>pm', function()
      swap.swap_previous '@function.outer'
    end)

    vim.keymap.set(mmodes, ']a', function()
      move.goto_next_start('@parameter.inner', 'textobjects')
    end)
    vim.keymap.set(mmodes, ']f', function()
      move.goto_next_start('@call.outer', 'textobjects')
    end)
    vim.keymap.set(mmodes, ']m', function()
      move.goto_next_start('@function.outer', 'textobjects')
    end)
    vim.keymap.set(mmodes, ']i', function()
      move.goto_next_start('@conditional.outer', 'textobjects')
    end)
    vim.keymap.set(mmodes, ']l', function()
      move.goto_next_start('@loop.outer', 'textobjects')
    end)
    vim.keymap.set(mmodes, ']s', function()
      move.goto_next_start('@local.scope', 'locals')
    end)
    vim.keymap.set(mmodes, ']z', function()
      move.goto_next_start('@fold', 'folds')
    end)

    vim.keymap.set(mmodes, ']F', function()
      move.goto_next_end('@call.outer', 'textobjects')
    end)
    vim.keymap.set(mmodes, ']M', function()
      move.goto_next_end('@function.outer', 'textobjects')
    end)
    vim.keymap.set(mmodes, ']I', function()
      move.goto_next_end('@conditional.outer', 'textobjects')
    end)
    vim.keymap.set(mmodes, ']L', function()
      move.goto_next_end('@loop.outer', 'textobjects')
    end)

    vim.keymap.set(mmodes, '[a', function()
      move.goto_previous_start('@parameter.inner', 'textobjects')
    end)
    vim.keymap.set(mmodes, '[f', function()
      move.goto_previous_start('@call.outer', 'textobjects')
    end)
    vim.keymap.set(mmodes, '[m', function()
      move.goto_previous_start('@function.outer', 'textobjects')
    end)
    vim.keymap.set(mmodes, '[i', function()
      move.goto_previous_start('@conditional.outer', 'textobjects')
    end)
    vim.keymap.set(mmodes, '[l', function()
      move.goto_previous_start('@loop.outer', 'textobjects')
    end)

    vim.keymap.set(mmodes, '[F', function()
      move.goto_previous_end('@call.outer', 'textobjects')
    end)
    vim.keymap.set(mmodes, '[M', function()
      move.goto_previous_end('@function.outer', 'textobjects')
    end)
    vim.keymap.set(mmodes, '[I', function()
      move.goto_previous_end('@conditional.outer', 'textobjects')
    end)
    vim.keymap.set(mmodes, '[L', function()
      move.goto_previous_end('@loop.outer', 'textobjects')
    end)

    vim.keymap.set(mmodes, ';', ts_repeat_move.repeat_last_move)
    vim.keymap.set(mmodes, ',', ts_repeat_move.repeat_last_move_opposite)

    vim.keymap.set(mmodes, 'f', ts_repeat_move.builtin_f_expr, { expr = true })
    vim.keymap.set(mmodes, 'F', ts_repeat_move.builtin_F_expr, { expr = true })
    vim.keymap.set(mmodes, 't', ts_repeat_move.builtin_t_expr, { expr = true })
    vim.keymap.set(mmodes, 'T', ts_repeat_move.builtin_T_expr, { expr = true })
  end,
}
