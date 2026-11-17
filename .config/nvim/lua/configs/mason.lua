-- Mason package names, covering the servers in configs.lspconfig and tools in configs.conform.
-- Mason selects the platform-specific installers; Node/npm and Python/pip/venv must be available.
return {
  ensure_installed = {
    -- Language servers
    "lua-language-server",
    "html-lsp",
    "css-lsp",
    "basedpyright",
    "typescript-language-server",
    "eslint-lsp",
    "astro-language-server",
    "clangd",
    { "zls", version = "0.16.0" }, -- Keep in sync with the separately installed Zig compiler.

    -- Formatters and linters
    "stylua",
    "black",
    "eslint_d",
  },
  run_on_start = true,
  auto_update = false,
}
