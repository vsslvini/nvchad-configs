return {
  {
    "kevinhwang91/nvim-ufo",
    dependencies = "kevinhwang91/promise-async",
    event = "BufRead", -- Carrega ao ler o arquivo

    config = function()
      -- Configurações Básicas
      vim.o.foldcolumn = "1"
      vim.o.foldlevel = 99
      vim.o.foldlevelstart = 99
      vim.o.foldenable = true

      -- Configuração Visual (Ícones)
      vim.o.fillchars = [[eob: ,fold: ,foldopen:,foldsep: ,foldclose:]]

      -- A SOLUÇÃO FINAL PARA OS NÚMEROS:
      -- Essa linha diz: Mostre a linha(l), o sinal(s), e SE tiver dobra nova, mostre o ícone, senão mostre vazio.
      -- (Ignora completamente o número do nível 7, 8, etc.)
      vim.o.statuscolumn =
        '%s%=%l%#FoldColumn#%{(foldlevel(v:lnum) > foldlevel(v:lnum - 1)) ? (foldclosed(v:lnum) == -1 ? " " : " ") : "  " }%*'

      -- Atalhos
      vim.keymap.set("n", "zR", require("ufo").openAllFolds)
      vim.keymap.set("n", "zM", require("ufo").closeAllFolds)

      -- Setup do Plugin
      require("ufo").setup {
        provider_selector = function(bufnr, filetype, buftype)
          return { "treesitter", "indent" }
        end,
      }
    end,
  },
}
