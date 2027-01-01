return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        explorer = {
          -- 文件树中显示被 .gitignore 忽略的文件
          ignored = true,
        },
      },
    },
  },
}
