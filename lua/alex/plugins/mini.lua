return {
    "echasnovski/mini.nvim",
    version = "*",
    lazy = false,
    priority = 900,
    config = function()
        require("mini.icons").setup()
        MiniIcons.mock_nvim_web_devicons()
    end,
}
