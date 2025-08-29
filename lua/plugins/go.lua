return {
	-- {
	-- 	"ray-x/go.nvim",
	-- 	dependencies = { -- optional packages
	-- 		"ray-x/guihua.lua",
	-- 		"neovim/nvim-lspconfig",
	-- 		"nvim-treesitter/nvim-treesitter",
	-- 	},
	-- 	config = function()
	-- 		-- local capabilities =
	-- 		-- 	require("cmp_nvim_lsp").default_capabilities(vim.lsp.protocol.make_client_capabilities())
	-- 		require("go").setup({
	-- 			-- other setups ....
	-- 			lsp_cfg = {
	-- 				-- capabilities = capabilities,
	-- 				-- other setups
	-- 			},
	-- 		})
	-- 	end,
	-- 	ft = { "go", "gomod" },
	-- },
	{
		"olexsmir/gopher.nvim",
		ft = "go",
		-- branch = "develop"
		-- (optional) will update plugin's deps on every update
		build = function()
			vim.cmd.GoInstallDeps()
		end,
		---@type gopher.Config
		opts = {},
	},
}
