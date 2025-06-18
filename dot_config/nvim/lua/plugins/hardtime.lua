return {
  {
    "m4xshen/hardtime.nvim",
    lazy = false,
    enabled = false,
    dependencies = { "MunifTanjim/nui.nvim" },
    opts = {
      max_time = 1000,
      max_count = 3,
      disable_mouse = false,
      hint = true,
      notification = true,
      timeout = 3000,
      allow_different_key = true,
      enabled = true,
      restriction_mode = "hint",
    },
  },
}
