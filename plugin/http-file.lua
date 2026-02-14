if vim.g.loaded_http_file then
  return
end
vim.g.loaded_http_file = 1

require("http-file").setup()
