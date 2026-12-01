-- Prettier formatting via conform.nvim
-- https://prettier.io
--
-- Loaded by `require 'custom.plugins'` in init.lua (SECTION 10), after
-- conform.nvim (SECTION 7) and Mason (SECTION 6) have been set up.
--
-- `prettierd` (a faster daemon) is used if installed, otherwise `prettier`.
-- Conform prefers the project's own node_modules/.bin/prettier, so
-- per-project versions and configs are respected.

local filetypes = {
  'javascript',
  'javascriptreact',
  'typescript',
  'typescriptreact',
  'json',
  'jsonc',
  'css',
  'scss',
  'html',
  'markdown',
  'yaml',
}

local conform = require 'conform'

-- Register Prettier as the formatter for each filetype (used by `<leader>f`)
for _, ft in ipairs(filetypes) do
  conform.formatters_by_ft[ft] = { 'prettierd', 'prettier', stop_after_first = true }
end

-- Format on save for these filetypes
vim.api.nvim_create_autocmd('BufWritePre', {
  group = vim.api.nvim_create_augroup('custom-prettier-format-on-save', { clear = true }),
  pattern = '*',
  callback = function(args)
    if vim.tbl_contains(filetypes, vim.bo[args.buf].filetype) then conform.format { bufnr = args.buf, timeout_ms = 1000 } end
  end,
})

-- Make sure Mason installs prettier
local registry = require 'mason-registry'
registry.refresh(function()
  local ok, pkg = pcall(registry.get_package, 'prettier')
  if ok and not pkg:is_installed() then pkg:install() end
end)
