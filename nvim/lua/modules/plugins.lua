-- Which-key
require("which-key").setup()

-- Indent guides
require("ibl").setup({
	indent = { char = "│" },
	scope = { enabled = true },
})

-- Undotree
require("undotree").setup()

-- Fuzzy finder
require("fzf-lua").setup()
