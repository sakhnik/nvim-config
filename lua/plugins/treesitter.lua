vim.pack.add {
  { src = 'https://github.com/neovim-treesitter/treesitter-parser-registry', },
  { src = 'https://github.com/neovim-treesitter/nvim-treesitter', },
  { src = 'https://github.com/andymass/vim-matchup', },
  { src = 'https://github.com/RRethy/vim-illuminate', },
}

vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 4

vim.g.matchup_matchparen_offscreen = { method = "popup" }

require'illuminate'.configure({
  -- providers: provider used to get references in the buffer, ordered by priority
  providers = { 'lsp', 'treesitter', },
})

vim.api.nvim_create_autocmd('FileType', { pattern = '*',
  callback = function(ev)
    pcall(vim.treesitter.start, ev.buf)
  end
})
