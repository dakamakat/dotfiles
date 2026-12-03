-- Merged on top of easy-dotnet's Roslyn config (client name: easy_dotnet).
-- Let Neovim watch files and report changes to Roslyn (workspace/didChangeWatchedFiles)
-- instead of Roslyn's own in-process watcher. easy-dotnet only defaults this off on Linux
-- because of low inotify/fd limits; this machine has them raised
-- (/etc/sysctl.d/99-inotify.conf, ulimit -n 524288).
-- Install `inotify-tools` so Neovim uses inotifywait; without it it falls back to a slower
-- per-directory watcher.
---@type vim.lsp.Config
return {
  capabilities = {
    workspace = {
      didChangeWatchedFiles = {
        dynamicRegistration = true,
      },
    },
  },
}
