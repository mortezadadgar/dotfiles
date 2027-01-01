vim.pack.add {
	{ src = "https://github.com/MagicDuck/grug-far.nvim" },
}

vim.keymap.set({ "n", "v" }, "<space>fr", function()
	require("grug-far").open { transient = true }
end, { desc = "GrugFar" })
