return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require('nvim-treesitter').setup {
        install_dir = vim.fn.stdpath('data') .. '/site',
      }

      require("nvim-treesitter").install({
        "cpp",
        "python",
        "bash",
        "dockerfile",
        "lua",
        "vim",
        "vimdoc",
        "query",
        "markdown",
        "markdown_inline",
        "zig",
        "c_sharp",
        "astro",
        "javascript",
        "typescript",
        "toml"
      })

      vim.api.nvim_create_autocmd('FileType', {
        pattern = { 'lua', 'python', 'javascript', 'typescript', 'markdown', 'toml', 'bash', 'astro', 'typescriptreact', 'tsx', 'c_sharp' },
        callback = function()
          vim.treesitter.start()
        end
      })
      -- auto_install = false,
      -- indent = {
      --   enable = true,
      --   disable = { "python" }
      -- },
      -- highlight = {
      --   enable = true,
      --   -- Disable for lage files
      --   disable = function(lang, buf)
      --     local max_filesize = 100 * 1024 -- 100 KB
      --     local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
      --     if ok and stats and stats.size > max_filesize then
      --       return true
      --     end
      --   end,
      --
      --   additional_vim_regex_highlighting = false,
      -- },
    end
  }
}
