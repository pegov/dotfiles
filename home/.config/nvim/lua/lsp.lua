-- Create a group to ensure autocommands don't duplicate
local lsp_fmt_group = vim.api.nvim_create_augroup("LspFormatOnSave", { clear = true })

vim.api.nvim_create_autocmd("LspAttach", {
  group = lsp_fmt_group,
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)

    -- Only enable if the LSP server supports formatting
    if client and client:supports_method("textDocument/formatting") then
      vim.api.nvim_create_autocmd("BufWritePre", {
        buffer = args.buf,
        group = lsp_fmt_group,
        callback = function()
          vim.lsp.buf.format({
            bufnr = args.buf,
            id = client.id
          })
        end,
      })

      vim.api.nvim_create_autocmd("BufWritePre", {
        pattern = "*.go",
        callback = function()
          -- Sort and organize imports
          vim.lsp.buf.code_action({ context = { only = { "source.organizeImports" } }, apply = true })
          -- Format code
          vim.lsp.buf.format({ async = false })
        end,
      })
    end
  end,
})

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("my-lsp", { clear = true }),
  callback = function(event)
    local function errors_to_qflist()
      vim.diagnostic.setqflist({
        severity = vim.diagnostic.severity.ERROR,
      })

      local qf_list = vim.fn.getqflist()
      if not vim.tbl_isempty(qf_list) then
        vim.cmd("copen")  -- Open the quickfix window
        vim.cmd("cfirst") -- Jump to the first error (moves cursor to the error location)
        -- Optional: Also focus the quickfix window if you want to stay there
        -- vim.cmd("wincmd j")  -- Move focus to quickfix window (adjust j if needed)
      end
    end

    local function diagnostics_to_qflist()
      vim.diagnostic.setqflist({
        severity = { min = vim.diagnostic.severity.WARN },
      })

      local qf_list = vim.fn.getqflist()
      if not vim.tbl_isempty(qf_list) then
        vim.cmd("copen")  -- Open the quickfix window
        vim.cmd("cfirst") -- Jump to the first error (moves cursor to the error location)
        -- Optional: Also focus the quickfix window if you want to stay there
        -- vim.cmd("wincmd j")  -- Move focus to quickfix window (adjust j if needed)
      end
    end

    vim.keymap.set("n", "gqe", errors_to_qflist)
    vim.keymap.set("n", "gqw", diagnostics_to_qflist)

    vim.keymap.set("n", "gd", require("telescope.builtin").lsp_definitions)
    vim.keymap.set("n", "gr", require("telescope.builtin").lsp_references)
    vim.keymap.set("n", "gi", require("telescope.builtin").lsp_implementations)

    vim.keymap.set("n", "<leader>r", vim.lsp.buf.rename)
    vim.keymap.set({ "n", "x" }, "<leader>a", vim.lsp.buf.code_action)

    vim.keymap.set("n", "gD", vim.lsp.buf.declaration)
    vim.keymap.set("n", "gT", vim.lsp.buf.type_definition)
    vim.keymap.set("n", "gh", vim.lsp.buf.hover)
    vim.keymap.set("n", "gk", vim.lsp.buf.signature_help)

    local capabilities = vim.lsp.protocol.make_client_capabilities()
    capabilities = vim.tbl_deep_extend('force', capabilities, require('blink.cmp').get_lsp_capabilities({}, false))
    vim.lsp.config("*", {
      capabilities = capabilities,
    })
  end
})

vim.lsp.enable({ "lua_ls", "rust_analyzer", "clangd", "gopls", "ty" })
