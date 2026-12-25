-- clangd, the cpp parser, codelldb and <leader>ch (switch source/header) come from LazyVim's
-- lang.clangd extra (enabled in lazyvim.json). clangd needs a compile_commands.json in the project root.
return {
  {
    "neovim/nvim-lspconfig",
    init = function()
      -- Without a .clang-format, clangd would reformat the whole file to LLVM style on save.
      -- <leader>cf still formats by hand, <leader>uF turns format on save back on for the buffer.
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("cpp_autoformat", { clear = true }),
        pattern = { "c", "cpp" },
        callback = function(ev)
          if not vim.fs.root(ev.buf, { ".clang-format", "_clang-format" }) then
            vim.b[ev.buf].autoformat = false
          end
        end,
      })
    end,
  },
}
