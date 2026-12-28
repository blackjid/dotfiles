-- Small shared Neovim setup, no framework. Needs Neovim 0.12 or newer.
-- Plugins use the built-in manager; versions are pinned in nvim-pack-lock.json.
-- Update them with :packupdate, then :write to confirm, and commit the lockfile.
-- Settings for one Mac only: ~/.config/nvim/lua/local.lua (not tracked).

vim.g.mapleader = " "

-- Options ---------------------------------------------------------------------
local o = vim.o
o.number = true
o.cursorline = true
o.signcolumn = "yes"
o.colorcolumn = "+1"
o.textwidth = 80
o.expandtab = true
o.tabstop = 2
o.shiftwidth = 2
o.shiftround = true
o.ignorecase = true
o.smartcase = true
o.splitbelow = true
o.splitright = true
o.scrolloff = 5
o.swapfile = false
o.undofile = true
o.autowrite = true
o.clipboard = "unnamedplus"
o.winborder = "rounded"
-- Built-in completion: language server first, then words from open buffers
o.autocomplete = true
o.complete = "o,.,w,b"
o.completeopt = "menuone,noselect,popup"

-- Plugins ---------------------------------------------------------------------
local function gh(repo) return "https://github.com/" .. repo end
vim.pack.add({
  gh("sainnhe/gruvbox-material"), -- same theme as Ghostty
  gh("ibhagwan/fzf-lua"),
  gh("stevearc/oil.nvim"),
  gh("lewis6991/gitsigns.nvim"),
  gh("folke/which-key.nvim"),
  gh("neovim/nvim-lspconfig"),
}, { confirm = false })

o.background = "dark"
vim.cmd.colorscheme("gruvbox-material")
require("fzf-lua").setup({})
require("oil").setup({ view_options = { show_hidden = true } })
require("which-key").setup({ icons = { mappings = false } })
require("gitsigns").setup({
  on_attach = function(buf)
    local gs = require("gitsigns")
    local function map(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = buf, desc = desc })
    end
    map("]h", function() gs.nav_hunk("next") end, "Next git change")
    map("[h", function() gs.nav_hunk("prev") end, "Previous git change")
    map("<leader>gp", gs.preview_hunk, "Preview git change")
    map("<leader>gb", gs.blame_line, "Git blame line")
  end,
})

-- Keys ------------------------------------------------------------------------
-- Press space and wait to see the list. Built in: grn rename, gra code action,
-- grr references, K docs, gcc comment.
local map = vim.keymap.set
map("i", "jk", "<Esc>")
map("n", ";", ":")
map("n", "<Esc>", "<cmd>nohlsearch<cr>")
map("n", "<leader><leader>", "<C-^>", { desc = "Previous file" })
for _, k in ipairs({ "h", "j", "k", "l" }) do
  map("n", "<C-" .. k .. ">", "<C-w>" .. k)
end
map("n", "-", "<cmd>Oil<cr>", { desc = "Browse folder" })
map("n", "<leader>ff", "<cmd>FzfLua files<cr>", { desc = "Find file" })
map("n", "<leader>fw", "<cmd>FzfLua live_grep<cr>", { desc = "Search text" })
map("n", "<leader>fb", "<cmd>FzfLua buffers<cr>", { desc = "Open files" })
map("n", "<leader>fo", "<cmd>FzfLua oldfiles<cr>", { desc = "Recent files" })
map("n", "<leader>fm", function() vim.lsp.buf.format() end, { desc = "Format file" })
map("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
map("i", "<Tab>", function()
  return vim.fn.pumvisible() == 1 and "<C-n>" or "<Tab>"
end, { expr = true })
map("i", "<S-Tab>", function()
  return vim.fn.pumvisible() == 1 and "<C-p>" or "<S-Tab>"
end, { expr = true })

-- Language servers: used only when installed ----------------------------------
local function installed(command)
  local path = vim.fn.exepath(command)
  -- A mise shim can exist without an active version behind it
  if path:find("/mise/shims/", 1, true) then
    return vim.system({ "mise", "which", command }):wait().code == 0
  end
  return path ~= ""
end
for server, command in pairs({
  gopls = "gopls",
  lua_ls = "lua-language-server",
  pyright = "pyright-langserver",
  ruby_lsp = "ruby-lsp",
  rust_analyzer = "rust-analyzer",
  ts_ls = "typescript-language-server",
}) do
  if installed(command) then vim.lsp.enable(server) end
end
vim.diagnostic.config({ virtual_text = true })

-- File types ------------------------------------------------------------------
local group = vim.api.nvim_create_augroup("dotfiles", {})
local function on(event, pattern, callback)
  vim.api.nvim_create_autocmd(event, { group = group, pattern = pattern, callback = callback })
end
on("FileType", "*", function(ev)
  -- Wrap prose while typing; in code, wrap only comments
  if ev.match == "markdown" or ev.match == "gitcommit" then
    vim.opt_local.spell = true
    vim.opt_local.formatoptions:append("t")
    if ev.match == "gitcommit" then vim.opt_local.textwidth = 72 end
  else
    vim.opt_local.formatoptions:remove("t")
  end
end)
on("TextYankPost", "*", function() vim.hl.on_yank() end)
on("BufReadPost", "*", function(ev) -- reopen files where you left off
  if vim.bo[ev.buf].filetype == "gitcommit" then return end
  local line = vim.api.nvim_buf_get_mark(ev.buf, '"')[1]
  if line > 0 and line <= vim.api.nvim_buf_line_count(ev.buf) then
    vim.cmd('normal! g`"')
  end
end)

pcall(require, "local")
