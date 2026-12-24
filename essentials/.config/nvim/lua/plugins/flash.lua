return {
  "folke/flash.nvim",
  opts = {
    modes = {
      char = {
        -- disables flash for f, F, t, T
        enabled = true,
        keys = { "f", "F", "t", "T", [";"] = ",", [","] = ";" },
        char_actions = function()
          return {
            [";"] = "next",
            [","] = "prev",
          }
        end,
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
