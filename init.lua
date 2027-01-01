-- bootstrap lazy.nvim, LazyVim and your plugins

require("config.lazy")

-- GUI 字体：与终端 nvim 一致（Konsole: Maple Mono NF CN 14pt）
-- 对所有 GUI 前端生效（Neovide / nvim-qt）；
-- nvim-qt 启动时会读取 'guifont' 并回写 ~/.config/nvim-qt/nvim-qt.conf
vim.o.guifont = "Maple Mono NF CN:h14"

require("config.neovide").setup()
