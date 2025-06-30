return {
    "github/copilot.vim",
    lazy = false,
    config = function()
        -- Set NODE_TLS_REJECT_UNAUTHORIZED environment variable
        vim.env.NODE_TLS_REJECT_UNAUTHORIZED = '0'

        -- Additional TLS options that might help
        vim.g.copilot_node_command_options =
        '--no-warnings --no-deprecation --no-force-node-api --tls-min-v1.0 --insecure'

        -- Make sure Copilot is enabled
        vim.g.copilot_enabled = true

        -- Enable for all filetypes
        vim.g.copilot_filetypes = {
            ["*"] = true,
        }

        -- Map Shift+Enter to accept Copilot suggestion
        vim.keymap.set('i', '<S-CR>', 'copilot#Accept("<CR>")', {
            expr = true,
            replace_keycodes = false
        })

        -- Optional: disable copilot's Tab mapping to avoid conflicts with nvim-cmp
        vim.g.copilot_no_tab_map = true
    end,
}

