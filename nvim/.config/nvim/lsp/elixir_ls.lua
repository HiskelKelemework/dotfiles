return {
  cmd = { 'elixir-ls' },

  filetypes = { 'elixir', 'eelixir', 'heex', 'surface' },

  root_markers = { 'mix.exs', 'mix.lock', '.git' },

  settings = {
    elixirLS = {
      -- Enable fetching deps and compile on didSave (similar to rust-analyzer's checkOnSave)
      fetchDeps = true,

      -- Suggestions on save (runs Mix tasks for suggestions)
      suggestSpecs = true,

      -- Enable Dialyzer (static analysis) - can be slow on large projects
      dialyzerEnabled = true,

      -- Format on save via mix format (requires .formatter.exs in project)
      dialyzerFormatOnSave = true, -- optional, formats Dialyzer warnings nicely

      -- Additional useful defaults
      enableTestLenses = true, -- shows code lenses for running tests
      mixEnv = 'dev', -- or 'test' if preferred
      projectDir = '', -- subdirectory if mix.exs is not at root (rare)
    },
  },
}
