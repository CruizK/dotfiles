return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      'stevearc/conform.nvim',
      'williamboman/mason.nvim',
      'williamboman/mason-lspconfig.nvim',
      'Hoffs/omnisharp-extended-lsp.nvim',
      'saghen/blink.cmp',
      {
        "folke/lazydev.nvim",
        ft = "lua", -- only load on lua files
        opts = {
          library = {
            -- See the configuration section for more details
            -- Load luvit types when the `vim.uv` word is found
            { path = "${3rd}/luv/library", words = { "vim%.uv" } },
          },
        },
      },
    },
    config = function()
      require("mason").setup()
      require("mason-lspconfig").setup {
        ensure_installed = {
          "lua_ls",
          "ty",
          "ts_ls"
        },
        automatic_enable = {
          -- still installed via mason; keep it from starting alongside ty
          exclude = { "pyright" },
        },
      }
      local capabilities = require('blink.cmp').get_lsp_capabilities()
      vim.g.zig_fmt_parse_errors = 0
      vim.g.zig_fmt_autosave = 0
      vim.lsp.config("zls", {
        capabilities = capabilities,
        settings = {
          zls = {
            enable_build_on_save = true,
            build_on_save_step = "check"
          }
        }
      })

      vim.lsp.enable('roslyn_ls')

      require('conform').setup({
        formatters_by_ft = {
          cs = { "csharpier" }
        },
        format_after_save = {
          lsp_format = "fallback",
        },
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
        callback = require("config.plugins.lsp").on_attach
      })
    end
  }
}
