return {
	{
		"nvim-mini/mini.nvim",
		version = false,
		config = function()
			require("mini.bracketed").setup()
			require("mini.comment").setup()
			require("mini.completion").setup()

			local gen_loader = require("mini.snippets").gen_loader
			require("mini.snippets").setup({
				snippets = {
					-- Load custom file with global snippets first (adjust for Windows)
					-- gen_loader.from_file("~/.config/nvim/snippets/global.json"),

					-- Load snippets based on current language by reading files from
					-- "snippets/" subdirectories from 'runtimepath' directories.
					gen_loader.from_lang(),
				},
			})

			require("mini.diff").setup({
				view = {
					style = "number",
					signs = { add = "+", change = "~", delete = "-" },
				},
			})
			-- require("mini.files").setup()
			require("mini.fuzzy").setup()
			require("mini.git").setup()
			require("mini.hipatterns").setup({
				highlighters = {
					-- Highlight standalone 'FIXME', 'HACK', 'TODO', 'NOTE'
					fixme = { pattern = "%f[%w]()FIXME()%f[%W]", group = "MiniHipatternsFixme" },
					hack = { pattern = "%f[%w]()HACK()%f[%W]", group = "MiniHipatternsHack" },
					todo = { pattern = "%f[%w]()TODO()%f[%W]", group = "MiniHipatternsTodo" },
					note = { pattern = "%f[%w]()NOTE()%f[%W]", group = "MiniHipatternsNote" },

					-- Highlight hex color strings (`#rrggbb`) using that color
					hex_color = require("mini.hipatterns").gen_highlighter.hex_color(),
				},
			})
			require("mini.icons").setup()
			vim.cmd([[lua MiniIcons.mock_nvim_web_devicons()]])
			require("mini.indentscope").setup()
			require("mini.notify").setup({
				config = function()
					vim.notify = require("mini.notify").make_notify()
				end,
			})
			require("mini.pairs").setup()
			require("mini.pick").setup()
			require("mini.sessions").setup()
			require("mini.starter").setup()

			function MyPathLine()
				-- local rest = " %m %r %w%=%y %l:%c "
				if vim.fn.expand("%:~:.") == "" or vim.bo.buftype ~= "" then
					return "%m" .. "%t" -- .. rest
				end
				return "%m" .. vim.fn.expand("%:~:.") -- .. rest
			end
			local statusline = require("mini.statusline")

			statusline.setup({
				use_icons = false,
				content = {
					active = function()
						local mode, mode_hl = statusline.section_mode({ trunc_width = 120 })
						local git = statusline.section_git({ trunc_width = 40 })
						local diff = statusline.section_diff({ trunc_width = 75 })
						local diagnostics = statusline.section_diagnostics({ trunc_width = 75 })
						local lsp = statusline.section_lsp({ trunc_width = 75 })
						local filename = MyPathLine()
						local fileinfo = statusline.section_fileinfo({ trunc_width = 120 })
						local location = statusline.section_location({ trunc_width = 75 })
						local search = statusline.section_searchcount({ trunc_width = 75 })

						return statusline.combine_groups({
							{ hl = mode_hl, strings = { mode } },
							{ hl = "MiniStatuslineDevinfo", strings = { git, diff, diagnostics, lsp } },
							"%<", -- Mark general truncate point
							{ hl = "MiniStatuslineFilename", strings = { filename } },
							"%=", -- End left alignment
							{ hl = "MiniStatuslineFileinfo", strings = { fileinfo } },
							{ hl = mode_hl, strings = { search, location } },
						})
					end,
				},
			})

			require("mini.tabline").setup()
			require("mini.trailspace").setup()

			vim.cmd([[au BufWrite * lua MiniTrailspace.trim_last_lines()]])

			require("mini.visits").setup()
		end,
	},
	{ "stevearc/oil.nvim", opts = {} },
}
