vim.pack.add {
	{ src = "https://github.com/nvim-mini/mini.nvim" },
}

require("mini.icons").setup()
require("mini.splitjoin").setup()
require("mini.notify").setup()

vim.keymap.set("n", "-", function()
	local bufname = vim.api.nvim_buf_get_name(0)
	local path = vim.fn.fnamemodify(bufname, ":p")

	-- Noop if the buffer isn't valid.
	if path and vim.uv.fs_stat(path) then
		require("mini.files").open(bufname, false)
	else
		require("mini.files").open()
	end
end, { desc = "File explorer" })

-- require("mini.files").setup {
-- 	options = { permanent_delete = false },
-- }

require("mini.statusline").setup {
	content = {
		active = function()
			local mode, mode_hl = MiniStatusline.section_mode { trunc_width = 75 }
			local git = MiniStatusline.section_git { trunc_width = 40 }
			local diff = MiniStatusline.section_diff { trunc_width = 75 }
			local diagnostics = MiniStatusline.section_diagnostics { trunc_width = 75 }
			local filename = MiniStatusline.section_filename { trunc_width = 999 }
			local fileinfo = MiniStatusline.section_fileinfo { trunc_width = 999 }

			return MiniStatusline.combine_groups {
				{ hl = mode_hl, strings = { mode } },
				{ hl = "MiniStatuslineDevinfo", strings = { git, diff, diagnostics } },
				"%<", -- Mark general truncate point
				{ hl = "MiniStatuslineFilename", strings = { filename } },
				"%=", -- End left alignment
				{ hl = "MiniStatuslineFileinfo", strings = { fileinfo } },
				{ hl = mode_hl, strings = { "%l:%L" } },
			}
		end,
	},
}

require("mini.hipatterns").setup {
	highlighters = {
		fixme = { pattern = "%f[%w]()FIXME()%f[%W]", group = "DiagnosticError" },
		hack = { pattern = "%f[%w]()HACK()%f[%W]", group = "DiagnosticHint" },
		todo = { pattern = "%f[%w]()TODO()%f[%W]", group = "DiagnosticInfo" },
		note = { pattern = "%f[%w]()NOTE()%f[%W]", group = "DiagnosticWarn" },
		done = { pattern = "%f[%w]()DONE()%f[%W]", group = "SpecialChar" },
		hex_color = require("mini.hipatterns").gen_highlighter.hex_color(),
	},
}
