return {
  'mfussenegger/nvim-jdtls',
  dependencies = { 'mfussenegger/nvim-dap' },
  ft = 'java',
  config = function()
    local config = {
      cmd = { 'jdtls' },
      root_dir = vim.fs.root(0, {'gradlew', '.git', 'mvnw'}),
      settings = {
        java = {}
      },
      init_options = {
        bundles = {
          vim.fn.glob(vim.fn.stdpath('data') .. '/mason/packages/java-debug-adapter/extension/server/com.microsoft.java.debug.plugin-*.jar', true)
        }
      },
    }
    require('jdtls').start_or_attach(config)
  end,
}
