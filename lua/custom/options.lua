-- Use spaces instead of tabs, with a 2-space indent width.

vim.opt.expandtab = true   -- Insert spaces when pressing <Tab>
vim.opt.shiftwidth = 2     -- Number of spaces for each level of indentation
vim.opt.softtabstop = 2    -- Number of spaces a <Tab> counts for while editing
vim.opt.tabstop = 2        -- Number of spaces a <Tab> character displays as
vim.o.list = true
vim.o.listchars = 'tab:» ,lead:·,trail:·'
