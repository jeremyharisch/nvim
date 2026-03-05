-- Treesitter Configuration
-- Provides advanced syntax highlighting and code understanding using AST parsing
-- Better than regex-based highlighting - understands code structure
-- Also includes treesitter-context to show current function/class at top when scrolling

return {
  {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    opts = {
      ensure_installed = {
        'lua',
        'vim',
        'vimdoc',
        'typescript',
        'javascript',
        'tsx',
        'json',
        'html',
        'css',
        'python',
        'c',
        'cpp',
        'java',
        'bash',
        'markdown',
        'yaml',
        'toml',
        'sql',
        'dockerfile',
        'git_config',
        'gitignore',
      },
      highlight = { enable = true },
      indent = { enable = true },
    }
  },
  {
    'nvim-treesitter/nvim-treesitter-context',
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    opts = {
      enable = true,
      max_lines = 3,
    }
  }
}
