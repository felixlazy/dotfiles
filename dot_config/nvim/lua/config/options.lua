-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt
opt.timeoutlen = 1000
opt.cursorline = true
opt.list = false
opt.modelines = 0
vim.o.exrc = true
vim.o.secure = true
vim.opt.fileencodings = "ucs-bom,utf-8,gb2312,gbk,gb18030,cp936,latin1"
vim.opt.title = true
vim.opt.titlestring = "nvim: %{fnamemodify(getcwd(), ':t')} (%t)"
if vim.fn.has("win32") == 1 then
  local powershell_options = {
    shell = vim.fn.executable("pwsh") == 1 and "pwsh" or "powershell",
    shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command [Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.Encoding]::UTF8;",
    shellredir = "-RedirectStandardOutput %s -NoNewWindow -Wait",
    shellpipe = "2>&1 | Out-File -Encoding UTF8 %s; exit $LastExitCode",
    shellquote = "",
    shellxquote = "",
  }
  for option, value in pairs(powershell_options) do
    vim.opt[option] = value
  end
  vim.cmd("language en_US.utf8")
end

require("utils.neovide")
require("utils.multicursor")
