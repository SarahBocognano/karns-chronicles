## Gestionnaire pour charger les dialogues depuis JSON avec support multi-langue
## Auto-détecte la langue du navigateur et charge les dialogues appropriés

extends Node

class_name DialogueLoader

static var _dialogues_cache: Dictionary = {}
static var _loaded: bool = false
static var _current_language: String = ""

static func _ensure_loaded() -> void:
	if not _loaded or _current_language != _get_language():
		_load_from_json()
		_loaded = true

static func _get_language() -> String:
	# Utiliser Locales si disponible, sinon détecter depuis OS
	if Locales:
		return Locales.get_locale()

	var system_locale := OS.get_locale()
	return "fr" if system_locale.begins_with("fr") else "en"

static func _load_from_json() -> void:
	var lang := _get_language()
	var filename := "dialogues_%s.json" % lang
	var json_path := "res://resources/%s" % filename

	var file := FileAccess.open(json_path, FileAccess.READ)

	if file:
		var json = JSON.new()
		var error = json.parse(file.get_as_text())
		if error == OK:
			_dialogues_cache = json.data
			_current_language = lang
			print("✅ Dialogues chargés [%s]: %d personnages depuis %s" % [lang.to_upper(), _dialogues_cache.size(), filename])
		else:
			push_error("❌ Erreur parsing JSON: %s" % json_path)
	else:
		push_error("❌ Fichier JSON non trouvé: %s" % json_path)

## Obtient une liste de dialogues pour un personnage
static func get_dialogues(char_name: String) -> Dictionary:
	_ensure_loaded()
	return _dialogues_cache.get(char_name, {})

## Crée un DialogueConversation depuis les données JSON
static func create_conversation(char_name: String, dialogue_name: String) -> DialogueConversation:
	_ensure_loaded()

	var char_data = _dialogues_cache.get(char_name, {})
	var dialogue_data = char_data.get(dialogue_name, {})

	if dialogue_data.is_empty():
		push_error("❌ Dialogue non trouvé: %s/%s" % [char_name, dialogue_name])
		return null

	var conversation = DialogueConversation.new()

	# Parser les lignes
	var lines_data = dialogue_data.get("lines", [])
	for line_data in lines_data:
		var line = DialogueLine.new()
		line.speaker_name = line_data.get("speaker", "")
		line.text = line_data.get("text", "")
		# Les portraits seront chargés depuis le code (pas stockés dans le JSON pour l'instant)
		conversation.lines.append(line)

	# Parser les métadonnées
	var metadata = dialogue_data.get("metadata", {})
	conversation.required_flags = metadata.get("required_flags", [])
	conversation.forbidden_flags = metadata.get("forbidden_flags", [])
	conversation.flags_on_finish = metadata.get("flags_on_finish", [])
	conversation.show_quest_marker = metadata.get("show_quest_marker", false)
	conversation.auto_start = metadata.get("auto_start", false)

	return conversation

## Change la langue des dialogues
static func set_language(lang: String) -> void:
	if lang in ["fr", "en"]:
		_current_language = lang
		_loaded = false
		_ensure_loaded()
		print("🌐 Langue des dialogues changée à: %s" % lang)
	else:
		push_error("❌ Langue non supportée: %s" % lang)
