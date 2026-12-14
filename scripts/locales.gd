extends Node

## Langue du jeu. Le texte source est en français ; la traduction anglaise est dans
## res://translations/en.po (clé = texte français). Dans le code : tr("…"),
## ou TranslationServer.translate() dans une fonction statique.
## Le choix est gardé dans user://settings.cfg ; sinon on prend la langue du navigateur / système.

const SUPPORTED := ["fr", "en"]
const SETTINGS_PATH := "user://settings.cfg"

var _current_locale: String = "fr"

func _ready() -> void:
	var cfg := ConfigFile.new()
	var saved := ""
	if cfg.load(SETTINGS_PATH) == OK:
		saved = str(cfg.get_value("general", "locale", ""))
	if saved in SUPPORTED:
		_apply(saved)
	else:
		_apply("fr" if OS.get_locale_language() == "fr" else "en")

func get_locale() -> String:
	return _current_locale

func set_locale(locale: String) -> void:
	if not locale in SUPPORTED:
		push_error("Unsupported locale: %s" % locale)
		return
	_apply(locale)
	var cfg := ConfigFile.new()
	cfg.load(SETTINGS_PATH)
	cfg.set_value("general", "locale", locale)
	cfg.save(SETTINGS_PATH)

func _apply(locale: String) -> void:
	_current_locale = locale
	TranslationServer.set_locale(locale)
