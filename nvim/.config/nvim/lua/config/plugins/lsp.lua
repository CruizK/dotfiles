local M = {}

--- @param capabilities lsp.ClientCapabilities
M.omnisharp_setup = function(capabilities)
  local omnisharp_bin = "C:\\omnisharp\\OmniSharp.exe"
  local pid = vim.fn.getpid()
  vim.lsp.config("omnisharp", {
    cmd = {
      omnisharp_bin,
      "--languageserver",
      "--hostPID",
      tostring(pid)
    },
    capabilities = capabilities,
    settings = {
      FormattingOptions = {
        EnableEditorConfigSupport = true,
        OrganizeImports = true
      },
      Sdk = {
        IncludePrereleases = true
      },
      RoslynExtensionsOptions = {
        EnableAnalyzersSupport = true
      }
    }
  })
end

--- @param args vim.api.keyset.create_autocmd.callback_args
M.on_attach = function(args)
  local client = vim.lsp.get_client_by_id(args.data.client_id)
  if not client then return end
  local map = function(keys, func, desc)
    vim.keymap.set('n', keys, func, { buffer = args.buf, desc = "LSP: " .. desc })
  end


  if client.name == "omnisharp" then
    local omni_ext = require("omnisharp_extended")
    map('gd', omni_ext.lsp_definition, "[G]oto [D]efinition")
    map('gr', omni_ext.lsp_references, "[G]oto [R]references")
    map('gi', omni_ext.lsp_implementation, "[G]oto [I]mplementation")
  else
    map('gd', vim.lsp.buf.definition, "[G]oto [D]efinition")
    map('gr', vim.lsp.buf.references, "[G]oto [R]references")
    map('gi', vim.lsp.buf.implementation, "[G]oto [I]mplementation")
  end
  map('vrn', vim.lsp.buf.rename, "[v] [R]e [N]ame")
  map('vca', vim.lsp.buf.code_action, "[v] [C]ode [A]ction")
  map('<leader>sd', vim.diagnostic.open_float, "[Show] [Diagnostics]")
  map('K', vim.lsp.buf.hover, "Hover")

  -- This will highlight all instances of a symbol when you keep your cursor
  -- there for an extended preiod of time & then clear on move
  if client.server_capabilities.documentHighlightProvider then
    vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
      buffer = args.buf,
      callback = vim.lsp.buf.document_highlight
    })
    vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
      buffer = args.buf,
      callback = vim.lsp.buf.clear_references
    })
  end

  -- Setup auto format on save
  if client:supports_method('textDocument/formatting', nil) then
    -- We don't setup format on save for windows since it lags lol
    if not require('config.os').iswin32 then
      vim.api.nvim_create_autocmd('BufWritePre', {
        buffer = args.buf,
        callback = function()
          vim.lsp.buf.format({ bufnr = args.buf, id = client.id })
        end
      })
    end
  end
end

return M
