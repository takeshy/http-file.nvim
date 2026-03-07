# http-file.nvim

Edit remote files over HTTP/HTTPS in Neovim.

## Features

- Open URLs directly with `:e https://example.com/file.txt`
- GET request on buffer read
- PUT request on buffer write (`:w`)

## Requirements

- Neovim 0.8+
- `curl` command

## Installation

### lazy.nvim

```lua
{
  "takeshy/http-file.nvim",
  config = true,
}
```

### With options

```lua
{
  "takeshy/http-file.nvim",
  opts = {
    disable_netrw = true, -- default: true
  },
}
```

## Usage

```vim
:e https://example.com/data.txt   " GET and open in buffer
:w                                " PUT buffer contents back
```

### URLs containing `%`

Neovim's `:edit` command treats `%` as a special character (current filename).
URLs with percent-encoded characters (e.g. `%20`, `%E6%8E%A8`) will fail with `:e`.

Use `:HttpEdit` instead:

```vim
:HttpEdit https://example.com/hello%20world.md
```

You can also call it from Lua:

```lua
require("http-file").open("https://example.com/hello%20world.md")
```

## License

MIT
