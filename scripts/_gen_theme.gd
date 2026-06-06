extends SceneTree
## One-off: bakes the palettes into .tres themes so the EDITOR can preview the
## colors (autoloads don't run in the editor). Re-run after editing palette.gd
## if you want the editor preview to match:
##   godot --headless --script res://scripts/_gen_theme.gd

func _initialize() -> void:
	DirAccess.make_dir_recursive_absolute("res://themes")
	var n := ResourceSaver.save(ThemeBuilder.build(Palette.NORMAL), "res://themes/ui_normal.tres")
	var h := ResourceSaver.save(ThemeBuilder.build(Palette.HIGH_CONTRAST), "res://themes/ui_high_contrast.tres")
	print("gen_theme: normal=", n, " high_contrast=", h)
	quit()
