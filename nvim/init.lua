vim.cmd("set number")
vim.cmd("set relativenumber")
vim.cmd("set cursorline")
vim.cmd("set tabstop=4")
vim.cmd("set shiftwidth=4")
vim.cmd("set ignorecase")
vim.cmd("set smartcase")
vim.cmd("set smarttab")
vim.cmd("set autoindent")
vim.cmd("set showmatch")
vim.cmd("set hlsearch")
vim.cmd("set ruler")
vim.cmd("set modeline")
vim.cmd("set modelines=5")
vim.cmd("set clipboard+=unnamedplus")
vim.cmd("set nofoldenable")
vim.cmd("set list")
vim.cmd("set noswapfile")
vim.cmd("set exrc")
vim.cmd("set breakindent")
vim.opt.listchars =  { eol = '↩', tab = '◦◦', space = '◦' }
vim.g.mapleader = " "

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({"git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath})
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

local plugins = {
	{ "EdenEast/nightfox.nvim" },
	{ 'nvim-telescope/telescope.nvim', version = '*', dependencies = { 'nvim-lua/plenary.nvim', { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' }, } },
	{ 'nvim-telescope/telescope-ui-select.nvim' },
	{ "nvim-treesitter/nvim-treesitter", branch = "main", build = ":TSUpdate" },
	{ "nvim-neo-tree/neo-tree.nvim", branch = "v3.x", dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons", "MunifTanjim/nui.nvim" } },
	{ 'nvim-lualine/lualine.nvim', dependencies = { 'nvim-tree/nvim-web-devicons' } },
	{ "williamboman/mason.nvim" },
	{ "williamboman/mason-lspconfig.nvim" },
	{ "neovim/nvim-lspconfig" },
	-- { 'hrsh7th/nvim-cmp' },
	{ "seblyng/roslyn.nvim", ft = "cs", },
	{ "iguanacucumber/magazine.nvim", name = "nvim-cmp" },
	{ 'hrsh7th/cmp-nvim-lsp' },
	{ 'L3MON4D3/LuaSnip', version = "v2.*", build = "make install_jsregexp", dependencies = { 'rafamadriz/friendly-snippets' } },
	{ 'saadparwaiz1/cmp_luasnip' },
	{ 'nvimdev/lspsaga.nvim' },
	{ 'NeogitOrg/neogit', dependencies = { "nvim-lua/plenary.nvim", "sindrets/diffview.nvim", "nvim-telescope/telescope.nvim" } },
	{ 'lewis6991/gitsigns.nvim' },
	{ 'IogaMaster/neocord', event = "VeryLazy" },
	{ 'shellRaining/hlchunk.nvim' },
	{ 'HiPhish/rainbow-delimiters.nvim' },
	{ 'folke/noice.nvim', event = 'VeryLazy', dependencies = { 'rcarriga/nvim-notify' } },
	{ 'RRethy/vim-illuminate' },
	{ 'mvllow/modes.nvim' },
	{ 'rcarriga/nvim-dap-ui', dependencies = { 'mfussenegger/nvim-dap', 'nvim-neotest/nvim-nio' } },
	{ 'RaafatTurki/hex.nvim' },
	{ 'marcussimonsen/let-it-snow.nvim', cmd = "LetItSnow", opts = { delay = 75 } },
	{ "catgoose/nvim-colorizer.lua", event = "BufReadPre" },
  	{ "sphamba/smear-cursor.nvim", },
	{ "karb94/neoscroll.nvim" },
    { "tris203/precognition.nvim" },
	{ "b0o/blender.nvim", dependencies = { "MunifTanjim/nui.nvim", "grapp-dev/nui-components.nvim" } },
	{ "echaya/neowiki.nvim" }
}
local opts = {}

require("lazy").setup(plugins, opts)

-- Theme
require('nightfox').setup({
	options = {
		transparent = true,
		colorblind = {
			enable = true,
			severity = {
				protan = 0.25,
			},
		},
	},
	groups = {
		all = {
			NormalFloat = { fg = "fg1", bg = "NONE" },
			NormalNC = { fg = "fg1", bg = "NONE" }
		}
	}
})
vim.cmd("colorscheme nordfox")

vim.cmd("hi CursorLine cterm=NONE ctermbg=242")
vim.cmd("hi StatusLine guifg=NONE guibg=NONE cterm=NONE ctermbg=NONE")

require("notify").setup({
	background_colour = "#000000",
})

-- Fuzzy selector
local builtin = require('telescope.builtin')
require('telescope').setup {
	defaults = {
		extensions = {
			["ui-select"] = {
				require("telescope.themes").get_dropdown {
				}
			}
		}
	}
}
require("telescope").load_extension("ui-select")

vim.keymap.set('n', '<C-p>', builtin.find_files, {})
vim.keymap.set('n', '<leader>fg', builtin.live_grep, {})
vim.keymap.set('n', '<leader>fb', builtin.buffers, {})

-- Formating
vim.api.nvim_create_autocmd('User', {
	pattern = 'TSUpdate',
	callback = function()
  		require('nvim-treesitter.parsers').kerboscript = {
    		install_info = { 
				path = '~/Git/Web/tree-sitter-kerboscript',
      			queries = 'queries/kerboscript'
			}
  	}
	end
})

local treesitter = require('nvim-treesitter')
treesitter.install {
	"lua", "javascript", "typescript", "html", "bash", "c", "c_sharp", "cmake", "css", "git_config", "git_rebase", "gitattributes", "gitcommit", "gitignore", "ini", "json", "make", "python", "rust", "yaml", "asm", "xml", "glsl", "kerboscript"
}

vim.api.nvim_create_autocmd("FileType", {
    callback = function(ev)
        local lang = vim.treesitter.language.get_lang(ev.match)
        if not lang then
            return
        end
		if not vim.treesitter.language.add(lang) then
			return
		end
		vim.treesitter.start(buf)
    end,
})


vim.filetype.add({
	extension = {
		xaml = 'xml',
		swsl = 'glsl',
		ks = 'kerboscript'
	}
})

local highlight = {
	"RainbowRed",
	"RainbowYellow",
	"RainbowBlue",
	"RainbowOrange",
	"RainbowGreen",
	"RainbowViolet",
	"RainbowCyan",
}

local style = {
	"#E06c75",
	"#E5C07B",
	"#61AFEF",
	"#D19A66",
	"#98C379",
	"#C678DD",
	"#56B6C2"
}
vim.api.nvim_set_hl(0, "RainbowRed", { fg = "#E06C75" })
vim.api.nvim_set_hl(0, "RainbowYellow", { fg = "#E5C07B" })
vim.api.nvim_set_hl(0, "RainbowBlue", { fg = "#61AFEF" })
vim.api.nvim_set_hl(0, "RainbowOrange", { fg = "#D19A66" })
vim.api.nvim_set_hl(0, "RainbowGreen", { fg = "#98C379" })
vim.api.nvim_set_hl(0, "RainbowViolet", { fg = "#C678DD" })
vim.api.nvim_set_hl(0, "RainbowCyan", { fg = "#56B6C2" })

require('hlchunk').setup({
	chunk = {
		enable = true,
		style = {
			{ fg = "#639bff" },
			{ fg = "#700000" }
		}
	},
	indent = {
		enable = true,
		chars = { "│", "¦", "┆", "┊", },
		style = style
	},
	line_num = {
		enable = true,
		style = "#639bff"
	},
	blank = {
		enable = true,
		chars = { "" },
		style = style
	}
})
require('rainbow-delimiters.setup').setup { highlight = highlight }

require('illuminate').configure({})
require("colorizer").setup({
	user_default_options = {
		mode = "virtualtext",
		virtualtext = "●"
	}
})

require('smear_cursor').setup({
	legacy_computing_symbols_support = true,
	stiffness = 0.8,
	trailing_stiffness = 0.2,
	stiffness_insert_mode = 0.7,
	trailing_stiffness_insert_mode = 0.7,
	damping = 0.5,
	damping_insert_mode = 0.6,
	distance_stop_animating = 0.5,
})

require('neoscroll').setup()

vim.diagnostic.config({
	severity_sort = true,
	virtual_text = true,
})

-- File Explorer
vim.keymap.set('n', '<C-f>', ':Neotree filesystem reveal left<CR>', {})
require("noice").setup({
	lsp = {
		override = {
			["vim.lsp.util.convert_input_to_markdown_lines"] = false,
			["vim.lsp.util.stylize_markdown"] = false,
			["cmp.entry.get_documentation"] = false
		}
	},
	presets = {
		command_palette = true,
		long_message_to_split = true,
		lsp_doc_border = true
	}
})

-- Git Status
require('lualine').setup()

-- LSP

local servers = {
	"lua_ls",
	"rust_analyzer",
	"bashls",
	"clangd",
	"cmake",
	"cssls",
	"html",
	"jsonls",
	"taplo",
	"gitlab_ci_ls",
	"ruff",
	"basedpyright",
	"typos_lsp",
	"roslyn",
	"typescript_language_server",
	"openscad_lsp",
	"kerboscript_lsp"
}

require("mason").setup({
	registries = {
		"github:mason-org/mason-registry",
        	"github:Crashdummyy/mason-registry",
    	},
})

local kos_lsp_dll = os.getenv("HOME") .. "/Git/CSharp/kerboscript-lsp/KerboscriptLsp/bin/Release/net10.0/KerboscriptLsp.dll"
vim.lsp.config("kerboscript_lsp", {
	cmd = { "dotnet", kos_lsp_dll },
	filetypes = { "kerboscript" },
	workspace_required = false, -- scripts are scattered so no workspace root
})

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = require('cmp_nvim_lsp').default_capabilities(capabilities)

vim.diagnostic.config({ virtual_text = true })

vim.lsp.config("*", {
	capabilities = capabilities
})

vim.lsp.config("rust_analyzer", {
	capabilities = capabilities,
	settings = {
    		['rust-analyzer'] = {
			cachePriming = {
				enable = true;
			}
		}
	}
})

vim.lsp.config("lemminx", {
	capabilities = capabilities,
	filetypes = { "xml", "xsd", "xsl", "xaml", "xslt", "svg" }
})

vim.lsp.config("roslyn", {
	capabilities = capabilities,
	settings = {
		["csharp|completion"] = {
			dotnet_show_completion_items_from_unimported_namespaces = true,
			dotnet_show_name_completion_suggestions = true
		},
		["csharp|background_analysis"] = {
			dotnet_analyzer_diagnostics_scope = "fullSolution",
			dotnet_compiler_diagnostics_scope = "fullSolution"
		},
		["csharp|inlay_hints"] = {
			csharp_enable_inlay_hints_for_implicit_object_creation = true,
			csharp_enable_inlay_hints_for_lambda_parameter_types = true,
			dotnet_enable_inlay_hints_for_indexer_parameters = true,
			dotnet_enable_inlay_hints_for_literal_parameters = true,
			dotnet_enable_inlay_hints_for_object_creation_parameters = true,
			dotnet_enable_inlay_hints_for_other_parameters = true,
			dotnet_enable_inlay_hints_for_parameters = true,
			dotnet_suppress_inlay_hints_for_parameters_that_differ_only_by_suffix = true,
			dotnet_suppress_inlay_hints_for_parameters_that_match_method_intent = true,
		},
		["csharp|code_lens"] = {
			dotnet_enable_references_code_lens = true,
		},
		["csharp|symbol_search"] = {
			dotnet_search_reference_assemblies = true,
		}
	}
})

vim.lsp.config('typescript-language-server', {
	capabilities = capabilities
})


vim.lsp.enable(servers)

require('lspsaga').setup {
	symbol_in_winbar = { enable = false },
	lightbulb = { enable = false },
	ui = {
		winblend = 100,
		colors= { normal_bg = "NONE" }
	},
	code_action = {
		extend_gitsigns = false
	}
}

require('roslyn').setup {
	broad_search = true
}

vim.lsp.inlay_hint.enable()

vim.keymap.set('n', 'K', ':Lspsaga hover_doc<CR>', {})
vim.keymap.set('n', 'gD', ':Lspsaga goto_definition<CR>', {})
vim.keymap.set('n', 'gd', ':Lspsaga peek_definition<CR>', {})
vim.keymap.set('n', 'gf', ':Lspsaga finder<CR>', {})
vim.keymap.set({ 'n', 'v' }, '<leader>ca', ':Lspsaga code_action<CR>', {})

-- DAP
local dap = require("dap")
vim.keymap.set('n', '<leader>dr', function() dap.run_last() end)
vim.keymap.set('n', '<leader>dt', function() dap.toggle_breakpoint() end)
vim.keymap.set('n', '<leader>dc', function() dap.continue() end)
vim.keymap.set('n', '<leader>do', function() dap.step_over() end)
vim.keymap.set('n', '<leader>di', function() dap.step_into() end)
vim.keymap.set('n', '<leader>de', function() dap.step_out() end)

dap.adapters.coreclr = {
	type = 'executable',
	command = '/home/gwen/.local/share/nvim/mason/bin/netcoredbg',
	args = {'--interpreter=vscode'}
}

local dapui = require("dapui")
dapui.setup({
	layouts = {
		{
			elements = {
				{
					id = "scopes",
					size = 0.5
				},
				{
					id = "watches",
					size = 0.25
				},
				{
					id = "stacks",
					size = 0.125
				},
				{
					id = "breakpoints",
					size = 0.125
				}
			},
			position = "left",
			size = 40
			},
			{
				elements = {
					{
						id = "repl",
						size = 1
					}
			},
			position = "bottom",
			size = 10
		}
	}
})

dap.listeners.before.attach.dapui_config = function()
	dapui.open()
end
dap.listeners.before.launch.dapui_config = function()
	dapui.open()
end
dap.listeners.before.event_terminated.dapui_config = function()
	dapui.close()
end
dap.listeners.before.event_exited.dapui_config = function()
	dapui.close()
end

require("blender").setup {
	dap = {
		enabled = false
	}
}

-- Autocomplete
local cmp = require'cmp'
require("luasnip.loaders.from_vscode").lazy_load()

cmp.setup({
	snippet = {
		expand = function(args)
			require('luasnip').lsp_expand(args.body)
		end,
	},
	window = {
		completion = cmp.config.window.bordered(),
		documentation = cmp.config.window.bordered(),
	},
	mapping = cmp.mapping.preset.insert({
		['<C-b>'] = cmp.mapping.scroll_docs(-4),
		['<C-f>'] = cmp.mapping.scroll_docs(4),
		['<C-Space>'] = cmp.mapping.complete(),
		['<C-e>'] = cmp.mapping.abort(),
		['<TAB>'] = cmp.mapping.confirm({ select = true }),
	}),
	sources = cmp.config.sources({
		{ name = "nvim_lsp" },
		{ name = 'vsnip' },
	}, {
		{ name = 'buffer' },
	}),
})

local precognition = require("precognition")
precognition.setup()

-- Git
local neogit = require("neogit")
neogit.setup {
	graph_style = "unicode",
	integrations = {
		telescope = true,
		diffview = true,
	}
}
local gitsigns = require("gitsigns")
gitsigns.setup {
  	attach_to_untracked = true,
	preview_config = {
		border = "single"
	}
}
vim.keymap.set('n', 'gb', function() gitsigns.blame_line({ full = true }) end)

-- Wiki
require("neowiki").setup()
vim.keymap.set("n", "<leader>ww", require("neowiki").open_wiki, { desc = "Open Wiki" })
vim.keymap.set("n", "<leader>wW", require("neowiki").open_wiki_floating, { desc = "Open Floating Wiki" })

-- Rpc
local rpc = require("neocord")
rpc.setup({})

-- Hex
require 'hex'.setup()
