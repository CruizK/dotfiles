return {
  'stevearc/overseer.nvim',
  opts = {},
  config = function()
    local overseer = require('overseer')
    overseer.setup({
      templates = {}
    })

    local nx_overseer_config = require('config.plugins.overseer_nx')
    --- Only setup for wsl
    if require('config.os').iswsl then
      local overseer_config = require('config.plugins.overseer')
      overseer.register_template(
        overseer_config.dbt_tasks()
      )
      overseer.register_template(
        overseer_config.pdm_tasks()
      )
      overseer.register_template(
        overseer_config.zig_tasks()
      )
    end
    overseer.register_template(
      nx_overseer_config.nx_commands()
    )

    vim.keymap.set('n', '<leader>osr', '<cmd>OverseerRun<CR>')
    vim.keymap.set('n', '<leader>ost', '<cmd>OverseerToggle<CR>')
  end
}
