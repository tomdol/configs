return {
	{
		"LazyVim/LazyVim",
		opts = {
			colorscheme = "tokyonight",
		},
	},
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("tokyonight").setup({
				style = "moon",
				cache = false,
				on_colors = function(colors)
					colors.bg = "#212121"
					colors.bg_dark = "#1e2025"
					colors.bg_dark1 = "#191B20"
					colors.bg_highlight = "#2C2C38"
				end,
			})
		end,
	},
	{
		"rhysd/vim-llvm",
	},
	{
		"neovim/nvim-lspconfig",
	},
	{
		"numToStr/FTerm.nvim",
		keys = {
			{
				"<A-i>",
				function()
					require("FTerm").toggle()
				end,
				mode = { "n", "t" },
				desc = "Toggle FTerm",
			},
		},
		config = function()
			require("FTerm").setup({
				border = "rounded",
				dimensions = {
					height = 0.9,
					width = 0.9,
				},
				blend = 10,
			})
		end,
	},
	{
		"nvim-lualine/lualine.nvim",
		config = function()
			require("lualine").setup({
				sections = {
					lualine_x = {
						{
							require("lazy.status").updates,
							cond = require("lazy.status").has_updates,
							color = { fg = "#ff9e64" }, -- Optional: highlights the icon in orange
						},
						"encoding",
						"fileformat",
						"filetype",
					},
				},
			})
		end,
	},
	{
		"luukvbaal/statuscol.nvim",
		config = function()
			local function lnum_both(args)
				return string.format("%3d %2d", args.lnum, args.relnum)
			end
			require("statuscol").setup({
				segments = {
					{ text = { lnum_both, " " } },
				},
			})
		end,
	},
}
