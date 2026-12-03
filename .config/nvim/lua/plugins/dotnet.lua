-- Loaded only for .NET work: C#/F#/Razor buffers, project files (.csproj/.sln(x)/.props are
-- filetype "xml", which is also where easy-dotnet's NuGet completion runs) or the :Dotnet command.
return {
  "GustavEikaas/easy-dotnet.nvim",
  dependencies = { "nvim-lua/plenary.nvim", "mfussenegger/nvim-dap", "folke/snacks.nvim" },
  ft = { "cs", "fsharp", "razor", "xml" },
  cmd = "Dotnet",
  opts = {},
}
