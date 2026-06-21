return {
    "mason-org/mason.nvim",
    config = function()
        require("mason").setup()

        require("mason-lspconfig").setup({
            ensure_installed = {
                "lua_ls",
                "vimls",
                "pyright",
                "clangd",
            },
        })
    end,

    dependencies = {
        "mason-org/mason-lspconfig.nvim",
    },
}
