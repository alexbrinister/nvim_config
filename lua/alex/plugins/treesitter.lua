return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        local ts = require("nvim-treesitter")
        ts.setup({})

        local languages = {
            "c", "c_sharp", "cmake", "cpp", "css", "cuda", "diff",
            "gitignore", "gitcommit", "git_config",
            "go", "hlsl", "html", "http", "java", "javascript", "json", "llvm", "lua", "make", "markdown",
            "markdown_inline", "nginx", "objc", "odin", "php", "powershell", "python", "regex", "rust", "sql",
            "ssh_config", "typescript", "vim", "vimdoc", "xml", "yaml", "zig",
        }

        ts.install(languages)

        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("Alex_Treesitter", { clear = true }),
            callback = function(args)
                if pcall(vim.treesitter.start, args.buf) then
                    vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })
    end,
}
