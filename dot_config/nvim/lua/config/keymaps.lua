-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- This file is automatically loaded by lazyvim.config.initlocal
local Util = require("lazyvim.util")
local map = Util.safe_keymap_set
map("n", "gb", "<Cmd>BufferLinePick<CR>", { noremap = true, silent = true })
map("i", "jk", "<esc>")

-- windown
map("n", "qf", "<C-w>o")
map("n", "<up>", ":res -5<CR>", { noremap = true, silent = true })
map("n", "<down>", ":res +5<CR>", { noremap = true, silent = true })
map("n", "<left>", ":vertical resize+5<CR>", { noremap = true, silent = true })
map("n", "<right>", ":vertical resize-5<CR>", { noremap = true, silent = true })
map("t", "<esc>", [[<C-\><C-n>]], { noremap = true, silent = true })
-- 映射一个不冲突的按键（如 <Esc> 或 <leader>mc）来彻底清除所有多光标
local Util = require("utils")

map("n", "<leader>of", function()
  Util.open_path(Util.get_buf_dir())
end, { desc = "Open folder of current file" })

map("n", "<leader>orf", function()
  Util.open_path(LazyVim.root())
end, { desc = "Open project root folder" })

map("n", "<leader>co", function()
  Util.open_with_vscode(vim.api.nvim_buf_get_name(0))
end, { desc = "Open current file with VSCode" })

map("n", "<leader>cow", function()
  Util.open_with_vscode(LazyVim.root())
end, { desc = "Open project in VSCode" })
vim.keymap.set("n", "<leader>ntb", function()
  local out = vim.fn.system("niri msg -j windows")
  local ok, windows = pcall(vim.json.decode, out)
  if ok then
    for _, win in ipairs(windows) do
      if win.app_id and win.app_id:lower():find("zen") then
        vim.fn.system("niri msg action focus-window --id " .. win.id)
        return
      end
    end
  end

  vim.fn.jobstart({
    "niri",
    "msg",
    "action",
    "spawn",
    "--",
    "zen-browser",
  }, { detach = true })
end, { desc = "Niri: 切换/打开 Zen 浏览器" })

vim.keymap.set("n", "<leader>nts", function()
  -- 1. 如果已经打开了串口窗口，直接聚焦过去
  local out = vim.fn.system("niri msg -j windows")
  local ok, windows = pcall(vim.json.decode, out)
  if ok then
    for _, win in ipairs(windows) do
      if win.title and win.title:find("SerialMonitor") then
        vim.fn.system("niri msg action focus-window --id " .. win.id)
        return
      end
    end
  end

  -- 2. 扫描当前系统所有可用的串口设备（优先扫描 by-id，没有则扫 ttyACM/ttyUSB）
  local ports = vim.fn.glob("/dev/serial/by-id/*", false, true)
  if #ports == 0 then
    ports = vim.list_extend(vim.fn.glob("/dev/ttyACM*", false, true), vim.fn.glob("/dev/ttyUSB*", false, true))
  end

  if #ports == 0 then
    vim.notify("未检测到任何可用串口设备", vim.log.levels.WARN)
    return
  end

  -- 启动 Ghostty + tio 的辅助函数
  local function open_tio(port)
    vim.fn.jobstart({
      "niri",
      "msg",
      "action",
      "spawn",
      "--",
      "ghostty",
      "--title=SerialMonitor",
      "-e",
      "tio",
      port,
      "-b",
      "115200",
    }, { detach = true })
  end

  -- 3. 只有一个设备时直接连接；有多个设备时弹出选择菜单
  if #ports == 1 then
    open_tio(ports[1])
  else
    vim.ui.select(ports, {
      prompt = "选择要连接的串口设备:",
      format_item = function(item)
        -- 去掉长前缀，并显示它当前映射的真实 tty 名称（如 -> ttyACM0）
        local short_name = vim.fn.fnamemodify(item, ":t")
        local real_tty = vim.fn.fnamemodify(vim.fn.resolve(item), ":t")
        return string.format("%s  (%s)", short_name, real_tty)
      end,
    }, function(choice)
      if choice then
        open_tio(choice)
      end
    end)
  end
end, { desc = "Niri: 切换/打开串口终端" })
vim.keymap.set("n", "<leader>gto", function()
  local file_dir = vim.fn.expand("%:p:h")
  vim.fn.jobstart({
    "niri",
    "msg",
    "action",
    "spawn",
    "--",
    "ghostty",
    "--working-directory=" .. file_dir,
  }, { detach = true })
end, { desc = "Niri: 在当前文件目录新开 Ghostty 列" })
