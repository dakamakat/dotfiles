return {
  {
    "mason-org/mason.nvim",
    opts = {
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
      -- Roslyn is not installed through Mason: easy-dotnet uses the `roslyn-language-server`
      -- dotnet global tool. Update it with `dotnet-easydotnet roslyn update`.
    },
  },
}
