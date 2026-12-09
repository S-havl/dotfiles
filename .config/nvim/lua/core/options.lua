local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.mouse = "a"
opt.ignorecase = true
opt.smartcase = true 
opt.hlsearch = false
opt.wrap = false
opt.breakindent = true
opt.tabstop = 8
opt.shiftwidth = 8
opt.expandtab = false
opt.termguicolors = true
opt.clipboard = "unnamedplus"

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "c", "h" },
    callback = function()
        vim.opt_local.expandtab = true
        vim.opt_local.shiftwidth = 4
        vim.opt_local.tabstop = 4
        vim.opt_local.softtabstop = 4
        vim.opt_local.autoindent = true
        vim.opt_local.smartindent = true
    end,
})
