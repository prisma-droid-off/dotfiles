return {

	{
		"neovim/nvim-lspconfig",
		---@class PluginLspOpts
		opts = {
			---@type lspconfig.options
			servers = {
				clangd = {
					mason = false,
				},
				vimls = {
					mason = false,
				},
			},
		},
	},
}
