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

        config = function()
            vim.lsp.config.lua_ls = {}
            vim.lsp.config.pyright = {}
            vim.lsp.config.jdtls = {}
            vim.lsp.config.tsserver = {}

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
