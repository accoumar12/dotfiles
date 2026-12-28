-- nvim-treesitter `main` branch: no more `configs` module. Parsers are installed
-- explicitly (needs the `tree-sitter` CLI) and highlighting is started per buffer.
local parsers = { "python", "cpp", "lua", "vim", "json", "toml" }

require("nvim-treesitter").setup {}
require("nvim-treesitter").install(parsers)

vim.api.nvim_create_autocmd("FileType", {
  pattern = parsers,
  callback = function()
    pcall(vim.treesitter.start)
  end,
})
