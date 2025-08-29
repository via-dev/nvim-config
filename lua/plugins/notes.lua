return {
	{
		"chomosuke/typst-preview.nvim",
		ft = "typst",
		version = "1.*",
		opts = {}, -- lazy.nvim will implicitly calls `setup {}`
	},
	{
		"folke/zen-mode.nvim",
		ft = { "org", "markdown", "asciidoc" },
		opts = {},
	},
	{ "vimwiki/vimwiki", opts = {} },
}
