extends RefCounted
class_name ThemeBuilder
## Turns a palette (see palette.gd) into a Theme. Controls pick their role via
## `theme_type_variation` (HeroTitle, PanelTitle, Section, Faint, ActionButton,
## FlatButton); base Label / CheckButton / PanelContainer / TabContainer are
## styled directly. No per-node color code lives in the scenes.

static func _flat(bg: Color, border: Color, bw: int, radius: int, mx: int, my: int) -> StyleBoxFlat:
	var b := StyleBoxFlat.new()
	b.bg_color = bg
	b.border_color = border
	b.set_border_width_all(bw)
	b.set_corner_radius_all(radius)
	b.content_margin_left = mx
	b.content_margin_right = mx
	b.content_margin_top = my
	b.content_margin_bottom = my
	return b

static func build(p: Dictionary) -> Theme:
	var t := Theme.new()

	# --- Base Label = body text ---
	t.set_color("font_color", "Label", p.body)
	t.set_font_size("font_size", "Label", 18)

	# --- HeroTitle (main menu) ---
	t.set_type_variation("HeroTitle", "Label")
	t.set_color("font_color", "HeroTitle", p.hero_title)
	t.set_color("font_shadow_color", "HeroTitle", p.hero_shadow)
	t.set_constant("shadow_offset_x", "HeroTitle", 4)
	t.set_constant("shadow_offset_y", "HeroTitle", 5)
	t.set_font_size("font_size", "HeroTitle", 60)

	# --- PanelTitle (settings header) ---
	t.set_type_variation("PanelTitle", "Label")
	t.set_color("font_color", "PanelTitle", p.panel_title)
	t.set_font_size("font_size", "PanelTitle", 36)

	# --- Section ---
	t.set_type_variation("Section", "Label")
	t.set_color("font_color", "Section", p.section)
	t.set_font_size("font_size", "Section", 22)

	# --- Faint (separators) ---
	t.set_type_variation("Faint", "Label")
	t.set_color("font_color", "Faint", p.faint)
	t.set_font_size("font_size", "Faint", 16)

	# --- ActionButton (leather) ---
	t.set_type_variation("ActionButton", "Button")
	t.set_stylebox("normal", "ActionButton", _flat(p.btn_bg, p.btn_border, 2, 5, 20, 12))
	t.set_stylebox("hover", "ActionButton", _flat(p.btn_hover_bg, p.btn_hover_border, 2, 5, 20, 12))
	t.set_stylebox("pressed", "ActionButton", _flat(p.btn_pressed_bg, p.btn_pressed_border, 2, 5, 20, 12))
	t.set_stylebox("focus", "ActionButton", _flat(p.btn_hover_bg, p.btn_hover_border, 2, 5, 20, 12))
	t.set_color("font_color", "ActionButton", p.btn_text)
	t.set_color("font_hover_color", "ActionButton", p.btn_hover_text)
	t.set_color("font_pressed_color", "ActionButton", p.btn_text)
	t.set_color("font_focus_color", "ActionButton", p.btn_hover_text)
	t.set_color("font_outline_color", "ActionButton", p.btn_outline)
	t.set_constant("outline_size", "ActionButton", 4)
	t.set_font_size("font_size", "ActionButton", 20)

	# --- FlatButton (language switch) ---
	t.set_type_variation("FlatButton", "Button")
	for s in ["normal", "hover", "pressed", "focus"]:
		t.set_stylebox(s, "FlatButton", StyleBoxEmpty.new())
	t.set_color("font_color", "FlatButton", p.flat_text)
	t.set_color("font_hover_color", "FlatButton", p.flat_text)
	t.set_color("font_outline_color", "FlatButton", p.flat_outline)
	t.set_constant("outline_size", "FlatButton", 3)
	t.set_font_size("font_size", "FlatButton", 16)

	# --- PanelContainer ---
	var panel := _flat(p.panel_bg, p.panel_border, 3, 10, 32, 26)
	panel.shadow_color = Color(0, 0, 0, 0.45)
	panel.shadow_size = 12
	t.set_stylebox("panel", "PanelContainer", panel)

	# --- CheckButton (text color; keeps engine toggle graphic) ---
	t.set_color("font_color", "CheckButton", p.body)
	t.set_color("font_hover_color", "CheckButton", p.body)
	t.set_color("font_pressed_color", "CheckButton", p.body)
	t.set_font_size("font_size", "CheckButton", 18)

	# --- TabContainer ---
	t.set_stylebox("panel", "TabContainer", StyleBoxEmpty.new())
	t.set_stylebox("tabbar_background", "TabContainer", StyleBoxEmpty.new())
	t.set_stylebox("tab_selected", "TabContainer", _flat(p.btn_hover_bg, p.btn_hover_border, 2, 5, 16, 8))
	t.set_stylebox("tab_unselected", "TabContainer", _flat(p.btn_bg, p.panel_border, 1, 5, 16, 8))
	t.set_stylebox("tab_hovered", "TabContainer", _flat(p.btn_hover_bg, p.btn_hover_border, 2, 5, 16, 8))
	t.set_color("font_selected_color", "TabContainer", p.panel_title)
	t.set_color("font_unselected_color", "TabContainer", p.body)
	t.set_color("font_hovered_color", "TabContainer", p.panel_title)
	t.set_font_size("font_size", "TabContainer", 18)

	return t
