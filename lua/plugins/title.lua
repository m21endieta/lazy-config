return {
  {
    "goolord/alpha-nvim",
    opts = function(_, dashboard)
      dashboard.section.header.val = {
        [[                                                         ]],
        [[     ███╗   ███╗███████╗███╗   ██╗██████╗ ██╗            ]],
        [[     ████╗ ████║██╔════╝████╗  ██║██╔══██╗██║            ]],
        [[     ██╔████╔██║█████╗  ██╔██╗ ██║██║  ██║██║            ]],
        [[     ██║╚██╔╝██║██╔══╝  ██║╚██╗██║██║  ██║██║            ]],
        [[     ██║ ╚═╝ ██║███████╗██║ ╚████║██████╔╝██║            ]],
        [[     ╚═╝     ╚═╝╚══════╝╚═╝  ╚═══╝╚═════╝ ╚═╝            ]],
        [[                                                         ]],
        [[              🐒  Welcome to the jungle  🐒             ]],
        [[                                                         ]],
      }

      dashboard.section.buttons.val = {
        dashboard.button("f", "  Find file", ":Telescope find_files<CR>"),
        dashboard.button("r", "  Recent files", ":Telescope oldfiles<CR>"),
        dashboard.button("g", "  Live grep", ":Telescope live_grep<CR>"),
        dashboard.button("n", "  New file", ":ene | startinsert<CR>"),
        dashboard.button("c", "  Config", ":cd ~/.config/nvim | Telescope find_files<CR>"),
        dashboard.button("q", "  Quit", ":qa<CR>"),
      }

      local stats = require("lazy").stats()

      dashboard.section.footer.val = {
        "",
        "⚡ " .. stats.loaded .. " plugins in " .. math.floor(stats.startuptime) .. "ms",
      }

      return dashboard
    end,
  },
}
