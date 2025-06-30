return {
    "pwntester/octo.nvim",
    opts = {users = "assignable", picker = "telescope"},
    dependencies = {
        'ibhagwan/fzf-lua',
    },
    config = function(_, opts)
        require("octo").setup(opts)
        vim.api.nvim_create_autocmd("FileType", {
            pattern = { "octo" },
            callback = function()
                vim.keymap.set("i", "@", "@<C-x><C-o>", { silent = true, buffer = true })
            end
        })
    end,
}
