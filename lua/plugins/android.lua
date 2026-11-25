return {
  "iamironz/android-nvim-plugin",
  lazy = false,
  config = function()
    -- Default <leader>a* maps clash with Amper mappings, so use <leader>A* instead
    require("android").setup({
      keymaps = { enabled = false },
    })

    local function map(lhs, plug, desc)
      vim.keymap.set("n", lhs, "<Plug>(" .. plug .. ")", { remap = true, silent = true, desc = desc })
    end

    map("<leader>Am", "AndroidMenu", "Android: Menu")
    map("<leader>At", "AndroidTargets", "Android: Targets")
    map("<leader>Ao", "AndroidTools", "Android: Tools")
    map("<leader>Aa", "AndroidActions", "Android: Actions")
    map("<leader>Ab", "AndroidBuild", "Android: Build & Deploy")
    map("<leader>Ar", "AndroidRun", "Android: Run")
    map("<leader>As", "AndroidRunStop", "Android: Stop Run")
    map("<leader>Al", "AndroidLogcat", "Android: Logcat")
    map("<leader>AB", "AndroidBuildPrompt", "Android: Build (prompt)")
    map("<leader>Ak", "AndroidBuildAssemble", "Android: Assemble only")
    map("<leader>Ag", "AndroidGradleTasks", "Android: Gradle tasks")
    map("<leader>Ai", "AndroidIOSBuild", "Android: iOS build")
    map("<leader>AI", "AndroidIOSDeploy", "Android: iOS deploy")
  end,
}
