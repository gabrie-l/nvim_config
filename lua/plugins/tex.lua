return {
  {
    "lervag/vimtex",
    lazy = false,     -- we don't want to lazy load VimTeX
    init = function()
      local machine = require("configs.machine")
      if machine.vimtex_view_method then
        vim.g.vimtex_view_method = machine.vimtex_view_method
      end
    end

  },
}
