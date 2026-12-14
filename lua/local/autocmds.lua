local M = {}

local augid = vim.api.nvim_create_augroup('misc', {clear = true})

-- Restore cursor to file position in previous editing session
vim.api.nvim_create_autocmd("BufReadPost", {
  callback = function(args)
    if vim.api.nvim_get_mode().mode ~= "n" then
      return
    end
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    local line_count = vim.api.nvim_buf_line_count(args.buf)
    if mark[1] > 0 and mark[1] <= line_count then
      vim.api.nvim_win_set_cursor(0, mark)
      -- defer centering slightly so it's applied after render
      vim.schedule(function()
        if vim.api.nvim_get_mode().mode == "n" then
          vim.cmd("normal! zz")
        end
      end)
    end
  end,
})

-- Don't preserve a buffer when reading from stdin
-- This is useful for "git diff | vim -"
vim.api.nvim_create_autocmd('StdinReadPost', {
  group = augid,
  pattern = '*',
  callback = function() vim.bo.buftype = 'nofile' end
})

-- For all text files set 'textwidth' to 78 characters.
vim.api.nvim_create_autocmd('FileType', {
  group = augid,
  pattern = 'text',
  callback = function()
    vim.bo.textwidth = 78
    vim.wo.lbr = true
  end
})

vim.api.nvim_create_autocmd('FileType', {
  group = augid,
  pattern = 'gitcommit',
  callback = function()
    vim.wo.spell = true
  end
})

-- Highlight yanked text briefly
vim.api.nvim_create_autocmd('TextYankPost', {
  group = augid,
  pattern = '*',
  callback = function()
    vim.highlight.on_yank {higroup="IncSearch", timeout=150, on_visual=true}
  end
})

-- Modify statusline to display the terminal title
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    vim.o.statusline = vim.o.statusline:gsub(
      "%%f",
      "%%f%%{&buftype ==# 'terminal' ? ' '.get(b:, 'term_title', '') : ''}"
    )
  end,
})

return M
