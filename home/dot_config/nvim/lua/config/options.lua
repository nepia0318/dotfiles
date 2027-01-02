local opt = vim.opt

-- Display
opt.number = true
opt.termguicolors = true
opt.cursorline = true
opt.ambiwidth = "single"
opt.signcolumn = "yes"

-- Clipboard
opt.clipboard:append({ "unnamedplus" })

-- Indentation
opt.autoindent = true
opt.smartindent = true
opt.expandtab = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4

-- Encoding
opt.encoding = "utf-8"
opt.fileencodings = { "utf-8", "ucs-bom", "cp932", "euc-jp" }

-- Search
opt.ignorecase = true
opt.smartcase = true

-- Cross-platform browser opener for previm
if vim.fn.has("wsl") == 1 and vim.fn.executable("wslview") == 1 then
  vim.g.previm_open_cmd = "wslview"
elseif vim.fn.has("mac") == 1 then
  vim.g.previm_open_cmd = "open"
elseif vim.fn.executable("xdg-open") == 1 then
  vim.g.previm_open_cmd = "xdg-open"
end
