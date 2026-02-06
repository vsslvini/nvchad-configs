return{

  -- Adicionando ferramentas ao Mason que já existe no NvChad
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        -- Web Dev (React/TS)
        "ts_ls", -- O novo nome do servidor TypeScript/JS
        "eslint-lsp", -- Linting
        "tailwindcss", -- CSS

        -- Python
        "pyright", -- LSP de Python
        "black", -- Formatador de Python

        -- Opcionais úteis
        "html",
        "cssls",
      },
    },
  },
}
