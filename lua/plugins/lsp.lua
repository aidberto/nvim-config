-- ~/.config/nvim/lua/plugins/lsp.lua
return {
  {
    "neovim/nvim-lspconfig",
    config = function()
      local lspconfig = require("lspconfig")

      -- no cmp_nvim_lsp here (you're using blink.cmp, and nvim-cmp is disabled)
      lspconfig.clangd.setup({})
    end,
  },
}
