-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.lsp.config("ty", {
  settings = {
    ty = {
      -- inlayHints = {
      --   variableTypes = false,
      --   callArgumentNames = false,
      -- },
      diagnosticMode = "workspace",
    },
  },
})

-- vim.g.lazyvim_cmp = "blink.cmp"

-- set to `true` to follow the main branch
-- you need to have a working rust toolchain to build the plugin
-- in this case.
-- vim.g.lazyvim_blink_main = true

-- vim.o.winborder = "double"

-- herdr forwards OSC 52 writes but never answers OSC 52 read queries, so the
-- stock osc52 provider hangs ~10s on every paste. Copy via OSC 52, paste from
-- nvim's own unnamed register. See herdrdev/herdr discussion #579.
if vim.env.HERDR_ENV == "1" then
  local osc52 = require("vim.ui.clipboard.osc52")
  local function internal_paste()
    return { vim.fn.getreg('"', 1, true), vim.fn.getregtype('"') }
  end
  vim.g.clipboard = {
    name = "osc52-copy-only",
    copy = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
    paste = { ["+"] = internal_paste, ["*"] = internal_paste },
  }
  vim.opt.clipboard = "unnamedplus"
end

if vim.g.neovide or vim.env.SSH_CONNECTION or vim.env.SSH_TTY then
  -- vim.o.guifont = "DejaVuSansM Nerd Font Mono,DejaVuSansMono Nerd Font Mono:h11"
  vim.o.guifont = "DejaVuSansM Nerd Font,DejaVuSansMono Nerd Font:h11"
end
