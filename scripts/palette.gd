extends RefCounted
class_name Palette
## THE color file. Every UI color in the game lives here, in named palettes.
## Edit colors here only — ThemeBuilder turns a palette into a Theme and
## ThemeManager applies it. High contrast = swapping which palette is active.

const NORMAL := {
	# Background
	"use_parchment": true,
	"backdrop": Color(0, 0, 0, 0),
	# Titles / text
	"hero_title": Color(0.2, 0.13, 0.07),
	"hero_shadow": Color(1, 0.95, 0.82, 0.45),
	"panel_title": Color(0.91, 0.769, 0.416),
	"section": Color(0.82, 0.66, 0.38),
	"body": Color(0.93, 0.88, 0.78),
	"faint": Color(0.45, 0.35, 0.25),
	# Panel
	"panel_bg": Color(0.13, 0.09, 0.06, 0.95),
	"panel_border": Color(0.42, 0.3, 0.17),
	# Action buttons (leather)
	"btn_bg": Color(0.2, 0.14, 0.09),
	"btn_border": Color(0.42, 0.3, 0.17),
	"btn_text": Color(0.96, 0.92, 0.82),
	"btn_hover_bg": Color(0.3, 0.21, 0.12),
	"btn_hover_border": Color(0.78, 0.58, 0.3),
	"btn_hover_text": Color(1, 0.97, 0.88),
	"btn_pressed_bg": Color(0.14, 0.1, 0.06),
	"btn_pressed_border": Color(0.85, 0.65, 0.35),
	"btn_outline": Color(0.1, 0.06, 0.03),
	# Flat buttons (language switch)
	"flat_text": Color(0.24, 0.16, 0.09),
	"flat_outline": Color(0.96, 0.91, 0.78, 0.7),
}

const HIGH_CONTRAST := {
	"use_parchment": false,
	"backdrop": Color(0, 0, 0, 1),
	"hero_title": Color(1, 0.9, 0.1),
	"hero_shadow": Color(0, 0, 0, 0),
	"panel_title": Color(1, 0.9, 0.1),
	"section": Color(1, 0.9, 0.1),
	"body": Color(1, 1, 1),
	"faint": Color(0.8, 0.8, 0.8),
	"panel_bg": Color(0, 0, 0, 1),
	"panel_border": Color(1, 0.9, 0.1),
	"btn_bg": Color(0, 0, 0, 1),
	"btn_border": Color(1, 0.9, 0.1),
	"btn_text": Color(1, 1, 1),
	"btn_hover_bg": Color(0.2, 0.2, 0, 1),
	"btn_hover_border": Color(1, 1, 0.4),
	"btn_hover_text": Color(1, 1, 0.6),
	"btn_pressed_bg": Color(0.1, 0.1, 0, 1),
	"btn_pressed_border": Color(1, 1, 1),
	"btn_outline": Color(0, 0, 0, 1),
	"flat_text": Color(1, 1, 1),
	"flat_outline": Color(0, 0, 0, 1),
}

static func get_palette(high_contrast: bool) -> Dictionary:
	return HIGH_CONTRAST if high_contrast else NORMAL
