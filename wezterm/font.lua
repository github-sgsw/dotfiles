local font = {}
-- wezterm ls-fonts --list-system
-- 上記コマンドで出力されたものを貼る
-- 斜体や太字も自動で適用されているかは分からない
function font.setup(wezterm, config)
  config.font = wezterm.font("PlemolJP35 Console NF", {weight="Regular", stretch="Normal", style="Normal"})
end

return font
