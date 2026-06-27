return {
  {
    "azorng/goose.nvim",
    enabled = false,
    opts = {
      default_global_keymaps = false,
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
      {
        "MeanderingProgrammer/render-markdown.nvim",
        opts = {
          anti_conceal = { enabled = false },
        },
      },
    },
    keys = {
      { "<leader>a", "", desc = "+ai", mode = { "n", "v" } },
      {
        "<leader>aa",
        "<cmd>Goose<cr>",
        desc = "Toggle AI Chat",
        mode = { "n", "v" },
        noremap = true,
        silent = true,
      },
      {
        "<leader>af",
        "<cmd>GooseToggleFullscreen<cr>",
        desc = "AI Full Screen",
        mode = { "n", "v" },
        noremap = true,
        silent = true,
      },
      {
        "<leader>as",
        "<cmd>GooseSelectSession<cr>",
        desc = "AI Select Session",
        mode = { "n", "v" },
        noremap = true,
        silent = true,
      },
      {
        "<leader>ad",
        "<cmd>GooseDiff<cr>",
        desc = "AI Open diif of changes",
        mode = { "n", "v" },
        noremap = true,
        silent = true,
      },
      {
        "<leader>art",
        "<cmd>GooseRevertThis<cr>",
        desc = "AI Revert current changes",
        mode = { "n", "v" },
        noremap = true,
        silent = true,
      },
    },
  },
}
