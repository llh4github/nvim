--- 文件图标补充
--- mini.icons 内置图标集没有 MoonBit（.mbt / .mbti / moon.mod.json 等），
--- 这里用 Nerd Fonts 的月牙字形（md-moon_waxing_crescent）补齐。

local moonbit = { glyph = "󰽧", hl = "MiniIconsPurple" }

return {
  "nvim-mini/mini.icons",
  opts = function(_, opts)
    opts.extension = vim.tbl_deep_extend("force", opts.extension or {}, {
      mbt = moonbit,
      mbti = moonbit,
    })

    opts.filetype = vim.tbl_deep_extend("force", opts.filetype or {}, {
      moonbit = moonbit,
    })

    opts.file = vim.tbl_deep_extend("force", opts.file or {}, {
      ["moon.mod.json"] = moonbit,
      ["moon.pkg.json"] = moonbit,
    })

    return opts
  end,
}
