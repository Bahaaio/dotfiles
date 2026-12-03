-- disable mason when NVIM_MASON_DISABLED=1: LSPs/tools then come from $PATH.
if vim.env.NVIM_MASON_DISABLED ~= "1" then
  return {}
end

return {
  { "mason-org/mason.nvim", enabled = false },
  { "mason-org/mason-lspconfig.nvim", enabled = false },
}
