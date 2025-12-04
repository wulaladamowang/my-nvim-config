local filename = vim.fn.expand("%:t")
filename = string.gsub(filename, "%..*", "") .. "."
return {
	{
		"iamcco/markdown-preview.nvim",
		cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
		ft = { "markdown" },
		build = function()
			vim.fn["mkdp#util#install"]()
		end,
	},
	{
		"MeanderingProgrammer/render-markdown.nvim",
		fg = { "markdown", "Avante" },
		--dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons", "nvim-mini/mini.nvim" }, -- if you use the mini.nvim suite
		dependencies = { "nvim-tree/nvim-web-devicons", "nvim-mini/mini.nvim" }, -- if you use the mini.nvim suite
		config = function()
			require("render-markdown").setup({
				completions = { blink = { enabled = true } },
			})
			vim.api.nvim_create_autocmd("FileType", {
				pattern = "markdown",
				callback = function()
					vim.treesitter.start(0, "markdown")
				end,
			})
		end,
	},
	{
		"HakonHarnes/img-clip.nvim",
		event = "VeryLazy",
		opts = {
            default = {
                dir_path = filename .. "assets",
                insert_mode_after_paste = false,
            },
            filetypes = {
                markdown = {
                    url_encode_path = true,
                    template = "![$FILE_NAME_NO_EXT]($FILE_PATH)",
                    download_images = false,
                },
            },
		},
		keys = {
			-- suggested keymap
			{ "<leader>p", "<cmd>PasteImage<cr>", desc = "Paste image from system clipboard" },
		},
	},
}
