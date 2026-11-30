return {
  'nvim-telescope/telescope.nvim',
  branch = "master",
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-telescope/telescope-ui-select.nvim',
    { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' }
  },
  config = function()
    -- We can put paths to ignore here
    local ignore_patterns = { 'deps/' }
    if require('config.os').iswin32 then
      for i, pattern in pairs(ignore_patterns) do
        ignore_patterns[i] = pattern:gsub("/", "\\")
      end
    end

    local rg_globs = {
      "--glob=!**/.git/*",
      "--glob=!**/.idea/*",
      "--glob=!**/.vscode/*",
      "--glob=!**/build/*",
      "--glob=!**/dist/*",
      "--glob=!**/.oh-my-zsh/*",
      "--glob=!**/.tmux/*",
      "--glob=!*.{asset,meta,unity,xsd,uxml,dll,xml,inputactions,ttf,data,png,bytes}",
    }

    require('telescope').setup {
      defaults = vim.tbl_deep_extend(
        "force",
        require("telescope.themes").get_ivy(),
        {
          path_display = { shorten = 3 },
          file_ignore_patterns = ignore_patterns,
          vimgrep_arguments = {
            "rg",
            "--follow",
            "--hidden",
            "--no-heading",
            "--with-filename",
            "--line-number",
            "--column",
            "--smart-case",
            table.unpack(rg_globs),
          }
        }
      ),
      pickers = {
        find_files = {
          find_command = {
            "fd",
            "--type", "f",
            "--strip-cwd-prefix",
            "--hidden",
            "--follow",
            "--exclude", ".git",
            "--exclude", "*.meta" -- Unity
          }
        }
      },
      extensions = {
        fzf = {
          fuzzy = true,
          override_generic_sorter = true,
          override_file_sorter = true,
          case_mode = 'smart_case'
        },
        ["ui-select"] = {
          require('telescope.themes').get_dropdown(),
        }
      }
    }

    require('telescope').load_extension('fzf')
    require('telescope').load_extension("ui-select")
    local builtin = require("telescope.builtin")

    vim.keymap.set("n", "<leader>fd", function()
      local cmd =
      "{ git diff --name-only $(git merge-base main HEAD); git ls-files --others --exclude-standard; } | sort -u"
      require('telescope.builtin').git_files({
        git_command = { "bash", "-c", cmd },
        prompt_title = "Changed files"
      })
    end, { desc = "[F]ind [D]iff" })
    vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "[F]ind [H]elp" })
    vim.keymap.set("n", "<leader>fo", builtin.oldfiles, { desc = "[F]ind [O]ldfiles" })
    vim.keymap.set("n", "<leader>ff", function()
      builtin.find_files { path_display = { "truncate" } }
    end, { desc = "[F]ind [F]iles" })
    vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "[F]ind [G]rep" })
    vim.keymap.set("n", "<leader>fc", function()
      builtin.find_files { cwd = vim.fn.stdpath('config') }
    end, { desc = "[F]ind [C]onfig" })
    vim.keymap.set("n", "<leader>fnd", function()
      builtin.find_files { cwd = vim.fs.joinpath(vim.fn.stdpath('data'), 'lazy') }
    end, { desc = "[F]ind [N]eovim [D]ata" })
  end
}
