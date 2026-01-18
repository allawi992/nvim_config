return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pyright = {
          enabled = false, -- This prevents LazyVim from starting Pyright
        },
        pylsp = {
          settings = {
            pylsp = {
              plugins = {
                pycodestyle = {
                  maxLineLength = 120,
                  -- Optional: ignore specific errors like E501
                  -- ignore = { "E501" },
                },
              },
            },
          },
        },
      },
    },
  },
}
