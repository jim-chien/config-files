return {
  { -- Autoformat
    'stevearc/conform.nvim',
    event = { 'BufWritePre' },
    cmd = { 'ConformInfo' },
    keys = {
      {
        '<leader>lf',
        function()
          require('conform').format { async = true }
        end,
        mode = '',
        desc = '[F]ormat buffer',
      },
    },
    opts = {
      notify_on_error = true,
      format_on_save = function(bufnr)
        -- Disable "format_on_save lsp_fallback" for languages that don't
        -- have a well standardized coding style. You can add additional
        -- languages here or re-enable it for the disabled ones.
        local disable_filetypes = { c = true, cpp = true }
        if disable_filetypes[vim.bo[bufnr].filetype] then
          return nil
        else
          return {
            timeout_ms = 1000,
          }
        end
      end,
      formatters_by_ft = {
        lua = { 'stylua' },
        -- Conform can also run multiple formatters sequentially
        -- python = { "isort", "black" },
        --
        -- You can use 'stop_after_first' to run the first available formatter from the list
        -- oxfmt only runs when the project has an oxfmt config (see formatters.oxfmt);
        -- otherwise conform falls through to prettier.
        javascript = { 'oxfmt', 'prettierd', 'prettier', stop_after_first = true },
        typescript = { 'oxfmt', 'prettierd', 'prettier', stop_after_first = true },
        javascriptreact = { 'oxfmt', 'prettierd', 'prettier', stop_after_first = true },
        typescriptreact = { 'oxfmt', 'prettierd', 'prettier', stop_after_first = true },
      },
      formatters = {
        oxfmt = {
          -- oxfmt resolves its config from the process cwd (walking upward), not from
          -- --stdin-filepath, so run it from the directory holding the project config.
          -- The project's node_modules/.bin/oxfmt is preferred over Mason's (conform default).
          cwd = function(self, ctx)
            return require('conform.util').root_file { '.oxfmtrc.json', '.oxfmtrc.jsonc', 'oxfmt.config.ts' }(self, ctx)
          end,
          -- Without a project config, skip oxfmt so prettier handles the file.
          require_cwd = true,
        },
      },
    },
  },
}
-- vim: ts=2 sts=2 sw=2 et
