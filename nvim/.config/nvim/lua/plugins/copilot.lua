vim.pack.add {
	{ src = "https://github.com/zbirenbaum/copilot.lua", version = vim.version.range "*" },
	{ src = "https://github.com/CopilotC-Nvim/CopilotChat.nvim" },
	{ src = "https://github.com/nvim-lua/plenary.nvim" },
}

require("copilot").setup {
	suggestion = {
		enabled = false,
	},
	panel = {
		enabled = false,
	},
	logger = {
		print_log_level = vim.log.levels.OFF,
	},
	server_opts_overrides = {
		settings = {
			telemetry = {
				telemetryLevel = "off",
			},
		},
	},
}

require("CopilotChat").setup()
