vim.pack.add({
    { src = "https://github.com/nvim-mini/mini.nvim", name = "mini" },
})

-- Mini Notify
require("mini.notify").setup({
    -- Only show messages
    content = {
        format = function(notif)
            return notif.msg
        end,
    },
})

-- Mini Cmdline Completion
require("mini.cmdline").setup({
    autocorrect = { enable = false }
})
