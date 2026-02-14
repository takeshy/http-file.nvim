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

## License

MIT
