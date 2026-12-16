return {
    {
        "nvim-mini/mini.surround",
        version = false,
        opts = {
            mappings = {
                add = "gsa", -- Add surrounding in Normal and Visual modes
                delete = "gsd", -- Delete surrounding
                find = "gsf", -- Find surrounding (to the right)
                find_left = "gsF", -- Find surrounding (to the left)
                highlight = "gsh", -- Highlight surrounding
                replace = "gsr", -- Replace surrounding
                update_n_lines = "gsn", -- Update `n_lines`
            },
        },
    },
    {
        "nvim-mini/mini.ai",
        version = false,
        init = function()
            -- There's no zsh treesitter parser installed, so let zsh buffers
            -- (like .zshrc) use the bash parser. Needs `:TSInstall bash`.
            vim.treesitter.language.register("bash", "zsh")
        end,
        opts = function()
            local ai = require("mini.ai").gen_spec.treesitter
            local fcall = require("mini.ai").gen_spec.function_call
            return {
                n_lines = 500,
                custom_textobjects = {
                    o = ai({ -- code block
                        a = { "@block.outer", "@conditional.outer", "@loop.outer" },
                        i = { "@block.inner", "@conditional.inner", "@loop.inner" },
                    }),
                    f = ai({ a = "@function.outer", i = "@function.inner" }), -- function
                    c = ai({ a = "@class.outer", i = "@class.inner" }), -- class
                    t = { "<([%p%w]-)%f[^<%w][^<>]->.-</%1>", "^<.->().*()</[^/]->$" }, -- tags
                    d = { "%f[%d]%d+" }, -- digits
                    e = { -- Word with case
                        {
                            "%u[%l%d]+%f[^%l%d]",
                            "%f[%S][%l%d]+%f[^%l%d]",
                            "%f[%P][%l%d]+%f[^%l%d]",
                            "^[%l%d]+%f[^%l%d]",
                        },
                        "^().*()$",
                    },
                    g = function() -- whole buffer
                        local from = { line = 1, col = 1 }
                        local to = {
                            line = vim.fn.line("$"),
                            col = math.max(vim.fn.getline("$"):len(), 1),
                        }
                        return { from = from, to = to }
                    end,
                    u = fcall(), -- u for "Usage"
                    U = fcall({ name_pattern = "[%w_]" }), -- without dot in function name
                },
            }
        end,
    },
    {
        "nvim-mini/mini.pairs",
        opts = {},
    },
    {
        "nvim-mini/mini.comment",
        opts = {},
    },
}
