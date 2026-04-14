local function fallback_inspect()
  local pos = vim.api.nvim_win_get_cursor(0)
  local row = pos[1] - 1
  local col = pos[2]

  local out = {
    pos = { row = row + 1, col = col + 1 },
    filetype = vim.bo.filetype,
  }

  local ok_inspect_pos, inspect_pos = pcall(vim.inspect_pos, 0, row, col)
  if ok_inspect_pos then
    out.inspect_pos = inspect_pos
  end

  local ok_ts, captures = pcall(vim.treesitter.get_captures_at_pos, 0, row, col)
  if ok_ts then
    out.ts_captures = captures
  end

  vim.notify(vim.inspect(out), vim.log.levels.INFO, { title = "Inspect (fallback)" })
end

if vim.fn.exists(":Inspect") == 0 then
  vim.api.nvim_create_user_command("Inspect", fallback_inspect, {
    desc = "Fallback inspect at cursor",
  })
end

if vim.fn.exists(":InspectTree") == 0 then
  vim.api.nvim_create_user_command("InspectTree", function()
    if vim.treesitter and vim.treesitter.inspect_tree then
      vim.treesitter.inspect_tree()
      return
    end
    vim.notify("InspectTree is unavailable in this Neovim runtime", vim.log.levels.WARN)
  end, {
    desc = "Fallback tree inspector",
  })
end

vim.keymap.set("n", "<leader>ui", "<cmd>Inspect<CR>", { desc = "Inspect highlight under cursor" })
