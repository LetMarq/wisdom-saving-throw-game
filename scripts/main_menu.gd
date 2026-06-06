extends Control

@onready var backdrop: ColorRect      = $Backdrop
@onready var parchment: TextureRect   = $Parchment
@onready var title_label: Label      = $Center/Column/Title
@onready var play_button: Button     = $Center/Column/PlayButton
@onready var config_button: Button   = $Center/Column/ConfigButton
@onready var quit_button: Button     = $Center/Column/QuitButton
@onready var btn_en: Button          = $LangBar/BtnEN
@onready var btn_pt: Button          = $LangBar/BtnPT

func _ready() -> void:
	play_button.pressed.connect(_on_play_pressed)
	config_button.pressed.connect(_on_config_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	Locale.language_changed.connect(_apply_texts)
	Settings.settings_changed.connect(_apply_background)
	_apply_texts()
	_apply_background()

func _apply_texts() -> void:
	title_label.text    = Locale.t("title")
	play_button.text    = Locale.t("play")
	config_button.text  = Locale.t("config")
	quit_button.text    = Locale.t("quit")


func _apply_background() -> void:
	var p := Palette.get_palette(Settings.high_contrast)
	parchment.visible = p.use_parchment
	backdrop.color = p.backdrop

func _on_play_pressed() -> void:
	print("Play pressed")

func _on_config_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/config.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()
