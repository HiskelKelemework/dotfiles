return {
  'numToStr/Comment.nvim',
  opts = {
    pre_hook = function(_)
      local ok, parser = pcall(vim.treesitter.get_parser, 0)
      if ok and not parser then
        return vim.bo.commentstring
      end
    end,
  },
}
