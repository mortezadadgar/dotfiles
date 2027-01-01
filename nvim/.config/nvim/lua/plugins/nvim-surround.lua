vim.pack.add {
	{ src = "https://github.com/kylechui/nvim-surround" },
}

require("nvim-surround").setup {
	surrounds = {
		["t"] = {
			delete = "^(%b<>%s*)().-(%s*%b<>)()$",
		},
		["T"] = {
			delete = "^(%b<>%s*)().-(%s*%b<>)()$",
		},
	},
}
