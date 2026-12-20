return {
  "folke/flash.nvim",
  opts = {
    modes = {
      char = {
        -- disables flash for f, F, t, T
        enabled = true,
        keys = { "f", "F", "t", "T", [";"] = ",", [","] = ";" },
        highlight = {
          backdrop = false,
        },
      },
      search = {
        enabled =true,
      }
    },
  },
}
