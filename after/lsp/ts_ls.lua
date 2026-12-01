-- TypeScript / JavaScript language server (typescript-language-server)
--
-- This file is merged on top of the defaults shipped by nvim-lspconfig
-- (cmd, filetypes, root_markers). It lives in `after/lsp/` so these
-- settings take precedence. See `:help lsp-config-merge`.
--
-- The server is installed by Mason and enabled from `init.lua` (SECTION 6).

---@type vim.lsp.Config
return {
  on_init = function(client)
    -- Leave formatting to conform.nvim (e.g. prettier) and ESLint
    client.server_capabilities.documentFormattingProvider = false
    client.server_capabilities.documentRangeFormattingProvider = false
  end,
  settings = {
    typescript = {
      inlayHints = {
        includeInlayParameterNameHints = 'literals',
        includeInlayFunctionParameterTypeHints = true,
        includeInlayVariableTypeHints = false,
        includeInlayPropertyDeclarationTypeHints = true,
        includeInlayFunctionLikeReturnTypeHints = true,
        includeInlayEnumMemberValueHints = true,
      },
    },
    javascript = {
      inlayHints = {
        includeInlayParameterNameHints = 'literals',
        includeInlayFunctionParameterTypeHints = true,
        includeInlayVariableTypeHints = false,
        includeInlayPropertyDeclarationTypeHints = true,
        includeInlayFunctionLikeReturnTypeHints = true,
        includeInlayEnumMemberValueHints = true,
      },
    },
  },
}
