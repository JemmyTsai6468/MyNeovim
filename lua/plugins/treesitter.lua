return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = 'master',
        build = ":TSUpdate",
        event = { "VeryLazy" },
        cmd = { "TSUpdate", "TSInstall", "TSLog", "TSUninstall" },
        opts_extend = { "ensure_installed" },
        opts = {
            indent = { enable = true },
            highlight = { enable = true },
            folds = { enable = true },
            auto_install = true,
            ensure_installed = {
                "bash",
                "c",
                "diff",
                "html",
                "javascript",
                "jsdoc",
                "json",
                "jsonc",
                "lua",
                "luadoc",
                "luap",
                "markdown",
                "markdown_inline",
                "printf",
                "python",
                "query",
                "regex",
                "toml",
                "tsx",
                "typescript",
                "vim",
                "vimdoc",
                "xml",
                "yaml",
            },
        },
        config = function(_, opts)
            local TS = require("nvim-treesitter")
            TS.setup(opts)
	--[[
            -- whenever new file building
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("my_treesitter", { clear = true }),
                callback = function(ev)
                    local ft = ev.match
                    local lang = vim.treesitter.language.get_lang(ft)

                    -- Check parser availability
                    if not require("nvim-treesitter.parsers").has_parser(lang) then
                        return
                    end

                    -- 🌈 Highlight
                    pcall(vim.treesitter.start, ev.buf)

                    -- ⬇ Indent
                    vim.bo[ev.buf].indentexpr = "v:lua.vim.treesitter.indent.indentexpr()"

                    -- 📁 Folding
                    vim.bo[ev.buf].foldmethod = "expr"
                    vim.bo[ev.buf].foldexpr = "v:lua.vim.treesitter.foldexpr()"
                end,
            })
--]]
        end
    }
}
