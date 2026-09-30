local M = {}

local function guard_output(callback)
	if type(callback) ~= "function" then return callback end

	return function(is_err, data)
		if type(data) ~= "string" then return end
		callback(is_err, data)
	end
end

function M.patch()
	local ok, runner = pcall(require, "flutter-tools.runners.job_runner")
	if not ok then return false end
	if runner._nvim_config_nil_output_guard then return true end

	-- plenary.job invokes output handlers once with nil while closing its pipes.
	-- flutter-tools passes that value to its line parser, which crashes before
	-- the normal runner shutdown can complete. Remove this when upstream guards it.
	local run = runner.run
	runner.run = function(self, opts, paths, args, cwd, on_run_data, ...)
		return run(self, opts, paths, args, cwd, guard_output(on_run_data), ...)
	end

	local attach = runner.attach
	runner.attach = function(self, paths, args, cwd, on_run_data, ...)
		return attach(self, paths, args, cwd, guard_output(on_run_data), ...)
	end

	runner._nvim_config_nil_output_guard = true
	return true
end

return M
