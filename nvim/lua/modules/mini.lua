-- Mini (kept for ai, operators, pairs, surround, files — no good replacements)
require("mini.ai").setup()
require("mini.operators").setup()
require("mini.pairs").setup()
require("mini.surround").setup()
require("mini.deps").setup()
require("mini.files").setup({
	mappings = { go_in_plus = "<CR>" },
})
vim.api.nvim_create_autocmd("User", {
	pattern = "MiniFilesBufferCreate",
	callback = function(args)
		vim.keymap.set("n", "l", function()
			require("mini.files").go_in({ close_on_file = true })
		end, { buffer = args.data.buf_id })
	end,
})
