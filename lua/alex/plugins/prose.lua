return {
    "nvim-lualine/lualine.nvim",
    dependencies = {
        {
            "skwee357/nvim-prose",
            opts = {
                wpm = 200,
                filetypes = { "markdown", "asciidoc", "text" },
                format = {
                    words = "%d words",
                    minutes = "%d min",
                },
            },
        },
    },
    opts = {
        sections = {
            lualine_x = {
                "prose_word_count",
                "prose_reading_time",
                "encoding",
                "fileformat",
                "filetype",
            },
        },
    },
}
