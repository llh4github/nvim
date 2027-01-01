-- MoonBit 语言支持
-- 插件: https://github.com/moonbit-community/moonbit.nvim
-- 语法解析: https://github.com/moonbitlang/tree-sitter-moonbit
-- LSP: MoonBit 工具链自带的 `moon-lsp`（~/.moon/bin/moon-lsp）

return {
  -- nvim-treesitter（main 分支）没有内置 moonbit 解析器，手动注册后再自动安装
  {
    "nvim-treesitter/nvim-treesitter",
    init = function()
      local parsers = require("nvim-treesitter.parsers")
      if not parsers.moonbit then
        parsers.moonbit = {
          install_info = {
            url = "https://github.com/moonbitlang/tree-sitter-moonbit",
            branch = "main",
            queries = "queries",
          },
          tier = 2,
        }
      end
    end,
    opts = {
      ensure_installed = { "moonbit" },
    },
  },

  {
    "moonbit-community/moonbit.nvim",
    ft = "moonbit",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    opts = {
      -- 解析器由上面的 nvim-treesitter 配置负责安装，
      -- 关闭插件自带的自动安装（它用的是旧版 nvim-treesitter API）
      treesitter = {
        auto_install = false,
      },
      mooncakes = {
        virtual_text = true,
        use_local = true,
      },
    },
  },

  -- mooncake：moon.mod / moon.pkg 中的包名补全
  {
    "saghen/blink.cmp",
    dependencies = {
      "moonbit-community/moonbit.nvim",
    },
    opts = {
      sources = {
        providers = {
          mooncake = {
            name = "Mooncakes",
            module = "moonbit.mooncakes.completion.blink",
            opts = { max_items = 100 },
          },
        },
      },
    },
  },
}
