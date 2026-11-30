local M = {}

local fs = vim.fs

local overseer = require('overseer')

--- @param search overseer.SearchParams
--- @returns boolean
M.in_nx_proj = function(search)
  return fs.root(search.dir, { 'nx.json' }) ~= nil
end

M.nx_commands = function()
  --- @type overseer.TemplateProvider
  local nx_template = {
    name = "NX Template",
    generator = function(search, cb)
      --- Pull the available targets for a project using the given cmd.
      --- @param project string
      --- @return string[]
      -- local function get_targets(project)
      --   local obj = vim.system({
      --     'sh',
      --     '-c',
      --     ('nx show project %s --json | jq -r \'.targets | keys[]\''):format(vim.fn.shellescape(project)),
      --   }, { text = true }):wait()
      --
      --   if obj.code ~= 0 or not obj.stdout then
      --     return {}
      --   end
      --
      --   return vim.tbl_filter(function(t)
      --     return t ~= ''
      --   end, vim.split(obj.stdout, '\n', { trimempty = true }))
      -- end
      local open_file_path = vim.api.nvim_buf_get_name(0)

      local root_project = fs.root(open_file_path, { 'project.json' })
      if root_project == nil then
        vim.print("Root not found: " .. search.dir)
        cb({})
        return
      end

      local file_path = fs.joinpath(root_project, "project.json")
      local file = io.open(file_path, "r")
      if not file then return end
      local contents = file:read('*a')
      file:close()
      local decoded_contents = vim.json.decode(contents)
      local project = decoded_contents["name"]
      local write_targets = {
        'lint',
        'format'
      }
      local lint_targets = {
        'lint',
        'format',
        'test',
        'build',
        'check-dependencies'
      }

      local tasks = {}
      table.insert(tasks, {
        name = "Lint & Format" .. project,
        builder = function(params)
          return {
            cmd = {
              'pnpm',
              'nx',
              'run-many',
              '--targets=' .. table.concat(write_targets, ','),
              '--projects=' .. project,
              '--configuration=write',
              '--no-tui'
            }
          }
        end
      })
      cb(tasks)
      -- return nil
      --
      -- local cmd = {
      --   'sh',
      --   '-c',
      --   ('nx show project %s --json | jq -r \'.targets | keys[]\''):format(vim.fn.shellescape(project)),
      -- }
      --
      -- vim.system(cmd, { text = true }, function(obj)
      --   local stdout = obj.stdout or ''
      --   local tasks = {}
      --   local projects = vim.tbl_filter(function(p)
      --     return p ~= ''
      --   end, vim.split(stdout, '\n', { trimempty = true }))
      -- end)
      --
      -- vim.system({ 'nx', 'show', 'projects' }, { text = true }, function(obj)
      --   local stdout = obj.stdout or ''
      --   local tasks = {}
      --   local projects = vim.tbl_filter(function(p)
      --     return p ~= ''
      --   end, vim.split(stdout, '\n', { trimempty = true }))
      --
      --   for _, project in ipairs(projects) do
      --     table.insert(tasks, {
      --       name = "Run " .. project,
      --       -- params are resolved lazily (only when this task is selected),
      --       -- so we don't shell out for every project up front
      --       params = function()
      --         local targets = get_targets(project)
      --         return {
      --           target = {
      --             type = "enum",
      --             desc = "NX target to run",
      --             choices = targets,
      --           },
      --         }
      --       end,
      --       -- the actual cmd run uses the selected param
      --       builder = function(params)
      --         return {
      --           cmd = {
      --             'pnpm',
      --             'nx',
      --             'run',
      --             project .. ':' .. params.target,
      --             '--no-tui',
      --           },
      --           components = { "default" }
      --         }
      --       end
      --     })
      --   end
      --   vim.schedule(function()
      --     cb(tasks)
      --   end)
      -- end)
    end,
    condition = { callback = M.in_nx_proj },
  }

  return nx_template
end

return M
