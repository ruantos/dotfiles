return {
    "nvim-treesitter/nvim-treesitter", branch = 'master',
    lazy = false, build = ":TSUpdate",

    config = function()
        local config = require("nvim-treesitter.configs")
        config.setup({
            ensure_installed = {"lua", "javascript", "python", "query", "markdown", "markdown_inline",
            "java", "json", "html", "typescript", "toml"},
            highlight = { enable = true },
            indent = { enable = true }
        })
    end,
}
