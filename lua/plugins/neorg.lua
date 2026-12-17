return {
    "nvim-neorg/neorg",
    lazy = false,
    version = "*",
    config = function()
        local machine = require("configs.machine")
        require("neorg").setup({
            load = {
                ["core.defaults"] = {},
                ["core.concealer"] = {},
                ["core.dirman"] = {
                    config = {
                        workspaces = {
                            notes = machine.neorg_notes_dir,
                        },
                        default_workspace = "notes",
                    },
                },
            },
        })

        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("NeorgBufferOpts", { clear = true }),
            pattern = "norg",
            callback = function()
                vim.opt_local.foldlevel = 99
                vim.opt_local.conceallevel = 2
            end,
        })
    end,
}
