vim.pack.add {
	{ src = "https://github.com/stevearc/quicker.nvim" },
}

require("quicker").setup()

vim.keymap.set("n", "<space>q", function()
	require("quicker").toggle()
end, { desc = "Toggle quickfix" })

require("quicker").setup {
	keys = {
		{
			">",
			function()
				require("quicker").expand { before = 2, after = 2, add_to_existing = true }
			end,
			desc = "Expand quickfix context",
		},
		{
			"<",
			function()
				require("quicker").collapse()
			end,
			desc = "Collapse quickfix context",
		},
	},
}
