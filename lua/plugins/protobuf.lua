return {
  -- Language server
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        buf_ls = {
          mason = true,
          cmd = { "buf", "lsp", "serve" },
          filetypes = { "proto" },
          root_markers = { "buf.yaml", "buf.work.yaml", ".git" },
        },
      },
    },
  },

  -- Syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "proto" },
    },
  },

  -- Formatting
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        proto = { "buf" },
      },
    },
  },
}
