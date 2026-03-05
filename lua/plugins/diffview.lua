-- Diffview Configuration
-- Git diff and file history viewer
-- Keybindings:
-- <leader>dv - Open diff of current changes (vs index)
-- <leader>gh - Open file history for current file
-- <leader>gH - Open full branch history
-- <leader>gc - Close diffview

return {
    "sindrets/diffview.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
        require("diffview").setup()

        vim.keymap.set("n", "<leader>dv", "<cmd>DiffviewOpen<cr>")
        vim.keymap.set("n", "<leader>gh", "<cmd>DiffviewFileHistory %<cr>")
        vim.keymap.set("n", "<leader>gH", "<cmd>DiffviewFileHistory<cr>")
        vim.keymap.set("n", "<leader>gc", "<cmd>DiffviewClose<cr>")
    end,
}
