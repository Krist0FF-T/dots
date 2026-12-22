
local lsp_specs = {
    basedpyright = {
        settings = { basedpyright = { analysis = {
            typeCheckingMode = "basic"
        }}}
    },
    clangd = {},
    qmlls = {},
    astro = {},
    -- https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md#lua_ls
    lua_ls = {
        on_init = function(client)
            local path = client.workspace_folders[1].name
            if vim.loop.fs_stat(path..'/.luarc.json') or vim.loop.fs_stat(path..'/.luarc.jsonc') then
                return
            end
            client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
                runtime = { version = 'LuaJIT' },
                workspace = {
                    checkThirdParty = false,
                    library = { vim.env.VIMRUNTIME }
                }
            })
        end,
        settings = {
            Lua = {}
        }
    },
}

for name, opts in pairs(lsp_specs) do
    vim.lsp.enable(name)
    vim.lsp.config(name, opts)
end

