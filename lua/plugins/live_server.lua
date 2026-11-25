return {
	"barrettruth/live-server.nvim",
	cmd = { "LiveServerStart", "LiveServerStop", "LiveServerToggle" },
	config = function()
		-- Optional global setup before the plugin loads
		vim.g.live_server = {
			port = 8080, -- Choose your default port
			browser = true, -- Set to false if you don't want it to open a browser tab automatically
		}
	end,
}
