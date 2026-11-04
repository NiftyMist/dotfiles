vim.g.mapleader = " "
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.bo.softtabstop = 2
vim.opt.cursorline = true
vim.opt.clipboard = "unnamedplus"

-- relative line numbers enable
vim.wo.relativenumber = true
vim.wo.number = true

-- Navigate vim panes better
vim.keymap.set('n', '<c-k>', ':wincmd k<CR>')
vim.keymap.set('n', '<c-j>', ':wincmd j<CR>')
vim.keymap.set('n', '<c-h>', ':wincmd h<CR>')
vim.keymap.set('n', '<c-l>', ':wincmd l<CR>')

-- split buffers easier
vim.keymap.set('n', '<leader>w', ':vsplit<CR>')
vim.keymap.set('n', '<leader>ww', ':sp<CR>')

-- gitsigns
vim.keymap.set('n', '<leader>gb', ':Gitsigns toggle_current_line_blame<CR>')
vim.keymap.set('n', '<leader>gp', ':Gitsigns preview_hunk_inline<CR>')

-- fugitive
-- shortcut to open git status buffer
vim.keymap.set('n', '<leader>g', ':G | only<CR>')
vim.keymap.set('n', '<leader>y', ':bd<CR>')
-- shortcut to do GitBrowse command
vim.keymap.set('n', '<leader>b', ':GBrowse<CR>')
-- shortcut to open commit buffer
vim.keymap.set('n', '<leader>gg', ':G commit<CR>')

-- Custom filetype associations
-- Example:
--   vim.filetype.add({
--     extension = {
--       tfvars = "terraform",
--       hcl = "terraform",
--     },
--     filename = {
--       ["Jenkinsfile"] = "groovy",
--       [".env.local"] = "sh",
--     },
--     pattern = {
--       [".*%.conf%.d/.*"] = "conf",
--     },
--   })
vim.filetype.add({
  extension = {
    tfvars = "terraform",
  },
  pattern = {
    [".*/roles/.*/tasks/.*%.ya?ml"] = "yaml.ansible",
    [".*/roles/.*/handlers/.*%.ya?ml"] = "yaml.ansible",
    [".*/roles/.*/defaults/.*%.ya?ml"] = "yaml.ansible",
    [".*/roles/.*/vars/.*%.ya?ml"] = "yaml.ansible",
    [".*/roles/.*/meta/.*%.ya?ml"] = "yaml.ansible",
  },
})

-- fugitive-gitlab
vim.g.fugitive_gitlab_domains = { 'https://git.rinet.io' }

-- Update plugins with vim pack
vim.keymap.set("n", "<leader>U", ':lua vim.pack.update()<CR>')

-- tiny-cmdline
vim.o.cmdheight = 0
vim.g.tiny_cmdline = {
    width = { value = "70%" },
}

-- lazygit
vim.g.lazygit_floating_window_winblend = 0 -- transparency of floating window
vim.g.lazygit_floating_window_scaling_factor = 0.9 -- scaling factor for floating window
vim.g.lazygit_floating_window_border_chars = {'╭','─', '╮', '│', '╯','─', '╰', '│'} -- customize lazygit popup window border characters
vim.g.lazygit_floating_window_use_plenary = 0 -- use plenary.nvim to manage floating window if available
vim.g.lazygit_use_neovim_remote = 1 -- fallback to 0 if neovim-remote is not installed

vim.g.lazygit_use_custom_config_file_path = 0 -- config file path is evaluated if this value is 1
vim.g.lazygit_config_file_path = '' -- custom config file path
-- OR
vim.g.lazygit_config_file_path = {} -- table of custom config file paths

vim.g.lazygit_on_exit_callback = nil -- optional function callback when exiting lazygit (useful for example to refresh some UI elements after lazy git has made some changes)

vim.keymap.set('n', '<leader>lg', ':LazyGit<CR>')

