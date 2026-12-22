if vim.env.SSH_TTY then
  local osc52 = require('vim.ui.clipboard.osc52')

  -- Custom wrapper to copy to both OSC52 and local Neovim registers
  local function sync_copy(reg)
    local native_osc_copy = osc52.copy(reg)
    return function(lines, regtype)
      -- 1. Populate Neovim's internal register so it is instantly available
      vim.fn.setreg(reg, table.concat(lines, '\n'), regtype)
      -- 2. Pass it to your local desktop via OSC52 escape codes
      native_osc_copy(lines, regtype)
    end
  end

  -- Fallback paste strategy using the unnamed register
  local function fallback_paste()
    return function()
      return { vim.split(vim.fn.getreg('"'), '\n'), vim.fn.getregtype('"') }
    end
  end

  vim.g.clipboard = {
    name = 'OSC52-SSH-Sync',
    copy = {
      ['+'] = sync_copy('+'),
      ['*'] = sync_copy('*'),
    },
    paste = {
      ['+'] = fallback_paste(),
      ['*'] = fallback_paste(),
    },
  }
end

-- Ensure clipboard operations map directly to your configurations
vim.opt.clipboard = 'unnamedplus'
