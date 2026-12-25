-- render-markdown, markdownlint, marksman and the browser preview (<leader>cp) come from LazyVim's
-- lang.markdown extra. <leader>um turns the rendering off and on.
-- Spell check is turned off for markdown in lua/config/autocmds.lua.

-- Mutes the line length and table spacing rules, which flagged nearly every line
local lint_config = vim.fn.stdpath("config") .. "/.markdownlint-cli2.jsonc"

return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      heading = {
        -- LazyVim turns the icons off
        icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
      },
      checkbox = { enabled = true },
      pipe_table = { preset = "round" },
    },
  },
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters = {
        ["markdownlint-cli2"] = { args = { "--config", lint_config, "-" } },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        ["markdownlint-cli2"] = { prepend_args = { "--config", lint_config } },
      },
    },
  },
}
