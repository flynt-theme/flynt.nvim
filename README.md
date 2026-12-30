# Flynt for Neovim

Warm tones. Zero visual noise. - [Flynt](https://flynt-theme.github.io/flynt) for [Neovim](https://neovim.io).

![Flynt dark and light](assets/screenshot.png)

## Install

### lazy.nvim

```lua
{
  "flynt-theme/flynt.nvim",
  priority = 1000,
  config = function()
    require("flynt").setup()
    vim.cmd.colorscheme("flynt")
  end,
}
```

### vim.pack

```lua
vim.pack.add({ "https://github.com/flynt-theme/flynt.nvim" })
vim.cmd.colorscheme("flynt")
```

## Usage

Select a variant directly or follow `vim.o.background`:

```vim
colorscheme flynt       " follows vim.o.background (dark or light)
colorscheme flynt-dark
colorscheme flynt-light
```

### Configuration

`setup()` is optional. Defaults are shown below:

```lua
require("flynt").setup({
  variant = "auto", -- "auto" | "dark" | "light"
  transparent = false,
  italic_comments = true,
  on_highlights = function(highlights, palette)
    -- override or add highlight groups before they are applied
  end,
})
```

## Building from source

The palette module [`lua/flynt/palette.lua`](lua/flynt/palette.lua) is generated from [`palette.lua.tmpl`](palette.lua.tmpl) using [strike](https://github.com/flynt-theme/strike).

```sh
brew tap flynt-theme/tap && brew install strike
strike build palette.lua.tmpl --combined --out lua/flynt
```

## License

MIT - [Flynt Theme](https://github.com/flynt-theme)
