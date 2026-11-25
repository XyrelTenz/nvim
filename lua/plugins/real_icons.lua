return {
	{
		"Mirsmog/real-icons.nvim",
		lazy = false,
		build = ":RealIcons install",
		opts = {
			backend = "kitty",
			integrations = {
				nvim_tree = true,
				telescope = true,
				snacks_picker = true,
			},
		},
	},
}
