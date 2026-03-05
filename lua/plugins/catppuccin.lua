-- Catppuccin Theme Configuration
-- Soothing pastel theme with multiple flavors (mocha, macchiato, frappe, latte)
-- Features: integration with many plugins
-- Current flavor: mocha (darkest, most contrast)

return {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    config = function()
        require("catppuccin").setup({
            flavour = "mocha", -- latte, frappe, macchiato, mocha
            transparent_background = false,
            show_end_of_buffer = false,
            term_colors = true,
            dim_inactive = {
                enabled = false,
                shade = "dark",
                percentage = 0.15,
            },
            styles = {
                comments = { "italic" },
                conditionals = { "italic" },
            },
            integrations = {
                cmp = true,
                gitsigns = true,
                nvimtree = true,
                treesitter = true,
                notify = false,
                mini = {
                    enabled = true,
                    indentscope_color = "",
                },
                telescope = {
                    enabled = true,
                },
                mason = true,
                neotree = true,
                which_key = true,
            },
        })

        -- Apply the colorscheme
        vim.cmd.colorscheme "catppuccin"
    end,
}
