require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

-- map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

map("n", "<leader>ca", function()
  vim.lsp.buf.code_action()
end, { desc = "LSP Code Actions" })

map("v", "<leader>ca", function()
  vim.lsp.buf.code_action()
end, { desc = "LSP Code Actions" })

-- Recuperar o comportamento nativo do ;
map("n", ";", ";", { desc = "Next search result" })

-- map({ "n", "t" }, "<leader>lg", function()
--   require("nvchad.term").toggle {
--     pos = "float",
--     id = "lazygit",
--     cmd = "lazygit",
--     -- AQUI ESTÁ A MÁGICA DO TAMANHO:
--     float_opts = {
--       row = 0.05, -- Começa 5% do topo
--       col = 0.05, -- Começa 5% da esquerda
--       width = 0.9, -- Ocupa 90% da largura da tela
--       height = 0.9, -- Ocupa 90% da altura da tela
--       border = "double", -- Borda dupla bonita
--     },
--   }
-- end, { desc = "Abrir LazyGit (Tela Cheia)" })
