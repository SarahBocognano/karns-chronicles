extends Node

## Gestionnaire de localisation : détecte la langue du navigateur et fournit les traductions.
## Utilisation : Locales.get_text("key")

var _current_locale: String = "en"
var _translations: Dictionary = {}

func _ready() -> void:
	_load_translations()
	_detect_locale()

func _detect_locale() -> void:
	# Si l'utilisateur a une préférence sauvegardée, l'utiliser
	if PlayerData.preferred_locale != "":
		_current_locale = PlayerData.preferred_locale
	else:
		# Sinon, détecter la langue du système
		var system_locale: String = OS.get_locale()
		if system_locale.begins_with("fr"):
			_current_locale = "fr"
		else:
			_current_locale = "en"
		# Sauvegarder le choix auto-détecté
		PlayerData.preferred_locale = _current_locale
	print("Locale detected: %s" % _current_locale)

func _load_translations() -> void:
	_translations = {
		"fr": {
			# Menu Pause - Onglets
			"tab_team": "Équipe",
			"tab_equipment": "Équipement",
			"tab_items": "Objets",
			"tab_treasures": "Précieux",
			"tab_journal": "Journal",
			"tab_system": "Système",

			# Menu Pause - Contenu
			"precious_items": "Objets précieux",
			"equipment_slot": "Équipement · %s",
			"item_in_reserve": "Objet · %d en réserve",
			"language": "Langue",
			"french": "Français",
			"english": "English",
			"save": "Sauvegarder",
			"load": "Charger",
			"title_screen": "Écran titre",
			"resume": "Reprendre",
			"game_in_progress": "Partie en cours",
			"playtime": "Temps de jeu",
			"level": "Niveau",

			# Combat
			"attack": "Attaque",
			"skills": "Compétences",
			"items": "Objets",
			"defend": "Défendre",

			# Descriptions (du fichier battle_catalog.gd)
			"desc_attack": "Un coup simple, un ennemi",
			"desc_feu": "Flammes qui brûlent un ennemi. Dégâts moyens.",
			"desc_rempart": "Crée une barrière de cendres. Défense augmentée.",
			"desc_phoenix": "Résurrection à puissance complète.",
			"desc_fleche": "Flèche précise. Dégâts moyens à un ennemi.",
			"desc_pluie": "Pluie de flèches. Dégâts à tous les ennemis.",
			"desc_pillage": "Vole des objets précieux à un ennemi.",
			"desc_potion": "Restaure 30 PV.",
			"desc_fiole_mana": "Restaure 15 PM.",
			"desc_antidote": "Guérit les empoisonnements.",
		},
		"en": {
			# Menu Pause - Tabs
			"tab_team": "Team",
			"tab_equipment": "Equipment",
			"tab_items": "Items",
			"tab_treasures": "Treasures",
			"tab_journal": "Journal",
			"tab_system": "System",

			# Menu Pause - Content
			"precious_items": "Precious Items",
			"equipment_slot": "Equipment · %s",
			"item_in_reserve": "Item · %d in reserve",
			"language": "Language",
			"french": "Français",
			"english": "English",
			"save": "Save",
			"load": "Load",
			"title_screen": "Title Screen",
			"resume": "Resume",
			"game_in_progress": "Game in Progress",
			"playtime": "Play Time",
			"level": "Level",

			# Combat
			"attack": "Attack",
			"skills": "Skills",
			"items": "Items",
			"defend": "Defend",

			# Descriptions (from battle_catalog.gd)
			"desc_attack": "Simple strike, one enemy",
			"desc_feu": "Flames that burn an enemy. Moderate damage.",
			"desc_rempart": "Creates a barrier of ashes. Increased defense.",
			"desc_phoenix": "Resurrection at full power.",
			"desc_fleche": "Precise arrow. Moderate damage to one enemy.",
			"desc_pluie": "Rain of arrows. Damage to all enemies.",
			"desc_pillage": "Steals precious items from an enemy.",
			"desc_potion": "Restores 30 HP.",
			"desc_fiole_mana": "Restores 15 MP.",
			"desc_antidote": "Cures poisoning.",
		}
	}

func get_text(key: String) -> String:
	if key in _translations[_current_locale]:
		return _translations[_current_locale][key]
	else:
		push_error("Translation key not found: %s" % key)
		return key

func get_text_formatted(key: String, args: Array) -> String:
	var text: String = get_text(key)
	return text % args

func get_locale() -> String:
	return _current_locale

func set_locale(locale: String) -> void:
	if locale in _translations:
		_current_locale = locale
		PlayerData.preferred_locale = locale
		print("Locale changed to: %s" % _current_locale)
	else:
		push_error("Unsupported locale: %s" % locale)
