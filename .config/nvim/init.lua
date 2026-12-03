local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " " -- Make sure to set `mapleader` before lazy so your mappings are correct
vim.g.bullets_set_mappings = 0
vim.g.bullets_custom_mappings = {
  {'imap', '<cr>', '<Plug>(bullets-newline)'},
  {'inoremap', '<C-cr>', '<cr>'},
  {'nmap', 'o', '<Plug>(bullets-newline)'},
  {'nmap', '>>', '<Plug>(bullets-demote)'},
  {'vmap', '>', '<Plug>(bullets-demote)'},
  {'nmap', '<<', '<Plug>(bullets-promote)'},
  {'vmap', '<', '<Plug>(bullets-promote)'},
}

local opt = vim.opt
opt.termguicolors = true
opt.autowrite = true -- Enable auto write
opt.clipboard = "unnamedplus" -- Sync with system clipboard
opt.completeopt = "menu,menuone,noselect"
opt.conceallevel = 2 -- Hide * markup for bold and italic, but not markers with substitutions
opt.confirm = true -- Confirm to save changes before exiting modified buffer
opt.cursorline = true -- Enable highlighting of the current line
opt.expandtab = true -- Use spaces instead of tabs
opt.formatoptions = "jcroqlnt" -- tcqj
opt.grepformat = "%f:%l:%c:%m"
opt.grepprg = "rg --vimgrep"
opt.ignorecase = true -- Ignore case
opt.inccommand = "nosplit" -- preview incremental substitute
opt.laststatus = 3 -- global statusline
opt.list = true -- Show some invisible characters (tabs...
opt.mouse = "a" -- Enable mouse mode
opt.number = true -- Print line number
opt.pumblend = 10 -- Popup blend
opt.pumheight = 10 -- Maximum number of entries in a popup
opt.relativenumber = false -- Relative line numbers
opt.scrolloff = 4 -- Lines of context
opt.sessionoptions = { "buffers", "curdir", "tabpages", "winsize", "help", "globals", "skiprtp", "folds" }
opt.shiftround = true -- Round indent
opt.shiftwidth = 2 -- Size of an indent
opt.shortmess:append({ W = true, I = true, c = true, C = true })
opt.showmode = false -- Dont show mode since we have a statusline
opt.sidescrolloff = 8 -- Columns of context
opt.signcolumn = "yes" -- Always show the signcolumn, otherwise it would shift the text each time
opt.smartcase = true -- Don't ignore case with capitals
opt.smartindent = true -- Insert indents automatically
opt.spelllang = { "en" }
opt.splitbelow = true -- Put new windows below current
opt.splitkeep = "screen"
opt.splitright = true -- Put new windows right of current
opt.tabstop = 2 -- Number of spaces tabs count for
opt.termguicolors = true -- True color support
opt.timeoutlen = 300
opt.undofile = true
opt.undolevels = 10000
opt.updatetime = 200 -- Save swap file and trigger CursorHold
opt.virtualedit = "block" -- Allow cursor to move where there is no text in visual block mode
opt.wildmode = "longest:full,full" -- Command-line completion mode
opt.winminwidth = 5 -- Minimum window width
opt.wrap = false -- Disable line wrap

-- opt.foldcolumn = '1' -- '0' is not bad
-- opt.foldlevel = 99 -- Using ufo provider need a large value, feel free to decrease the value
-- opt.foldlevelstart = 99
-- opt.foldenable = true

-- Nice and simple folding:
vim.o.foldenable = true
vim.o.foldlevel = 99
vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldtext = ""
vim.opt.foldcolumn = "0"
vim.opt.fillchars:append({fold = " "})

opt.fillchars = {
	foldopen = "",
	foldclose = "",
	-- fold = "⸱",
	fold = " ",
	foldsep = " ",
	diff = "╱",
	eob = " ",
}

-- local opts = {
-- 	install = {
-- 		colorscheme = { "noirbuddy" },
-- 	},
-- }
--
require("lazy").setup("plugins")
require("neodev").setup({})
require("telescope")

-- require('ufo').setup({
--     provider_selector = function(bufnr, filetype, buftype)
--         return {'treesitter', 'indent'}
--     end
-- })

require('nvim-treesitter').install { "lua", "ruby", "markdown", "markdown_inline" }

-- base

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown", "text", "gitcommit" },
  callback = function()
    vim.opt_local.spell = true
  end,
})

vim.cmd("set background=light")
vim.cmd("colorscheme duckbones")
vim.cmd("set number")
vim.cmd("set wrap")

-- plugins

vim.g.any_jump_ignored_files = { "*_spec.rb" }
require("mason").setup()
require("mason-lspconfig").setup()

-- language servers
-- require("lspconfig-bundler").setup({
-- 	only_bundler = true,
-- })
-- lspconfig.ruby_ls.setup({})
vim.lsp.enable("solargraph")
vim.lsp.enable("lua_ls")

-- lspconfig.rust_analyzer.setup({})
-- lspconfig.zls.setup({})
--
-- lspconfig.lua_ls.setup({
-- 	settings = {
-- 		Lua = {
-- 			completion = {
-- 				callSnippet = "Replace",
-- 			},
-- 		},
-- 	},
-- })

require("conform").setup({
	format_after_save = {
		lsp_format = "never",
	},
	formatters_by_ft = {
		lua = { "stylua" },
		-- Conform will run multiple formatters sequentially
		ruby = { "rubocop" },
	},
	formatters = {
		rubocop = {
			command = "bundle exec rubocop",
			lsp_format = "never",
			-- args = { "--server", "--auto-correct-all", "--stderr", "--force-exclusion", "--stdin", "$FILENAME" },
		},
	},
})

local slow_format_filetypes = { ".rb" }
-- require("conform").setup({
-- 	format_on_save = function(bufnr)
-- 		if slow_format_filetypes[vim.bo[bufnr].filetype] then
-- 			return
-- 		end
-- 		local function on_format(err)
-- 			if err and err:match("timeout$") then
-- 				slow_format_filetypes[vim.bo[bufnr].filetype] = true
-- 			end
-- 		end
--
-- 		return { timeout_ms = 200, lsp_format = "never" }, on_format
-- 	end,
--
-- 	format_after_save = function(bufnr)
-- 		if not slow_format_filetypes[vim.bo[bufnr].filetype] then
-- 			return
-- 		end
-- 		return { lsp_format = "never" }
-- 	end,
-- })

-- keybindings

-- vim.keymap.set('n', 'zR', require('ufo').openAllFolds)
-- vim.keymap.set('n', 'zM', require('ufo').closeAllFolds)

vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Go to left window", remap = true })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Go to lower window", remap = true })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Go to upper window", remap = true })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Go to right window", remap = true })

vim.keymap.set("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase window height" })
vim.keymap.set("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease window height" })
vim.keymap.set("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease window width" })
vim.keymap.set("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase window width" })

-- Move Lines
vim.keymap.set("n", "<A-j>", "<cmd>m .+1<cr>==", { desc = "Move down" })
vim.keymap.set("n", "<A-k>", "<cmd>m .-2<cr>==", { desc = "Move up" })
vim.keymap.set("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move down" })
vim.keymap.set("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move up" })
vim.keymap.set("v", "<A-j>", ":m '>+1<cr>gv=gv", { desc = "Move down" })
vim.keymap.set("v", "<A-k>", ":m '<-2<cr>gv=gv", { desc = "Move up" })

-- buffers
vim.keymap.set("n", "<S-h>", "<cmd>BufferPrevious<cr>", { desc = "Prev buffer" })
vim.keymap.set("n", "<S-l>", "<cmd>BufferNext<cr>", { desc = "Next buffer" })

vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", ">", ">gv")

vim.keymap.set({ "n", "i", "t" }, "<C-t>", "<cmd>ToggleTerm direction=float<cr>")

vim.keymap.set({ "n" }, "gd", "<cmd>lua vim.lsp.buf.definition()<cr>", { desc = "Go to definition" })

local wk = require("which-key")

wk.add({
	{ "<leader>c", "<cmd>bd<cr>", desc = "Close" },
	{ "<leader>e", "<cmd>Neotree<cr>", desc = "Tree" },
	{ "<leader>f", "<cmd>FzfLua files<cr>", desc = "Files" },
	{ "<leader>h", "<cmd>noh<cr>", desc = "Turn off highlighting" },
	{ "<leader>q", "<cmd>q<cr>", desc = "Quit" },
	{ "<leader>r", "<cmd>lua require('ror.commands').list_commands()<cr>", desc = "RoR Menu" },
	{ "<leader>w", "<cmd>w<cr>", desc = "Save" },
	{ "<leader>b", group = "Buffers" },
	{ "<leader>bc", "<cmd>bw<cr>", desc = "Close" },
	{ "<leader>g", group = "Git" },
	{ "<leader>gB", "<cmd>Gitsigns toggle_current_line_blame<cr>", desc = "Line blame" },
	{ "<leader>gP", "<cmd>Gitsigns preview_hunk_inline<cr>", desc = "Inline preview" },
	{ "<leader>gR", "<cmd>Gitsigns reset_buffer<cr>", desc = "Reset buffer" },
	{ "<leader>gb", "<cmd>Gitsigns blame_line<cr>", desc = "Blame" },
	{ "<leader>gc", "<cmd>DiffviewClose<cr>", desc = "Close diff" },
	{ "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Diff" },
	{ "<leader>gf", "<cmd>DiffviewFileHistory %<cr>", desc = "File history" },
	{ "<leader>gg", "<cmd>LazyGit<cr>", desc = "Lazygit" },
	{ "<leader>gj", "<cmd>Gitsigns next_hunk<cr>", desc = "Next hunk" },
	{ "<leader>go", "<cmd>Telescope git_status<cr>", desc = "Open" },
	{ "<leader>gp", "<cmd>Gitsigns preview_hunk<cr>", desc = "Preview" },
	{ "<leader>gr", "<cmd>Gitsigns reset_hunk<cr>", desc = "Reset buffer" },
	{ "<leader>l", group = "LSP" },
	{ "<leader>lS", "<cmd>Telescope lsp_workspace_symbols<cr>", desc = "Workspace symbols" },
	{ "<leader>ls", "<cmd>Telescope lsp_document_symbols<cr>", desc = "Buffer symbols" },
	{ "<leader>p", group = "Plugins" },
	{ "<leader>pi", "<cmd>Lazy install<cr>", desc = "Install" },
	{ "<leader>po", "<cmd>Lazy<cr>", desc = "Open" },
	{ "<leader>s", group = "Find" },
	{ "<leader>sb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
	{ "<leader>sf", "<cmd>FzfLua files<cr>", desc = "Files" },
	{ "<leader>sr", "<cmd>Telescope oldfiles<cr>", desc = "Recent" },
	{ "<leader>st", "<cmd>FzfLua grep_visual<cr>", desc = "Text" },
	{ "<leader>sw", "<cmd>FzfLua grep<cr>", desc = "Word" },
	{ "<leader>sl", "<cmd>FzfLua resume<cr>", desc = "Resume last search" },
	{ "<leader>t", group = "Test" },
	{ "<leader>tb", "<cmd>lua require('neotest').run.run()<cr>", desc = "Nearest" },
	{ "<leader>tf", "<cmd>lua require('neotest').run.run(vim.fn.expand('%'))<cr>", desc = "File" },
	{ "<leader>ti", "<cmd>lua require('neotest').output.open()<cr>", desc = "Inspect" },
	{ "<leader>tj", "<cmd>A<cr>", desc = "Jump" },
	{ "<leader>tn", "<cmd>lua require('neotest').jump.next({ status = 'failed' })<CR>", desc = "Next" },
	{ "<leader>to", "<cmd>lua require('neotest').su.next({ status = 'passed' })<CR>", desc = "Next" },
  { "<leader>x", "<cmd>ObsidianToggleCheckbox<cr>", desc = "Toggle checkbox" },
	{
		"<leader>tt",
		function()
			vim.cmd("w")
			local file = vim.fn.expand("%") .. ":" .. vim.fn.line(".")
			vim.cmd("TermExec direction=float cmd='t " .. file .. "'")
		end,
		desc = "Line with bp",
	},
  { "<leader>o", "zA", desc = "Toggle all folds", { buffer = true }},
  { "<leader>O", "za", desc = "Toggle fold", { buffer = true }},
  {
    "<leader>0",
    function()
      vim.wo.foldlevel = 0
    end,
    desc = "Fold level 0",
    { buffer = true },
  },
  {
    "<leader>1",
    function()
      vim.wo.foldlevel = 1
    end,
    desc = "Fold level 1",
    { buffer = true },
  }
})

-- wk.register({
-- 	["<leader>"] = {
-- 		p = {
-- 			name = "Plugins",
-- 			o = { "<cmd>Lazy<cr>", "Open" },
-- 			i = { "<cmd>Lazy install<cr>", "Install" },
-- 		},
-- 		s = {
-- 			name = "Find",
-- 			f = { "<cmd>FzfLua files<cr>", "Files" },
-- 			w = { "<cmd>FzfLua grep<cr>", "Word" },
-- 			t = { "<cmd>FzfLua grep_visual<cr>", "Text" },
-- 			r = { "<cmd>Telescope oldfiles<cr>", "Recent" },
-- 			b = { "<cmd>Telescope buffers<cr>", "Buffers" },
-- 		},
-- 		g = {
-- 			name = "Git",
-- 			g = { "<cmd>LazyGit<cr>", "Lazygit" },
-- 			d = { "<cmd>DiffviewOpen<cr>", "Diff" },
-- 			c = { "<cmd>DiffviewClose<cr>", "Close diff" },
-- 			f = { "<cmd>DiffviewFileHistory %<cr>", "File history" },
-- 			r = { "<cmd>Gitsigns reset_hunk<cr>", "Reset buffer" },
-- 			R = { "<cmd>Gitsigns reset_buffer<cr>", "Reset buffer" },
-- 			b = { "<cmd>Gitsigns blame_line<cr>", "Blame" },
-- 			B = { "<cmd>Gitsigns toggle_current_line_blame<cr>", "Line blame" },
-- 			p = { "<cmd>Gitsigns preview_hunk<cr>", "Preview" },
-- 			P = { "<cmd>Gitsigns preview_hunk_inline<cr>", "Inline preview" },
-- 			j = { "<cmd>Gitsigns next_hunk<cr>", "Next hunk" },
-- 			o = { "<cmd>Telescope git_status<cr>", "Open" },
-- 		},
-- 		b = {
-- 			name = "Buffers",
-- 			c = { "<cmd>bw<cr>", "Close" },
-- 		},
-- 		l = {
-- 			name = "LSP",
-- 			s = { "<cmd>Telescope lsp_document_symbols<cr>", "Buffer symbols" },
-- 			S = { "<cmd>Telescope lsp_workspace_symbols<cr>", "Workspace symbols" },
-- 		},
-- 		t = {
-- 			name = "Test",
-- 			b = { "<cmd>lua require('neotest').run.run()<cr>", "Nearest" },
-- 			f = { "<cmd>lua require('neotest').run.run(vim.fn.expand('%'))<cr>", "File" },
-- 			i = { "<cmd>lua require('neotest').output.open()<cr>", "Inspect" },
-- 			n = { "<cmd>lua require('neotest').jump.next({ status = 'failed' })<CR>", "Next" },
-- 			o = { "<cmd>lua require('neotest').su.next({ status = 'passed' })<CR>", "Next" },
-- 			t = {
-- 				function()
-- 					vim.cmd("w")
-- 					local file = vim.fn.expand("%") .. ":" .. vim.fn.line(".")
-- 					vim.cmd("TermExec direction=float cmd='t " .. file .. "'")
-- 				end,
-- 				"Line with bp",
-- 			},
-- 			j = { "<cmd>A<cr>", "Jump" },
-- 		},
-- 	},
-- })
--
-- wk.register({
-- 	["<leader>r"] = { "<cmd>lua require('ror.commands').list_commands()<cr>", "RoR Menu" },
-- 	["<leader>c"] = { "<cmd>BufferClose<cr>", "Close" },
-- 	["<leader>f"] = { "<cmd>FzfLua files<cr>", "Files" },
-- 	["<leader>h"] = { "<cmd>noh<cr>", "Turn off highlighting" },
-- 	["<leader>e"] = { "<cmd>Neotree<cr>", "Tree" },
-- 	["<leader>w"] = { "<cmd>w<cr>", "Save" },
-- 	["<leader>q"] = { "<cmd>q<cr>", "Quit" },
-- })
