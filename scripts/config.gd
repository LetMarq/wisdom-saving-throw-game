extends Control
## Settings screen. Each control reads from and writes to the Settings
## autoload, so changes apply immediately and persist. Accessibility-first:
## every row is keyboard-focusable and clearly labelled.

@onready var backdrop: ColorRect   = $Backdrop
@onready var parchment: TextureRect = $Parchment
@onready var title_label: Label   = %Title
@onready var tabs: TabContainer    = %Tabs

@onready var lbl_language: Label   = %LblLanguage
@onready var btn_pt: Button        = %BtnPT
@onready var btn_en: Button        = %BtnEN

@onready var lbl_master: Label     = %LblMaster
@onready var lbl_music: Label      = %LblMusic
@onready var lbl_narration: Label  = %LblNarration
@onready var lbl_sfx: Label        = %LblSfx
@onready var sld_master: HSlider   = %SldMaster
@onready var sld_music: HSlider    = %SldMusic
@onready var sld_narration: HSlider = %SldNarration
@onready var sld_sfx: HSlider      = %SldSfx

@onready var lbl_ui_scale: Label   = %LblUiScale
@onready var sld_ui_scale: HSlider = %SldUiScale
@onready var chk_captions: CheckButton      = %ChkCaptions
@onready var chk_reduce_motion: CheckButton = %ChkReduceMotion
@onready var chk_high_contrast: CheckButton = %ChkHighContrast

@onready var back_button: Button   = %BackButton

func _ready() -> void:
	# Audio sliders
	sld_master.value_changed.connect(func(v): Settings.set_volume("Master", v))
	sld_music.value_changed.connect(func(v): Settings.set_volume("Music", v))
	sld_narration.value_changed.connect(func(v): Settings.set_volume("Narration", v))
	sld_sfx.value_changed.connect(func(v): Settings.set_volume("SFX", v))
	# Accessibility
	sld_ui_scale.value_changed.connect(func(v): Settings.set_ui_scale(v))
	chk_captions.toggled.connect(func(on): Settings.set_captions(on))
	chk_reduce_motion.toggled.connect(func(on): Settings.set_reduce_motion(on))
	chk_high_contrast.toggled.connect(func(on): Settings.set_high_contrast(on))
	# Language
	btn_pt.pressed.connect(func(): Settings.set_language(Locale.Lang.PT))
	btn_en.pressed.connect(func(): Settings.set_language(Locale.Lang.EN))
	# Navigation
	back_button.pressed.connect(_on_back_pressed)

	Locale.language_changed.connect(_apply_texts)
	Settings.settings_changed.connect(_apply_background)
	_load_values()
	_apply_texts()
	_apply_background()

	back_button.grab_focus()

func _apply_background() -> void:
	var p := Palette.get_palette(Settings.high_contrast)
	parchment.visible = p.use_parchment
	backdrop.color = p.backdrop

func _load_values() -> void:
	sld_master.set_value_no_signal(Settings.volumes["Master"])
	sld_music.set_value_no_signal(Settings.volumes["Music"])
	sld_narration.set_value_no_signal(Settings.volumes["Narration"])
	sld_sfx.set_value_no_signal(Settings.volumes["SFX"])
	sld_ui_scale.set_value_no_signal(Settings.ui_scale)
	chk_captions.set_pressed_no_signal(Settings.captions)
	chk_reduce_motion.set_pressed_no_signal(Settings.reduce_motion)
	chk_high_contrast.set_pressed_no_signal(Settings.high_contrast)

func _apply_texts() -> void:
	title_label.text       = Locale.t("settings_title")
	tabs.set_tab_title(0, Locale.t("sec_audio"))
	tabs.set_tab_title(1, Locale.t("sec_access"))
	lbl_language.text      = Locale.t("language")
	lbl_master.text        = Locale.t("vol_master")
	lbl_music.text         = Locale.t("vol_music")
	lbl_narration.text     = Locale.t("vol_narration")
	lbl_sfx.text           = Locale.t("vol_sfx")
	lbl_ui_scale.text      = Locale.t("ui_scale")
	chk_captions.text      = Locale.t("captions")
	chk_reduce_motion.text = Locale.t("reduce_motion")
	chk_high_contrast.text = Locale.t("high_contrast")
	back_button.text       = Locale.t("back")
	var pt_active := Locale.current_lang == Locale.Lang.PT
	btn_pt.modulate = Color(1, 1, 1, 1) if pt_active else Color(1, 1, 1, 0.4)
	btn_en.modulate = Color(1, 1, 1, 1) if not pt_active else Color(1, 1, 1, 0.4)

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
