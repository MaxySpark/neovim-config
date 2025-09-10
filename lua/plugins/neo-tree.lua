return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-tree/nvim-web-devicons", -- optional, but recommended
  },
  lazy = false, -- neo-tree will lazily load itself
  config = function()
    vim.keymap.set("n", "<leader>bb", function()
      local manager = require("neo-tree.sources.manager")
      local state = manager.get_state("filesystem")

      if state and state.winid and vim.api.nvim_win_is_valid(state.winid) then
        -- Neo-tree is open → close it
        vim.cmd("Neotree close")
      else
        -- Neo-tree is closed → reveal current file
        vim.cmd("Neotree reveal left")
      end
    end, { noremap = true, silent = true })
  end,
}

