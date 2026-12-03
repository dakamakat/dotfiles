-- Format C# with csharpier (installed via Mason, or a local `dotnet tool` if the repo has one).
return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      cs = { "csharpier" },
    },
  },
}
