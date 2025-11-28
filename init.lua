require("config.lazy")
require("config.options")
--require("lazy").setup("plugins")
--vim.cmd.colorscheme "catppuccin"
require("tokyonight").setup({
    transparent = true
})
vim.cmd[[colorscheme tokyonight]]


-- set background transparent
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
vim.api.nvim_set_hl(0, "TelescopeNormal", { bg = "none" })
vim.api.nvim_set_hl(0, "TelescopeBorder", { bg = "none" })
vim.api.nvim_set_hl(0, "TelescopePromptBorder", { bg = "none" })

