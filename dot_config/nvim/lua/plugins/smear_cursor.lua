return {
  {
    "sphamba/smear-cursor.nvim",
    cond = function()
      if vim.g.neovide then
        return false
      end
      return true
    end,
    opts = {
      distance_stop_animating = 0.5, -- 0.1      > 0
      hide_target_hack = false, -- true     boolean
      stiffness = 0.5,
      trailing_stiffness = 0.5,
      matrix_pixel_threshold = 0.5,
      cursor_color = "#c8d3f5",
    },
  },
}
