-- Minimal init for the tests. Run from the repo root:
--   make test
--   make test_file FILE=tests/test_jj.lua

-- This repo and its test dependencies, cloned by `make deps`. huey is for
-- 'outland.prs', which lists huey's projects. Absolute paths, since some
-- tests change the directory of the nvim they start.
local root = vim.fn.getcwd()
vim.opt.rtp:append(root)
vim.opt.rtp:append(root .. '/deps/mini.nvim')
vim.opt.rtp:append(root .. '/deps/huey')

-- Children started by MiniTest get a UI attached; only the runner sets up MiniTest
if #vim.api.nvim_list_uis() == 0 then require('mini.test').setup() end
