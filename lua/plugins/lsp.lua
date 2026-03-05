-- LSP Configuration
-- Language Server Protocol provides intelligent code features like:
-- - Go to definition (gd), hover documentation (K), references (gr)
-- - Auto-completion, diagnostics, and code actions
-- - Mason: Package manager for installing language servers
-- Keybindings: gd, gD, gi, gr, K, <leader>rn, <leader>ca

return {
  { 'mason-org/mason.nvim', opts = {} },

  {
    'mason-org/mason-lspconfig.nvim',
    opts = {
      ensure_installed = {
        'ts_ls',      -- TypeScript language server
        'yamlls',     -- YAML language server
      },
    }
  },

  {
    'neovim/nvim-lspconfig',
    config = function()
      -- Set up LSP keybindings when LSP attaches to a buffer
      vim.api.nvim_create_autocmd('LspAttach', {
        callback = function(args)
          local bufnr = args.buf
          local opts = { buffer = bufnr, noremap = true, silent = true }

          -- Key mappings for LSP
          vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts) -- Go to definition
          vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts) -- Go to declaration
          vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts) -- Go to implementation
          vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts) -- Show references
          vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts) -- Show hover documentation
          vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts) -- Rename symbol
          vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts) -- Code actions
        end,
      })

      -- Setup TypeScript language server using new vim.lsp.config
      vim.lsp.config('ts_ls', {
        cmd = { 'typescript-language-server', '--stdio' },
        filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
        root_markers = { 'package.json', 'tsconfig.json', 'jsconfig.json' },
      })

      -- Setup YAML language server
      vim.lsp.config('yamlls', {
        cmd = { 'yaml-language-server', '--stdio' },
        filetypes = { 'yaml', 'yaml.docker-compose', 'yml' },
        root_markers = { '.git' },
      })

      -- Enable the language servers
      vim.lsp.enable('ts_ls')
      vim.lsp.enable('yamlls')
    end
  },
}

