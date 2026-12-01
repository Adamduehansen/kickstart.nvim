-- ESLint language server (vscode-eslint-language-server, Mason package `eslint-lsp`)
--
-- This file is merged on top of the defaults shipped by nvim-lspconfig
-- (cmd, filetypes, root detection via eslint config files, the
-- `:LspEslintFixAll` command). It lives in `after/lsp/` so these settings
-- take precedence. See `:help lsp-config-merge`.
--
-- The server only attaches in projects that have an ESLint config and
-- `eslint` installed in node_modules.
--
-- The server is installed by Mason and enabled from `init.lua` (SECTION 6).

---@type vim.lsp.Config
return {
  settings = {
    -- Show rule violations as warnings/errors according to the project config
    validate = 'on',
    run = 'onType',
    -- Offer "disable rule" and "show docs" code actions (via `gra`)
    codeAction = {
      disableRuleComment = { enable = true, location = 'separateLine' },
      showDocumentation = { enable = true },
    },
    -- Look up the ESLint config relative to the nearest package.json (monorepos)
    workingDirectory = { mode = 'auto' },
  },
}
