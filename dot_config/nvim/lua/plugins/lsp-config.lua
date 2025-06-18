return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        prismals = {
          autostart = true,
        },
        jsonls = {},
        tsserver = {},
        lua_ls = {},
      },
      inlay_hints = {
        enabled = false,
      },
      on_attach = function(client, bufnr)
        -- Attach navic si el servidor lo soporta
        if client.server_capabilities.documentSymbolProvider then
          require("nvim-navic").attach(client, bufnr)
        end
      end,
    },
  },
}
