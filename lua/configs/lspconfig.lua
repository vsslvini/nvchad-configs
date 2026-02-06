-- require("nvchad.configs.lspconfig").defaults()

-- local servers = { "html", "cssls" }
-- vim.lsp.enable(servers)
--
-- read :h vim.lsp.config for changing options of lsp servers 
--
--  ############## MINHAS CONFIGURAÇÕES ############## 
-- local nvlsp = require("nvchad.configs.lspconfig")
--
-- -- Importando variaveis necessárias para configuração de ambiente dos lsps, pois eles precisam de certas informações para funcionarem
--
-- local lspconfig = require("lspconfig")
-- local on_attach = nvlsp.on_attach --carrega os atalhos (gd, K, etc) seja lá o que isso signifique.
-- local on_init = nvlsp.on_init --Otimiza o carregamento, como e pq? Faço a miníma ideia, mas né.
-- local capabilities = nvlsp.capabilities -- Habilita o autocomplete turbinado, dnv não sei como e nem o pq o meu lsp vai precisar disso, mas segue o roteiro.
--
-- local servers = {"html", "cssls", "tailwindcss", "pyright"}
--
-- -- Agora sim vou fazer um loop para de fato configurar os lsps toda vez que o nvim partir, tudo isso antes era so preparação para isso
-- for _, lsp in ipairs(servers) do 
--   lspconfig[lsp].setup {
--     on_attach = on_attach,
--     on_init = on_init,
--     capabilities = capabilities,
--   }
-- end
--
--
-- -- O loop acima configura o básico, mas aqui sobrescrevemos se precisarmos de algo especial
-- lspconfig.ts_ls.setup {
--   on_attach = on_attach,
--   on_init = on_init,
--   capabilities = capabilities,
--   init_options = {
--     preferences = {
--       disableSuggestions = true, -- Exemplo: Desliga sugestões chatas se quiser
--     }
--   }
-- }



-- lua/configs/lspconfig.lua

-- Carregamos as configs visuais do NvChad (Isso mantém a UI bonita)
local nvlsp = require("nvchad.configs.lspconfig")
local on_attach = nvlsp.on_attach
local on_init = nvlsp.on_init
local capabilities = nvlsp.capabilities

-- Lista dos servidores
local servers = { "html", "cssls", "ts_ls", "tailwindcss", "pyright" }

-- Loop para configurar o básico
for _, name in ipairs(servers) do
  -- NOVO JEITO (Neovim 0.11 Nativo)
  -- Não usamos mais lspconfig.setup. Usamos vim.lsp.config direto.
  -- O Neovim busca automaticamente os defaults na pasta do plugin.
  vim.lsp.config(name, {
    on_attach = on_attach,
    on_init = on_init,
    capabilities = capabilities,
  })

  -- Ativa o servidor para o buffer atual e futuros
  vim.lsp.enable(name)
end

-- Configuração ESPECÍFICA para TypeScript (Sobrescreve a anterior)
vim.lsp.config("ts_ls", {
  on_attach = on_attach,
  on_init = on_init,
  capabilities = capabilities,
  init_options = {
    preferences = {
      disableSuggestions = true,
    }
  }
})
vim.lsp.enable("ts_ls")
