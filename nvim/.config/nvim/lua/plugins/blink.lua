vim.pack.add {
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range "v1" },
	{ src = "https://github.com/rafamadriz/friendly-snippets" },
	{ src = "https://github.com/fang2hou/blink-copilot" },
}

require("blink.cmp").setup {
	keymap = { preset = "enter" },
	snippets = { preset = "default" },
	sources = {
		default = {
			"lsp",
			"snippets",
			"buffer",
			"path",
		},
		providers = {
			-- lsp = { fallbacks = {} },
			buffer = {
				opts = {
					get_bufnrs = function()
						return vim.tbl_filter(function(bufnr)
							return vim.bo[bufnr].buftype == ""
						end, vim.api.nvim_list_bufs())
					end,
				},
			},
		},
	},
	signature = { enabled = true },
	cmdline = { enabled = false },
	completion = {
		accept = { auto_brackets = { enabled = false } },
		ghost_text = { enabled = false },
		menu = { border = "none" },
		documentation = { auto_show = true },
	},
}
