return {
  { -- Highlight, edit, and navigate code
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      local ensure = {
        'bash',
        'c',
        'diff',
        'html',
        'lua',
        'luadoc',
        'markdown',
        'markdown_inline',
        'query',
        'vim',
        'vimdoc',
      }
      require('nvim-treesitter').install(ensure)

      vim.api.nvim_create_autocmd('FileType', {
        callback = function(args)
          local lang = vim.treesitter.language.get_lang(args.match)
          if not lang or not vim.tbl_contains(require('nvim-treesitter').get_available(), lang) then
            return
          end

          local function start()
            if lang ~= 'diff' then
              vim.treesitter.start(args.buf)
            end
            if lang == 'ruby' then
              vim.bo[args.buf].syntax = 'on'
            else
              vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end
          end

          if vim.tbl_contains(require('nvim-treesitter').get_installed(), lang) then
            start()
          else
            require('nvim-treesitter').install(lang):await(function(err)
              if not err then
                start()
              end
            end)
          end
        end,
      })
    end,
  },
}
