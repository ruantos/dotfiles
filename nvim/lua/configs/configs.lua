-- indentantion
vim.cmd("set expandtab")
vim.cmd("set tabstop=4")
vim.cmd("set softtabstop=4")
vim.cmd("set shiftwidth=4")

-- line numbers
vim.cmd("set number")
vim.cmd("set relativenumber")

-- Well, colors 
vim.cmd("set termguicolors")

-- syncronyze clibpboards
vim.opt.clipboard = "unnamedplus"
vim.g.netrw_winsize = 30

vim.g.netrw_banner = 0
vim.g.netrw_keepdir = 0
-- vim.g.netrw_liststyle = 3
vim.opt.undofile = true

-- case insensitive search
vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.scrolloff = 8


vim.api.nvim_clear_autocmds({ event = "CursorHold" })
vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    vim.diagnostic.open_float(nil, { focus = false })
  end,
})

