## Utilitaire pour convertir les fichiers .tres de dialogue en JSON
## Usage: Dans l'éditeur Godot, appeler DialogueConverter.convert_dialogues()

extends Node

class_name DialogueConverter

static func convert_dialogues() -> void:
	var dialogues_dir := "res://resources/dialogues/"
	var output: Dictionary = {}
	var file_count = 0

	# Scanner tous les dossiers de personnages
	var da := DirAccess.open(dialogues_dir)
	if not da:
		return
	da.list_dir_begin()
	var char_dir = da.get_next()
	while char_dir != "":
		if not char_dir.begins_with(".") and da.current_is_dir():
			var char_name = char_dir.get_file()
			output[char_name] = {}

			# Scanner tous les fichiers .tres dans ce dossier
			var full_path = dialogues_dir.path_join(char_dir)
			var dir := DirAccess.open(full_path)
			if dir:
				dir.list_dir_begin()
				var file_name = dir.get_next()
				while file_name != "":
					if file_name.ends_with(".tres"):
						var tres_path = full_path.path_join(file_name)
						var dialogue_key = file_name.trim_suffix(".tres")

						# Parser le fichier .tres
						var dialogue = load(tres_path)
						if dialogue and dialogue.lines:
							output[char_name][dialogue_key] = _extract_lines(dialogue.lines)
							file_count += 1

					file_name = dir.get_next()
		char_dir = da.get_next()

	# Sauvegarder en JSON
	var json_path = "res://resources/dialogues.json"
	var json_string = JSON.stringify(output, "\t")

	var file = FileAccess.open(json_path, FileAccess.WRITE)
	if file:
		file.store_string(json_string)
		print("✅ Conversion complète: %d dialogues convertis" % file_count)
		print("📄 Fichier JSON créé: %s" % json_path)
	else:
		print("❌ Erreur: impossible d'écrire le fichier JSON")

static func _extract_lines(lines: Array) -> Array:
	var result: Array = []
	for line in lines:
		if line and line is Resource:
			result.append({
				"speaker": line.speaker_name,
				"text": line.text,
				"portrait": line.portrait.resource_path if line.portrait else ""
			})
	return result

static func test_convert_one(char_name: String, dialogue_name: String) -> void:
	print("\n🔍 Test de conversion pour %s/%s" % [char_name, dialogue_name])

	var tres_path = "res://resources/dialogues/%s/%s.tres" % [char_name, dialogue_name]
	var dialogue = load(tres_path)

	if dialogue and dialogue.lines:
		var extracted = _extract_lines(dialogue.lines)
		print(JSON.stringify(extracted, "\t"))
		print("\n✅ Conversion OK - %d lignes" % extracted.size())
	else:
		print("❌ Erreur: impossible de charger %s" % tres_path)
