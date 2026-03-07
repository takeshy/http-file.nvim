local M = {}

M.config = {
  disable_netrw = true,
}

function M.open(url)
  vim.cmd("edit " .. vim.fn.fnameescape(url))
end

function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", M.config, opts or {})

  if M.config.disable_netrw then
    vim.g.loaded_netrw = 1
    vim.g.loaded_netrwPlugin = 1
  end

  vim.api.nvim_create_autocmd("BufReadCmd", {
    pattern = { "http://*", "https://*" },
    callback = function(ev)
      local url = ev.match
      local result = vim.fn.systemlist({ "curl", "-sL", url })
      if vim.v.shell_error ~= 0 then
        vim.notify("GET failed: " .. url, vim.log.levels.ERROR)
        return
      end
      vim.bo[ev.buf].swapfile = false
      vim.bo[ev.buf].undofile = false
      vim.api.nvim_buf_set_lines(ev.buf, 0, -1, false, result)
      vim.bo[ev.buf].modified = false
      vim.b[ev.buf].http_url = url
    end,
  })

  vim.api.nvim_create_autocmd("BufWriteCmd", {
    pattern = { "http://*", "https://*" },
    callback = function(ev)
      local url = vim.b[ev.buf].http_url or ev.match
      local lines = vim.api.nvim_buf_get_lines(ev.buf, 0, -1, false)
      local body = table.concat(lines, "\n")

      local tmpfile = vim.fn.tempname()
      local f = io.open(tmpfile, "w")
      if f then
        f:write(body)
        f:close()
      end

      local result = vim.fn.system({
        "curl", "-sL", "-X", "PUT",
        "-H", "Content-Type: text/plain",
        "--data-binary", "@" .. tmpfile,
        url,
      })

      os.remove(tmpfile)

      if vim.v.shell_error ~= 0 then
        vim.notify("PUT failed: " .. result, vim.log.levels.ERROR)
      else
        vim.bo[ev.buf].modified = false
        vim.notify("PUT OK: " .. url, vim.log.levels.INFO)
      end
    end,
  })

  vim.api.nvim_create_user_command("HttpEdit", function(opts)
    M.open(opts.args)
  end, { nargs = 1 })
end

return M
