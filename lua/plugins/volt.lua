-- Versão otimizada

return {
  {
    "nvzone/menu",
    lazy = true,
    dependencies = { "nvzone/volt" }, -- O menu precisa do volt, então declaramos como dependência aqui
    
    -- AQUI ESTÁ A MÁGICA: Em vez de usar mappings.lua, usamos a tabela 'keys'
    -- O Lazy.nvim vai criar esses atalhos automaticamente.
    -- O plugin só vai carregar da memória quando você usar um desses atalhos.
    keys = {
      -- 1. Configuração para Teclado (Ctrl + t)
      {
        "<C-t>",
        function() 
          require("menu").open("default") 
        end,
        desc = "Abrir Menu NvChad",
      },

      -- 2. Configuração para Mouse (Botão Direito)
      -- Traduzi aquele código complexo que você mandou para o formato do Lazy
      {
        "<RightMouse>",
        function()
          -- Comandos necessários para o mouse funcionar
          vim.cmd.exec '"normal! \\<RightMouse>"'
          
          -- Lógica para detectar se clicou na árvore de arquivos ou no texto
          local options = vim.bo.ft == "NvimTree" and "nvimtree" or "default"
          
          -- Abre o menu
          require("menu").open(options, { mouse = true })
        end,
        desc = "Menu de Contexto (Mouse)",
      },
    },
  },
}

-- Versão não otimizada :
-- return {
--   -- Dependência obrigatória (Instalação)
--   { "nvzone/volt", lazy = true },
--
--   -- O Menu Principal
--   {
--     "nvzone/menu",
--     lazy = false, -- IMPORTANTE: Carrega assim que o Neovim abre (para ler seus atalhos)
--
--     -- AQUI É A CAIXA MÁGICA
--     -- Cole o código "Usage" do GitHub aqui dentro, entre o 'function()' e o 'end'
--     config = function()
--
--       -- === CÓDIGO COPIADO DO GITHUB (IPSIS LITTERIS) ===
--
--       -- Keyboard users
--       vim.keymap.set("n", "<C-t>", function()
--         require("menu").open("default")
--       end, {})
--
--       -- mouse users + nvimtree users!
--       vim.keymap.set({ "n", "v" }, "<RightMouse>", function()
--         require('menu.utils').delete_old_menus()
--         vim.cmd.exec '"normal! \\<RightMouse>"'
--
--         -- clicked buf
--         local buf = vim.api.nvim_win_get_buf(vim.fn.getmousepos().winid)
--         local options = vim.bo[buf].ft == "NvimTree" and "nvimtree" or "default"
--
--         require("menu").open(options, { mouse = true })
--       end, {})
--
--       -- === FIM DO CÓDIGO DO GITHUB ===
--
--     end,
--   },
-- }
