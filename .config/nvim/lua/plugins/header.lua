return {
	{
		"MaximilianLloyd/ascii.nvim",

		dependencies = {
			"MunifTanjim/nui.nvim",
		},
	},

	{
		"MaximilianLloyd/ascii.nvim",
		dependencies = { "MunifTanjim/nui.nvim" },
	},
	{
		"nvimdev/dashboard-nvim",
		dependencies = { "MaximilianLloyd/ascii.nvim" },
		opts = function(_, opts)
			local ascii = require("ascii")
			local header = vim.deepcopy(ascii.art.text.neovim.sharp)

			-- Add 2 blank lines below the header before the center menu
			vim.list_extend(header, { "", "" })

			opts.config.header = header
		end,
	},

}
