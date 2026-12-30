-- Public entry point for the Flynt Neovim colorscheme.
-- Manages user configuration and applies resolved palette highlights and ANSI terminal colors.

local M = {}

local defaults = {
  variant = "auto",
  transparent = false,
  italic_comments = true,
  on_highlights = nil,
}

local config = vim.deepcopy(defaults)

local function resolve_variant(variant)
  local chosen = variant or config.variant
  if chosen == "dark" or chosen == "light" then
    return chosen
  end
  return vim.o.background == "light" and "light" or "dark"
end

function M.setup(opts)
  config = vim.tbl_deep_extend("force", vim.deepcopy(defaults), opts or {})
end

function M.load(variant)
  local resolved = resolve_variant(variant)
  local palette = require("flynt.palette")[resolved]
  local highlights = require("flynt.highlights")

  if vim.g.colors_name then
    vim.cmd("hi clear")
  end
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.o.background = resolved
  vim.g.colors_name = "flynt-" .. resolved

  local groups = highlights.build(palette, config)
  if type(config.on_highlights) == "function" then
    config.on_highlights(groups, palette)
  end

  for name, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, name, spec)
  end

  for index, hex in pairs(highlights.terminal(palette)) do
    vim.g["terminal_color_" .. index] = hex
  end
end

return M
