function get_local_path(plugin_name)
  return 'file://' .. vim.fn.expand('~/.local/share/nvim-plugins/' .. plugin_name)
end

local hooks = function(ev)
  local name, kind = ev.data.spec.name, ev.data.kind
  if name == 'telescope-fzf-native.nvim' and (kind == 'install' or kind == 'update') then
    vim.system({ 'make' }, { cwd = ev.data.path }):wait()
  end
end
vim.api.nvim_create_autocmd('PackChanged', { callback = hooks })

local plugins = {
  { src = get_local_path("dracula.nvim"),              version = "ae752c13e95fb7c5f58da4b5123cb804ea7568ee" },
  { src = get_local_path("lualine.nvim"),              version = "221ce6b2d999187044529f49da6554a92f740a96" },
  { src = get_local_path("plenary.nvim"),              version = "74b06c6c75e4eeb3108ec01852001636d85a932b" },
  { src = get_local_path("telescope.nvim"),            version = "7d324792b7943e4aa16ad007212e6acc6f9fe335" },
  { src = get_local_path("telescope-fzf-native.nvim"), version = "b25b749b9db64d375d782094e2b9dce53ad53a40" },
  { src = get_local_path("oil.nvim"),                  version = "b73018b75affd13fa38e2fc94ef753b465f770d7" },
  { src = get_local_path("nvim-web-devicons"),         version = "dfbfaa967a6f7ec50789bead7ef87e336c1fa63c" },
  { src = get_local_path("vim-fugitive"),              version = "3b753cf8c6a4dcde6edee8827d464ba9b8c4a6f0" },
  { src = get_local_path("gitsigns.nvim"),             version = "dd3f588bacbeb041be6facf1742e42097f62165d" },
  { src = get_local_path("fidget.nvim"),               version = "82404b196e73a00b1727a91903beef5ddc319d22" },
  { src = get_local_path("conform.nvim"),              version = "18aeab3d63d350dcf44d64c462cc489a3412af40" },
  { src = get_local_path("nvim-scrollbar"),            version = "f8e87b96cd6362ef8579be456afee3b38fd7e2a8" },
  { src = get_local_path("indent-blankline.nvim"),     version = "d28a3f70721c79e3c5f6693057ae929f3d9c0a03" },
  { src = get_local_path("LuaSnip"),                   version = "4ae8f317f67ad369f667ff3d7358d437f95dfd98" },
  { src = get_local_path("blink.cmp"),                 version = "78336bc89ee5365633bcf754d93df01678b5c08f" },
  { src = get_local_path("compile-mode.nvim"),         version = "dd3e952076a33faba0a55b04b2b73945832c0527" },
  { src = get_local_path("mini.align"),                version = "a7cd9465ac72c65d726f8fdc8b71ceb63ce8c0fd" },
}

vim.pack.add(plugins)
