-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
  pattern = { "*.hl", "hypr*.conf" },
  command = "setfiletype hyprlang",
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "fish",
  callback = function()
    vim.lsp.start({
      name = "fish-lsp",
      cmd = { "fish-lsp", "start" },
      cmd_env = { fish_lsp_show_client_popups = false },
    })
  end,
})

local eslint_configs = {
  ".eslintrc",
  ".eslintrc.js",
  ".eslintrc.cjs",
  ".eslintrc.mjs",
  ".eslintrc.json",
  ".eslintrc.yaml",
  ".eslintrc.yml",
  "eslint.config.js", -- Flat config
  "eslint.config.mjs", -- Flat config
  "eslint.config.cjs", -- Flat config
  "eslint.config.ts", -- Flat config
}

-- Eslint fix before saving
vim.api.nvim_create_autocmd({ "BufWritePre" }, {
  pattern = { "*.js", "*.jsx", "*.ts", "*.tsx", "*.vue" },
  group = vim.api.nvim_create_augroup("EslintAutoFix", { clear = true }),
  callback = function(args)
    local buf_path = vim.api.nvim_buf_get_name(args.buf)
    if buf_path == "" then
      return
    end

    local has_eslint_config = vim.fs.find(eslint_configs, { path = vim.api.nvim_buf_get_name(0), upward = true })[1]

    if has_eslint_config then
      vim.cmd("LspEslintFixAll")
    end
  end,
})
