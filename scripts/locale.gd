extends Node

signal language_changed

enum Lang { EN, PT }

var current_lang: Lang = Lang.PT

const _T := {
	"title":    { Lang.EN: "Test of Wisdom",           Lang.PT: "Teste de Sabedoria" },
	"play":     { Lang.EN: "Play",                     Lang.PT: "Jogar" },
	"config":   { Lang.EN: "Settings",                 Lang.PT: "Configurações" },
	"quit":     { Lang.EN: "Quit",                     Lang.PT: "Sair" },

	# --- Settings screen ---
	"settings_title":  { Lang.EN: "Settings",               Lang.PT: "Configurações" },
	"sec_audio":       { Lang.EN: "Audio",                  Lang.PT: "Áudio" },
	"sec_access":      { Lang.EN: "Accessibility",          Lang.PT: "Acessibilidade" },
	"language":        { Lang.EN: "Language",               Lang.PT: "Idioma" },
	"vol_master":      { Lang.EN: "Master volume",          Lang.PT: "Volume geral" },
	"vol_music":       { Lang.EN: "Music",                  Lang.PT: "Música" },
	"vol_narration":   { Lang.EN: "Narration",              Lang.PT: "Narração" },
	"vol_sfx":         { Lang.EN: "Sound effects",          Lang.PT: "Efeitos sonoros" },
	"ui_scale":        { Lang.EN: "Interface size",         Lang.PT: "Tamanho da interface" },
	"captions":        { Lang.EN: "Narration captions",     Lang.PT: "Legendas da narração" },
	"reduce_motion":   { Lang.EN: "Reduce motion",          Lang.PT: "Reduzir animações" },
	"high_contrast":   { Lang.EN: "High contrast",          Lang.PT: "Alto contraste" },
	"back":            { Lang.EN: "Back",                   Lang.PT: "Voltar" },
}

func t(key: String) -> String:
	if _T.has(key) and _T[key].has(current_lang):
		return _T[key][current_lang]
	return key

func set_language(lang: Lang) -> void:
	if current_lang == lang:
		return
	current_lang = lang
	language_changed.emit()
