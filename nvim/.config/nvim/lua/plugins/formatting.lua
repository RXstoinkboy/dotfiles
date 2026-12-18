local web = {
  "javascript",
  "javascriptreact",
  "typescript",
  "typescriptreact",
  "json",
  "jsonc",
  "css",
  "scss",
  "markdown",
  "yaml",
}

return {
  -- text-app formats with prettier (.prettierrc.json); the oxc extra adds oxfmt, which ignores that config.
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      for _, ft in ipairs(web) do
        opts.formatters_by_ft[ft] = { "prettier" }
      end
    end,
  },

  -- Apply oxlint autofixes before conform formats. Registered non-primary so it runs alongside conform,
  -- respects the autoformat toggle, and shows up in :LazyFormatInfo.
  {
    "neovim/nvim-lspconfig",
    init = function()
      local kind = "source.fixAll.oxc"

      LazyVim.on_very_lazy(function()
        LazyVim.format.register({
          name = "oxlint fixAll",
          priority = 200,
          primary = false,
          sources = function(buf)
            local clients = vim.lsp.get_clients({ bufnr = buf, name = "oxlint" })
            return vim.tbl_map(function(client)
              return client.name
            end, clients)
          end,
          format = function(buf)
            for _, client in ipairs(vim.lsp.get_clients({ bufnr = buf, name = "oxlint" })) do
              local last = vim.api.nvim_buf_line_count(buf)
              local params = vim.lsp.util.make_range_params(0, client.offset_encoding)
              params.range = { start = { line = 0, character = 0 }, ["end"] = { line = last, character = 0 } }
              params.context = { only = { kind }, diagnostics = {} }
              local res = client:request_sync("textDocument/codeAction", params, 1000, buf)
              for _, action in ipairs(res and res.result or {}) do
                if action.edit then
                  vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
                end
              end
            end
          end,
        })
      end)
    end,
  },
}
