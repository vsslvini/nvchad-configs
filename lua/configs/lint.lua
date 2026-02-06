local lint = require "lint"

lint.linters_by_ft = {
  python = { "ruff" },
  -- Você pode adicionar outros aqui depois
  -- javascript = { "eslint_d" }
}

-- Mágica para rodar o linter automaticamente
local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })

vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
  group = lint_augroup,
  callback = function()
    lint.try_lint()
  end,
})
