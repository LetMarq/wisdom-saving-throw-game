extends Node
## Autoload. Builds the Normal and High-Contrast themes once from the palette
## and applies the right one to the window root, swapping live when the
## "Alto contraste" setting changes. Because the theme sits on the root Window
## it survives scene changes — no per-scene color code needed.

var _normal: Theme
var _high_contrast: Theme

func _ready() -> void:
	_normal = ThemeBuilder.build(Palette.NORMAL)
	_high_contrast = ThemeBuilder.build(Palette.HIGH_CONTRAST)
	Settings.settings_changed.connect(_apply)
	_apply()

func _apply() -> void:
	var root := get_tree().root
	if root:
		root.theme = _high_contrast if Settings.high_contrast else _normal
