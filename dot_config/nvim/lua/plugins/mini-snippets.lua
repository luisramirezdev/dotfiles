return {
  {
    "echasnovski/mini.nvim",
    version = false,
    config = function()
      require("mini.snippets").setup({
        snippets = {
          require("mini.snippets").gen_loader.from_file(vim.fn.expand("~/.config/nvim/snippets/global.json")),
          require("mini.snippets").gen_loader.from_lang(),
        },
      })
    end,
    -- No configures los otros módulos de mini.nvim
  },
}
