-- Neo-tree Configuration
-- File explorer sidebar with git integration
-- Shows dotfiles and gitignored files by default
-- Keybinding: Ctrl-n to toggle file tree

return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
        "MunifTanjim/nui.nvim",
        -- "3rd/image.nvim", -- Optional image support in preview window: See `# Preview Mode` for more information
    },
    config = function()
        require("neo-tree").setup({
            filesystem = {
                filtered_items = {
                    visible = true,
                    hide_dotfiles = false,
                    hide_gitignored = false,
                },
            },
        })

        -- Custom highlight colors for better visibility on transparent background
        vim.api.nvim_set_hl(0, "NeoTreeDimText", { fg = "#7b8496" })  -- Dim text (grey from cyberdream)
        vim.api.nvim_set_hl(0, "NeoTreeDotfile", { fg = "#5ea1ff" })  -- Dotfiles in blue
        vim.api.nvim_set_hl(0, "NeoTreeGitIgnored", { fg = "#bd5eff" })  -- Git ignored in purple

        vim.keymap.set("n", "<C-n>", ":Neotree filesystem reveal left<CR>")
    end,
}
