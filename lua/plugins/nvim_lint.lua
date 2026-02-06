return {
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require "configs.lint" -- Carrega o arquivo que criamos acima
    end,
  },
}
