local M = {}

local github = 'https://github.com/'
local specs = {
  github .. 'tpope/vim-commentary',
  github .. 'tpope/vim-fugitive',
  github .. 'tpope/vim-rhubarb',
  github .. 'airblade/vim-gitgutter',
  github .. 'editorconfig/editorconfig-vim',
  github .. 'jiangmiao/auto-pairs',
  github .. 'Valloric/YouCompleteMe',
  github .. 'michaeljsmith/vim-indent-object',
  github .. 'vim-airline/vim-airline',
  github .. 'vim-airline/vim-airline-themes',
  github .. 'kien/ctrlp.vim',
  github .. 'neomake/neomake',
  github .. 'majutsushi/tagbar',
  github .. 'gregsexton/MatchTag',
  github .. 'jamessan/vim-gnupg',
  github .. 'tpope/vim-rails',
  github .. 'rust-lang/rust.vim',
  github .. 'cespare/vim-toml',
  github .. 'vim-scripts/indentpython.vim',
  github .. 'nvie/vim-flake8',
  { src = github .. 'psf/black', version = 'main' },
  github .. 'fatih/vim-go',
  github .. 'jjo/vim-cue',
  github .. 'davidhalter/jedi-vim',
  github .. 'jvirtanen/vim-hcl',
  github .. 'hashivim/vim-terraform',
  github .. 'digitaltoad/vim-jade',
  github .. 'groenewege/vim-less',
  github .. 'PotatoesMaster/i3-vim-syntax',
  github .. 'tpope/vim-haml',
  github .. 'adimit/prolog.vim',
  github .. 'sudar/vim-arduino-syntax',
  github .. 'Matt-Deacalion/vim-systemd-syntax',
  github .. 'mustache/vim-mustache-handlebars',
  github .. 'plasticboy/vim-markdown',
  github .. 'tfnico/vim-gradle',
  github .. 'peterhoeg/vim-qml',
  github .. 'dag/vim-fish',
  github .. 'tomasr/molokai',
  github .. 'altercation/vim-colors-solarized',
  github .. 'morhetz/gruvbox',
  github .. 'github/copilot.vim',
  github .. 'nickjvandyke/opencode.nvim',
  github .. 'folke/snacks.nvim',
}

function M.setup()
  -- vim.pack has no vim-plug-style `do` option; run those hooks on changes.
  local group = vim.api.nvim_create_augroup('NativePluginHooks', { clear = true })
  vim.api.nvim_create_autocmd('PackChanged', {
    group = group,
    callback = function(event)
      local data = event.data
      if data.kind ~= 'install' and data.kind ~= 'update' then
        return
      end

      if data.spec.name == 'YouCompleteMe' then
        local result = vim.system({ './install.py' }, { cwd = data.path, text = true }):wait()
        if result.code ~= 0 then
          vim.notify(
            ('YouCompleteMe build failed (exit %d):\n%s\n%s'):format(
              result.code, result.stdout or '', result.stderr or ''
            ),
            vim.log.levels.ERROR
          )
        end
      elseif data.spec.name == 'vim-go' then
        -- The command is provided by the plugin, so load it before running it.
        vim.cmd.packadd('vim-go')
        vim.cmd.GoInstallBinaries()
      end
    end,
  })

  vim.pack.add(specs, { load = true })

  -- Recommended/example keymaps
  vim.keymap.set({ "n", "x" }, "<C-a>",   function() require("opencode").ask("@this: ") end,                    { desc = "Ask OpenCode…" })
  vim.keymap.set({ "n", "x" }, "<C-x>",   function() require("opencode").select() end,                          { desc = "Select OpenCode…" })
  vim.keymap.set({ "n", "x" }, "go",      function() return require("opencode").operator("@this") end,         { desc = "Send range to OpenCode", expr = true })
  vim.keymap.set({ "n" },      "goo",     function() return require("opencode").operator("@this") .. "_" end,  { desc = "Send line to OpenCode", expr = true })
end

return M
