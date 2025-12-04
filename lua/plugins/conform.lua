return {
	"stevearc/conform.nvim",
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			python = { "black", "isort" },
			c = { "clang-format" },
			cpp = { "clang-format" },
		},
		vim.keymap.set({ "x", "n" }, "<leader>e", function()
			require("conform").format()
		end, opts),
	},
}
