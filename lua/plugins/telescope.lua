return {
	"nvim-telescope/telescope.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{
			"nvim-telescope/telescope-fzf-native.nvim",
			build = "make",
		},
		{
			"nvim-telescope/telescope-live-grep-args.nvim",
			-- This will not install any breaking changes.
			-- For major updates, this must be adjusted manually.
			version = "^1.0.0",
		},
	},
	keys = {
		{ "<leader>?", "<cmd>lua require('telescope.builtin').oldfiles()<cr>" },
		{ "<leader><space>", "<cmd>lua require('telescope.builtin').buffers({ sort_mru = true })<cr>" },
		{
			"<leader>/",
			function()
				-- You can pass additional configuration to telescope to change theme, layout, etc.
				require("telescope.builtin").current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
					winblend = 10,
					previewer = false,
				}))
			end,
		},
		{ "<leader>ff", "<cmd>lua require('telescope.builtin').find_files()<cr>" },
		{ "<leader>fg", "<cmd>lua require('telescope').extensions.live_grep_args.live_grep_args()<cr>" },
		{ "<leader>fh", "<cmd>lua require('telescope.builtin').help_tags()<cr>" },
		{ "<leader>fp", "<cmd>lua require('telescope.builtin').builtin()<cr>" },
		{ "<leader>fm", "<cmd>lua require('telescope.builtin').marks()<cr>" },
		{ "<leader>qf", "<cmd>lua require('telescope.builtin').quickfix()<cr>" },
		{ "<leader>km", "<cmd>lua require('telescope.builtin').keymaps()<cr>" },
		{ "<c-p>", "<cmd>lua require('telescope.builtin').commands()<cr>" },
	},
	config = function()
		require("telescope").setup({
			defaults = {
				dynamic_preview_title = true,
				path_display = { "shorten" },
			},
			extensions = {
				fzf = {
					fuzzy = true, -- false will only do exact matching
					override_generic_sorter = true, -- override the generic sorter
					override_file_sorter = true, -- override the file sorter
					case_mode = "smart_case", -- or "ignore_case" or "respect_case"
					-- the default case_mode is "smart_case"
				},
			},
		})
        require("telescope").load_extension("live_grep_args")
		require('telescope').load_extension('fzf')
	end,
}
