return {
    {
        'williamboman/mason.nvim',
        config = function()
            require('mason').setup()
        end,
    },
    {
        'williamboman/mason-lspconfig.nvim',
        config = function()
            require('mason-lspconfig').setup({
                ensure_installed = {'lua_ls', 'pyright', 'jdtls', 'ts_ls'}
            })
        end,
    },



    {
        'neovim/nvim-lspconfig',
        dependencies = { 'saghen/blink.cmp' },

        config = function()
            local capabilities = require('blink.cmp').get_lsp_capabilities()
            vim.lsp.config.lua_ls = { capabilities = capabilities }
            vim.lsp.config.pyright = { capabilities = capabilities }
            vim.lsp.config.jdtls = { capabilities = capabilities }
            vim.lsp.config.tsserver = { capabilities = capabilities }

            -- Enable servers
            vim.lsp.enable('lua_ls')
            vim.lsp.enable('pyright')
            vim.lsp.enable('jdtls')
            vim.lsp.enable('tsserver')

            vim.keymap.set('n', 'K', vim.lsp.buf.hover, { desc = 'Functions info' })
            vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, { desc = 'Show fix suggestions' })

        end,


    },

}
