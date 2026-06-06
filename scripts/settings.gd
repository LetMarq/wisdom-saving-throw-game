extends Node
## Global settings + accessibility singleton.
## Holds, persists (user://settings.cfg) and APPLIES every option so each
## control in config.tscn has a real effect. Emits `settings_changed` so any
## scene can react live.

signal settings_changed

const SAVE_PATH := "user://settings.cfg"

# Audio buses we manage (created at runtime if missing). Master always exists.
const AUDIO_BUSES := ["Master", "Music", "Narration", "SFX"]

# --- Stored values (defaults are the accessible baseline) ---
var volumes := { "Master": 0.9, "Music": 0.7, "Narration": 1.0, "SFX": 0.8 }
var ui_scale: float = 1.0      # interface zoom (magnification) — 0.8 .. 1.6
var captions: bool = true      # show narration text captions (deaf / HoH)
var reduce_motion: bool = false # disable animations / screen shake
var high_contrast: bool = false # stronger contrast palette for low vision

func _ready() -> void:
	_ensure_buses()
	load_settings()
	apply_all()

# --- Public setters: apply + persist + notify -------------------------------

func set_volume(bus_name: String, linear: float) -> void:
	volumes[bus_name] = clampf(linear, 0.0, 1.0)
	_apply_volume(bus_name)
	_changed()

func set_ui_scale(value: float) -> void:
	ui_scale = clampf(value, 0.8, 1.6)
	_apply_ui_scale()
	_changed()

func set_captions(on: bool) -> void:
	captions = on
	_changed()

func set_reduce_motion(on: bool) -> void:
	reduce_motion = on
	_changed()

func set_high_contrast(on: bool) -> void:
	high_contrast = on
	_changed()

func set_language(lang) -> void:
	Locale.set_language(lang)
	_changed()

# --- Apply -------------------------------------------------------------------

func apply_all() -> void:
	for bus_name in volumes.keys():
		_apply_volume(bus_name)
	_apply_ui_scale()

func _apply_volume(bus_name: String) -> void:
	var idx := AudioServer.get_bus_index(bus_name)
	if idx == -1:
		return
	var linear: float = volumes[bus_name]
	AudioServer.set_bus_mute(idx, linear <= 0.0)
	AudioServer.set_bus_volume_db(idx, linear_to_db(maxf(linear, 0.0001)))

func _apply_ui_scale() -> void:
	var root := get_tree().root
	if root:
		root.content_scale_factor = ui_scale

func _ensure_buses() -> void:
	for bus_name in AUDIO_BUSES:
		if AudioServer.get_bus_index(bus_name) == -1:
			var idx := AudioServer.bus_count
			AudioServer.add_bus(idx)
			AudioServer.set_bus_name(idx, bus_name)
			AudioServer.set_bus_send(idx, "Master")

# --- Persistence -------------------------------------------------------------

func _changed() -> void:
	save_settings()
	settings_changed.emit()

func save_settings() -> void:
	var cfg := ConfigFile.new()
	for bus_name in volumes.keys():
		cfg.set_value("audio", bus_name, volumes[bus_name])
	cfg.set_value("accessibility", "ui_scale", ui_scale)
	cfg.set_value("accessibility", "captions", captions)
	cfg.set_value("accessibility", "reduce_motion", reduce_motion)
	cfg.set_value("accessibility", "high_contrast", high_contrast)
	cfg.set_value("language", "current", Locale.current_lang)
	cfg.save(SAVE_PATH)

func load_settings() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) != OK:
		return # first run — keep defaults
	for bus_name in volumes.keys():
		volumes[bus_name] = cfg.get_value("audio", bus_name, volumes[bus_name])
	ui_scale = cfg.get_value("accessibility", "ui_scale", ui_scale)
	captions = cfg.get_value("accessibility", "captions", captions)
	reduce_motion = cfg.get_value("accessibility", "reduce_motion", reduce_motion)
	high_contrast = cfg.get_value("accessibility", "high_contrast", high_contrast)
	Locale.current_lang = cfg.get_value("language", "current", Locale.current_lang)
