---@diagnostic disable: missing-fields
--
-- |_ _| \ | |_ _|_   _| |_   _  __ _
--  | ||  \| || |  | | | | | | |/ _` |
--  | || |\  || |  | |_| | |_| | (_| |
-- |___|_| \_|___| |_(_)_|\__,_|\__,_|
--
--
--stolen from https://github.com/lanej/dotfiles/blob/master/nvim/init.lua

vim.opt.autoread = true
vim.opt.autoindent = true
vim.opt.backspace = { "indent", "eol", "start" }
vim.opt.cmdheight = 2
vim.opt.cursorline = true
vim.opt.encoding = "utf-8"
vim.opt.exrc = true
vim.opt.expandtab = true
vim.opt.fileformats:append("mac")
vim.opt.hidden = true
vim.opt.history = 10000
vim.opt.hlsearch = true
vim.opt.ignorecase = true
vim.opt.incsearch = true
vim.opt.magic = true
vim.opt.modelines = 5
vim.opt.backup = false
vim.opt.scrolloff = 7
vim.opt.shell = os.getenv("SHELL")
vim.opt.shiftwidth = 2
vim.opt.showcmd = true
vim.opt.showmatch = true
vim.opt.matchtime = 2
vim.opt.showmode = true
vim.opt.smartcase = true
vim.opt.smarttab = true
vim.opt.softtabstop = -1
vim.opt.tabpagemax = 15
vim.opt.tabstop = 2
vim.opt.title = true
vim.opt.titlestring = "󰅷 %t"

vim.api.nvim_create_autocmd("VimEnter", {
	once = true,
	callback = function()
		vim.opt.titleold = ""
	end,
})
vim.opt.ttimeout = true
vim.opt.ttimeoutlen = 50
vim.opt.vb = false
vim.opt.eb = false

-- Set minimum window sizes early to allow session restoration and focus.nvim
vim.opt.winminheight = 1
vim.opt.winminwidth = 1

-- equalalways: conditionally set based on focus.nvim availability
vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		local has_focus = pcall(require, "focus")
		if has_focus then
			vim.opt.equalalways = false
		else
			vim.opt.equalalways = true
		end
	end,
})

-- Highlight active window by dimming inactive ones
vim.api.nvim_create_autocmd({ "WinEnter", "BufWinEnter" }, {
	callback = function()
		vim.wo.winhighlight = ""
	end,
})

vim.api.nvim_create_autocmd("WinLeave", {
	callback = function()
		vim.wo.winhighlight = "Normal:NormalNC,NormalFloat:NormalNC"
	end,
})

vim.opt.updatetime = 300
vim.opt.spell = false
vim.opt.shortmess:append("c")
vim.opt.shortmess:append("T")
vim.opt.shortmess:append("a")
vim.opt.shortmess:append("W")
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.wrap = true
vim.opt.list = true
vim.opt.listchars = { tab = "⇛ ", nbsp = "␣", trail = "•", precedes = "«", extends = "»" }
vim.cmd("set cedit=<C-v>")

vim.g.mapleader = ","

vim.opt.inccommand = "nosplit" -- live replace
vim.opt.termguicolors = true

-- searching stuff
vim.keymap.set("n", "<C-\\>", ":nohls<CR>", { noremap = true, silent = true })
vim.keymap.set("i", "<C-\\>", "<C-O>:nohls<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "*", "*``", { noremap = true, silent = true })

-- Edit the vimrc file
vim.keymap.set("n", "ev", ":e $MYVIMRC<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "evr", ":source $MYVIMRC<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "tt", ":tablast<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "te", ":tabedit<Space>", { noremap = true, silent = true })
vim.keymap.set("n", "tn", ":tabnext<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "tp", ":tabprev<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "tc", ":tabnew<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "tm", ":tabm<Space>", { noremap = true, silent = true })
vim.keymap.set("n", "tx", ":tabclose<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "t1", "1gt<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "t2", "2gt<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "t3", "3gt<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "t4", "4gt<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "t5", "5gt<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "t6", "6gt<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "fbk", ":bd!<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "fak", ":%bd!|e#<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>bo", ":bp<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>bi", ":bn<CR>", { noremap = true, silent = true })

-- Enable filetype plugins to handle indents
vim.cmd("filetype plugin indent on")

-- plugin-config start
vim.keymap.set("n", "<leader>w", ":w<CR>", { noremap = true, silent = true })
-- vim.keymap.set('n', '<leader>w!', ':SudoWrite<CR>', { noremap = true, silent = true })
vim.keymap.set({ "n", "i", "v" }, "<leader>x", ":x<CR>", { noremap = true, silent = true })

-- replace current word
vim.keymap.set("n", "<leader>rw", ":%s/<C-r><C-w>//gc<left><left><left>", { noremap = true })
vim.keymap.set("v", "<leader>rw", ":s/<C-r><C-w>//gc<left><left><left>", { noremap = true })

-- legacy support for the muscle memory
vim.keymap.set("n", "<leader>rb", ":%s/<C-r><C-w>//gc<left><left><left>", { noremap = true })
vim.keymap.set("v", "<leader>rb", ":s/<C-r><C-w>//gc<left><left><left>", { noremap = true })

-- replace current selection
vim.keymap.set("n", "<leader>rs", '"hy:%s/<C-r>h//gc<left><left><left>', { noremap = true })
vim.keymap.set("v", "<leader>rs", '""hy:s/<C-r>h//gc<left><left><left>', { noremap = true })

-- replace current word in all quicklist files
vim.keymap.set("n", "<leader>rq", ":%cfdo s/<C-r><C-w>/", { noremap = true })
vim.keymap.set("v", "<leader>rq", ":cfdo s/<C-r><C-w>/", { noremap = true })

-- quickfix nav
vim.keymap.set("n", "]q", ":cnext<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "[q", ":cprev<CR>", { noremap = true, silent = true })

-- NOTE: Map <leader>y to yank to system clipboard in normal and visual modes
local zellij_clipboard = require("zellij-clipboard").setup()
vim.keymap.set({ "n", "v" }, "<leader>y", '"+y', { noremap = true, silent = true })

-- NOTE: Map <leader>yy to yank the current line to system clipboard in normal mode
vim.keymap.set("n", "<leader>yy", '"+yy', { noremap = true, silent = true })

-- NOTE: Map <leader>Y to yank to the end of the line to system clipboard in normal mode
vim.keymap.set("n", "<leader>Y", '"+yg_', { noremap = true, silent = true })

-- NOTE: Map <leader>p to paste from system clipboard in normal and visual modes
vim.keymap.set({ "n", "v" }, "<leader>p", '"+p', { noremap = true, silent = true })

-- gspace docs sync current buffer (debounced 1s)
local _gspace_sync_timer = nil
vim.keymap.set("n", "<leader>gD", function()
	vim.cmd("w")
	local file = vim.fn.expand("%:p")
	if _gspace_sync_timer then
		_gspace_sync_timer:stop()
		_gspace_sync_timer:close()
	end
	_gspace_sync_timer = vim.uv.new_timer()
	_gspace_sync_timer:start(1000, 0, function()
		_gspace_sync_timer:close()
		_gspace_sync_timer = nil
		vim.system({ "gspace", "docs", "sync", file }, {}, function(result)
			vim.schedule(function()
				if result.code == 0 then
					vim.notify("gspace: synced", vim.log.levels.INFO)
				else
					local msg = vim.trim((result.stderr ~= "" and result.stderr) or result.stdout or "unknown error")
					vim.notify("gspace: " .. msg, vim.log.levels.ERROR)
				end
			end)
		end)
	end)
end, { noremap = true, silent = true, desc = "gspace docs sync" })

-- NOTE: Map <leader>P to paste before cursor from system clipboard in normal and visual modes
vim.keymap.set({ "n", "v" }, "<leader>P", '"+P', { noremap = true, silent = true })

-- Strip trailing newlines from clipboard register after every yank
vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		if zellij_clipboard then
			return
		end
		local reg = vim.v.event.regname
		if reg == "+" or reg == "*" then
			local text = vim.fn.getreg(reg)
			local stripped = text:gsub("\n+$", "")
			if stripped ~= text then
				vim.fn.setreg(reg, stripped)
			end
		end
	end,
})

-- Set leader key
vim.g.mapleader = ","

-- NvimTree mappings
vim.keymap.set("n", "<leader>ntt", ":NvimTreeToggle<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>ntc", ":NvimTreeClose<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>ntf", ":NvimTreeFindFile<CR>", { noremap = true, silent = true })

-- Rename mapping
vim.keymap.set("n", "<leader>re", ":Rename ", { noremap = true })

-- Terminal mode escape
vim.keymap.set("t", "<C-o>", "<C-\\><C-n>", { noremap = true })

-- Yank current file path (full absolute path to clipboard)
vim.keymap.set("n", "yd", function()
	local path = vim.fn.expand("%:p")
	vim.fn.setreg("+", path)
	vim.notify("Copied: " .. path)
end, { noremap = true, desc = "Copy file path" })

vim.keymap.set("v", "yd", function()
	local start_line = vim.fn.line("v")
	local end_line = vim.fn.line(".")
	if start_line > end_line then
		start_line, end_line = end_line, start_line
	end
	local path = vim.fn.expand("%:p")
	local text = (start_line == end_line) and string.format("%s:%d", path, start_line)
		or string.format("%s:%d-%d", path, start_line, end_line)
	vim.fn.setreg("+", text)
	vim.notify("Copied: " .. text)
	vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "n", true)
end, { noremap = true, desc = "Copy file path with range" })

-- Enable syntax highlighting
vim.cmd("syntax enable")

-- GUI options
-- vim.o.guioptions:remove("T") -- remove Toolbar
-- vim.o.guioptions:remove("r") -- remove right scrollbar
-- vim.o.guioptions:remove("L") -- remove left scrollbar

-- Line numbers
vim.opt.number = true

-- Status line
vim.opt.laststatus = 2

-- Scrolling options
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 15
vim.opt.sidescroll = 1

-- Status line command
if vim.fn.has("cmdline_info") == 1 then
	vim.opt.showcmd = true
end

-- Change working directory mappings
vim.keymap.set("n", "<leader>cd", ":cd %:p:h<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>cg", ":Gcd<CR>", { noremap = true, silent = true })

-- Markdown settings
-- Legacy Markdown syntax uses the same language grammars inside fences.
vim.g.markdown_fenced_languages = require("markdown-fenced-languages")

vim.api.nvim_create_augroup("filetype_markdown", { clear = true })
vim.api.nvim_create_autocmd("BufWritePre", {
	group = "filetype_markdown",
	pattern = { "*.md", "*.qmd" },
	callback = function(ev)
		-- Only align files with unstaged edits on disk. A write must not
		-- introduce formatting changes to a clean or fully staged file.
		local path = vim.api.nvim_buf_get_name(ev.buf)
		if vim.fn.executable("git") == 0 or vim.fn.filereadable(path) == 0 then
			return
		end
		local diff = vim.system({
			"git",
			"-C",
			vim.fs.dirname(path),
			"--literal-pathspecs",
			"diff",
			"--quiet",
			"--",
			vim.fs.basename(path),
		}):wait(500)
		if diff.code ~= 1 then
			return
		end

		local ok, parser = pcall(vim.treesitter.get_parser, ev.buf, "markdown")
		if not ok or not parser then
			return
		end
		local tree = parser:parse()[1]
		if not tree then
			return
		end
		local qok, query = pcall(vim.treesitter.query.parse, "markdown", "(pipe_table) @table")
		if not qok or not query then
			return
		end
		local ranges = {}
		for _, node in query:iter_captures(tree:root(), ev.buf) do
			local sr, _, er, ec = node:range()
			-- tree-sitter end positions are exclusive; if end_col==0 the last line isn't included
			if ec == 0 and er > sr then
				er = er - 1
			end
			table.insert(ranges, { sr, er })
		end
		if #ranges == 0 then
			return
		end
		for i = #ranges, 1, -1 do
			local sr, er = ranges[i][1], ranges[i][2]
			local lines = vim.api.nvim_buf_get_lines(ev.buf, sr, er + 1, false)
			local aligned = require("markdown-tables").align(lines)
			if aligned and not vim.deep_equal(lines, aligned) then
				vim.api.nvim_buf_set_lines(ev.buf, sr, er + 1, false, aligned)
			end
		end
	end,
})

require("zellij-scrollback").register_filetype()

-- Custom filetypes, including YAML-based LookML dashboards.
vim.filetype.add({
	extension = {
		jsonl = "json",
		mdx = "mdx",
	},
	pattern = {
		[".*%.dashboard%.lookml"] = "yaml",
	},
})

vim.api.nvim_create_augroup("filetype_mdx", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
	group = "filetype_mdx",
	pattern = "mdx",
	command = "setlocal spell wrap linebreak",
})

-- Python settings
vim.api.nvim_create_augroup("filetype_python", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
	group = "filetype_python",
	pattern = "python",
	command = "setlocal tabstop=4 shiftwidth=4",
})

-- Lua settings
vim.api.nvim_create_augroup("filetype_lua", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
	group = "filetype_lua",
	pattern = "lua",
	command = "setlocal colorcolumn=122 nospell",
})
vim.keymap.set("n", "<leader>tj", ":TestFile --no-keep-going<CR>", { noremap = true, silent = true })

-- Git commit settings
vim.api.nvim_create_augroup("filetype_gitcommit", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
	group = "filetype_gitcommit",
	pattern = "gitcommit",
	command = "setlocal colorcolumn=73 tabstop=2 spell wrap",
})

-- Disable folding for git files
vim.api.nvim_create_autocmd("FileType", {
	pattern = "git",
	command = "set nofoldenable",
})

-- Go settings
vim.api.nvim_create_augroup("filetype_go", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
	group = "filetype_go",
	pattern = "go",
	command = "setlocal shiftwidth=2 expandtab nospell",
})
vim.keymap.set("n", "<leader><t-d>", ":lua DebugNearest()<CR>", { noremap = true, silent = true })

-- Rust settings
vim.api.nvim_create_autocmd("FileType", {
	pattern = "rust",
	command = "setlocal makeprg=cargo\\ run colorcolumn=100",
})

-- JavaScript settings
vim.api.nvim_create_augroup("filetype_javascript", { clear = true })
vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
	group = "filetype_javascript",
	pattern = ".eslintrc",
	command = "set filetype=json",
})

vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
	group = "filetype_javascript",
	pattern = ".jsonl",
	command = "set filetype=json",
})

-- Shell settings
vim.api.nvim_create_augroup("filetype_sh", { clear = true })
vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
	group = "filetype_sh",
	pattern = ".alias",
	command = "set filetype=sh",
})
vim.api.nvim_create_autocmd("FileType", {
	group = "filetype_sh",
	pattern = "sh",
	command = "setlocal noexpandtab nospell",
})

-- Vim settings
vim.api.nvim_create_augroup("filetype_vim", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
	group = "filetype_vim",
	pattern = "vim",
	command = "setlocal nospell",
})


require("lazy").setup({
	require("copydesk-spec"),
	require("beads.spec"),
	{
		"m00qek/baleia.nvim",
		ft = "zellij-scrollback",
		config = function()
			require("zellij-scrollback").setup()
		end,
	},
	"folke/which-key.nvim",
	{ "nvim-tree/nvim-web-devicons", lazy = true },
	{
		"numToStr/Comment.nvim",
		config = function()
			require("Comment").setup()
		end,
	},
	{
		"Wansmer/treesj",
		dependencies = "nvim-treesitter/nvim-treesitter",
		config = function()
			require("treesj").setup({
				use_default_keymaps = false,
			})
			vim.keymap.set("n", "gJ", require("treesj").join)
			vim.keymap.set("n", "gS", require("treesj").split)
		end,
	},
	{
		"nvim-lualine/lualine.nvim",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},
		config = function()
			require("lualine").setup({
				options = {
					icons_enabled = true,
					theme = require("dotfiles-theme").lualine(),
					component_separators = require("dotfiles-theme").lualine_options().component_separators,
					section_separators = require("dotfiles-theme").lualine_options().section_separators,
					disabled_filetypes = {
						statusline = {},
						winbar = {},
					},
					ignore_focus = {},
					always_divide_middle = true,
					globalstatus = false,
					refresh = {
						statusline = 1000,
						tabline = 1000,
						winbar = 1000,
					},
				},
				sections = {
					lualine_a = { "mode" },
					lualine_b = { "branch", "diff" },
					lualine_c = {
						{ "filetype", icon_only = true },
						{ "filename", path = 1 },
					},
					lualine_x = {
						{ "diagnostics", sources = { "nvim_lsp" } },
						{
							require("lsp-status"),
							icon = "",
							ignore_lsp = { "copilot", "GitHub Copilot", "null-ls" },
						},
					},
					lualine_y = {},
					lualine_z = {},
				},
				inactive_sections = {
					lualine_a = {},
					lualine_b = { "branch", "diff" },
					lualine_c = {
						{ "filetype", icon_only = true },
						{ "filename", path = 1 },
					},
					lualine_x = {},
					lualine_y = {},
					lualine_z = {},
				},
			})
		end,
	},
	{
		"nvim-telescope/telescope-fzf-native.nvim",
		build = "make",
		enabled = false,
	},
	{
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			-- "nvim-telescope/telescope-fzf-native.nvim",
		},
		enabled = false,
		config = function()
			require("telescopeconfig")
		end,
	},
	{
		"ibhagwan/fzf-lua",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("fzfconfig")
		end,
	},
	{
		"folke/noice.nvim",
		branch = "main",
		config = function()
			require("noice").setup({
				-- Blink renders signature help; Noice handles hover documentation.
				lsp = {
					signature = { enabled = false },
				},
				routes = {
					{
						filter = {
							event = "lsp",
							kind = "hover",
							cond = function(message)
								return message.opts.markdown_table == true
							end,
						},
						view = "hover",
						opts = {
							replace = true,
							render = "plain",
							format = { "{message}" },
							win_options = { conceallevel = 0, wrap = false, linebreak = false },
						},
					},
					-- filter write messages "xxxL, xxxB"
					{ filter = { event = "msg_show", find = "%dL" }, opts = { skip = true } },
					-- filter yank messages
					{ filter = { event = "msg_show", find = "%d lines yanked" }, opts = { skip = true } },
					-- filter undo messages
					{ filter = { event = "msg_show", find = "%d change" }, opts = { skip = true } },
					{ filter = { event = "msg_show", find = "%d more line" }, opts = { skip = true } },
					{ filter = { event = "msg_show", find = "%d fewer line" }, opts = { skip = true } },
					{ filter = { event = "msg_show", find = "Already at newest change" }, opts = { skip = true } },
					{ filter = { event = "msg_show", find = "Already at oldest change" }, opts = { skip = true } },
					{
						filter = { event = "msg_show", find = "File changed on disk. Buffer reloaded." },
						opts = { skip = true },
					},
				},
				popupmenu = { enabled = false },
				markdown = {
					highlights = {
						["^Table:%s+.+$"] = "@module",
						["^(Table info)$"] = "@markup.heading",
						["^(Storage info)$"] = "@markup.heading",
					},
				},
				-- cmdline = {
				-- 	format = {
				-- 		conceal = false,
				-- 	},
				-- },
				-- lsp = {
				-- 	override = {
				-- 		["vim.lsp.util.convert_input_to_markdown_lines"] = true,
				-- 		["vim.lsp.util.stylize_markdown"] = true,
				-- 		["cmp.entry.get_documentation"] = true,
				-- 	},
				-- },
				notify = {
					enabled = true,
					timeout_ms = 500,
				},
				presets = { inc_rename = true, lsp_doc_border = true },
				views = {
					-- Keep LSP documentation visually separate from code without changing its content.
					hover = {
						border = { style = "rounded", padding = { 1, 2 } },
						win_options = {
							winhighlight = "NormalFloat:NormalFloat,FloatBorder:FloatBorder",
						},
					},
					cmdline_popup = {
						border = {
							style = "none",
							-- padding = { 2, 3 },
						},
						filter_options = {},
						win_options = {
							winhighlight = "NormalFloat:NormalFloat,FloatBorder:FloatBorder",
						},
					},
				},
			})
			require("markdown-tables").setup_hover()
		end,
		dependencies = {
			"MunifTanjim/nui.nvim",
			{ "rcarriga/nvim-notify", opts = { background_colour = "#000000" } },
			"neovim/nvim-lspconfig",
		},
	},
	{
		"glepnir/lspsaga.nvim",
		branch = "main",
		dependencies = { "neovim/nvim-lspconfig" },
		config = function()
			require("lspsagaconfig")
		end,
	},
	{ "norcalli/nvim-colorizer.lua", requires = "nvim-treesitter/nvim-treesitter" },
	{
		"mrcjkb/rustaceanvim",
		version = "^5", -- Recommended
		lazy = false, -- This plugin is already lazy
	},
	{
		"kaarmu/typst.vim",
		ft = "typst",
		lazy = false,
	},
	{
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup({ PATH = "append" })
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = { "williamboman/mason.nvim" },
		config = function()
			require("mason-lspconfig").setup({
				-- automatic_installation only auto-installs servers set up via the old
				-- require('lspconfig')[server].setup() API; this config uses the native
				-- vim.lsp.config()/vim.lsp.enable() API instead, so it never fires there.
				-- List servers explicitly to keep them installed by Mason.
				ensure_installed = {
					"marksman",
					"lua_ls",
					"ts_ls",
					"gopls",
					"bqls",
					"jsonls",
					"taplo",
					"pylsp",
					"html",
					"yamlls",
					"bashls",
					"zls",
					"tinymist",
					"texlab",
					"lemminx",
				},
			})
		end,
	},
	require("lspconfig-spec"),
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		config = function()
			require("treesitter")
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		branch = "main",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
	},
	{
		"nvim-treesitter/playground",
		enabled = false,
		dependencies = { "nvim-treesitter/nvim-treesitter" },
	},
	{
		"ibhagwan/smartyank.nvim",
		config = function()
			require("smartyank").setup({
				highlight = {
					enabled = true, -- highlight yanked text
					higroup = "IncSearch", -- highlight group of yanked text
					timeout = 2000, -- timeout for clearing the highlight
				},
				tmux = {
					enabled = not zellij_clipboard,
					cmd = { "tmux", "set-buffer", "-w" },
				},
				clipboard = { enabled = not zellij_clipboard },
				osc52 = {
					enabled = not zellij_clipboard,
					ssh_only = true, -- OSC52 yank also in local sessions
					silent = true, -- false to disable the "n chars copied" echo
				},
			})
		end,
	},
	{
		"lukas-reineke/indent-blankline.nvim",
		dependencies = "nvim-treesitter/nvim-treesitter",
		main = "ibl",
		---@module "ibl"
		---@type ibl.config
		opts = {},
	},
	{
		"RRethy/vim-illuminate",
		config = function()
			require("illuminate").configure({
				under_cursor = false,
			})
		end,
	},
	{
		"mbbill/undotree",
		config = function()
			vim.keymap.set("n", "<leader>bu", ":UndotreeToggle<CR>", { silent = true, noremap = true })
		end,
	},
	{
		"nvim-treesitter/playground",
		dependencies = "nvim-treesitter/nvim-treesitter",
	},
	{
		"smoka7/hop.nvim",
		config = function()
			require("hopconfig")
		end,
	},
	{ "norcalli/nvim-colorizer.lua", dependencies = "nvim-treesitter/nvim-treesitter" },
	{
		"ludovicchabant/vim-gutentags",
		init = function()
			require("tag-index").setup()
		end,
		event = { "BufReadPost", "BufNewFile" },
	},
	{
		"junegunn/vim-easy-align",
		config = function()
			vim.keymap.set({ "n", "x" }, "ga", "<Plug>(EasyAlign)")
		end,
	},
	{
		"nvim-tree/nvim-tree.lua",
		dependencies = "nvim-tree/nvim-web-devicons",
		config = function()
			require("nvim-tree-config")
		end,
	},
	{
		"folke/todo-comments.nvim",
		config = function()
			require("annotations").setup()
		end,
	},
	{
		"selimacerbas/mdkite.nvim",
		dependencies = { "selimacerbas/kitehost.nvim" },
		ft = "markdown",
		cmd = "MdKite",
		opts = {},
	},
	{
		"folke/lazydev.nvim",
		ft = "lua", -- only load on lua files
		opts = {
			library = {
				-- See the configuration section for more details
				-- Load luvit types when the `vim.uv` word is found
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
	},
	{
		"chrisgrieser/nvim-lsp-endhints",
		event = "LspAttach",
		opts = function()
			local tokens = require("dotfiles-theme").tokens()
			return {
				icons = {
					type = tokens["symbol.annotation.type"] .. " ",
					parameter = tokens["symbol.annotation.parameter"] .. " ",
					offspec = tokens["symbol.annotation.nonstandard"] .. " ", -- hint kind not defined in official LSP spec
					unknown = tokens["symbol.annotation.unspecified"] .. " ", -- hint kind is nil
				},
				label = {
					truncateAtChars = 20,
					padding = 1,
					marginLeft = 0,
					sameKindSeparator = ", ",
				},
				extmark = {
					priority = 50,
				},
				autoEnableHints = true,
			}
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter-context",
		enabled = true, -- Enable this plugin (Can be enabled/disabled later via commands) # broken for v12
		opts = {
			multiwindow = true, -- Enable multiwindow support.
			max_lines = 0, -- How many lines the window should span. Values <= 0 mean no limit.
			min_window_height = 32, -- Minimum editor window height to enable context. Values <= 0 mean no limit.
			line_numbers = true,
			multiline_threshold = 20, -- Maximum number of lines to show for a single context
			separator = "⎯", -- Separator between context and line number
			trim_scope = "outer", -- Which context lines to discard if `max_lines` is exceeded. Choices: 'inner', 'outer'
			mode = "cursor", -- Line used to calculate context. Choices: 'cursor', 'topline'
		},
	},
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		init = function()
			require("mermaid").setup()
		end,
		opts = function(_, opts)
			require("zellij-snacks-image").setup()
			opts.image = vim.tbl_deep_extend(
				"force",
				opts.image or {},
				require("mermaid").image_options(opts.image and opts.image.cache)
			)
		end,
		config = function(_, opts)
			require("snacks").setup(opts)
			require("mermaid-sizing").setup()
		end,
	},
	{
		"brenoprata10/nvim-highlight-colors",
		opts = {
			render = "background",
			enable_hex = true,
			enable_short_hex = true,
			enable_rgb = true,
			enable_hsl = true,
			enable_var_usage = true,
			enable_named = true,
			enable_tailwind = "normal",
		},
	},
	{
		"joryeugene/dadbod-grip.nvim",
		opts = {
			completion = true,
			keymaps = {
				-- <C-CR> requires tmux `extended-keys on` to disambiguate from
				-- plain <CR>; this tmux config has it off, so bind a plain key
				-- instead of depending on that terminal capability.
				qpad_execute = "<leader>dr",
			},
		},
		init = function()
			require("duckdb-picker")
		end,
	},
}, {
})

vim.cmd([[set secure]])
