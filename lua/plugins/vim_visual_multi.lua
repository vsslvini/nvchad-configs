return {

  {
    "mg979/vim-visual-multi",
    lazy = false, -- Carregar assim que o Neovim inicia
    init = function()
      vim.g.VM_maps = {
        ["Find Under"] = "<M-d>",
      }
    end,
  },
}
