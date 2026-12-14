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

			# Battle Catalog - Signes (Zylrak)
			"name_feu": "Feu",
			"desc_feu": "Flammes qui brûlent un ennemi. Dégâts moyens.",
			"name_rempart": "Rempart de cendres",
			"desc_rempart": "Réduit les dégâts reçus de 50% pendant 3 tours.",
			"name_phoenix": "Phoenix",
			"desc_phoenix": "Restaure une part importante des PV. Soigne aussi le venin.",

			# Battle Catalog - Talents (Ysolde)
			"name_percante": "Flèche perçante",
			"desc_percante": "Flèche qui ignore l'armure. Affecte un ennemi.",
			"name_pluie": "Pluie de flèches",
			"desc_pluie": "Volée de flèches. Affecte tous les ennemis.",
			"name_pillage": "Pillage",
			"desc_pillage": "Dérobe une potion ou une fiole de mana à un ennemi. Gratuit.",

			# Battle Catalog - Items
			"name_potion": "Potion",
			"desc_potion": "Restaure 15 PV à un allié.",
			"name_fiole": "Fiole de mana",
			"desc_fiole": "Restaure 8 PM à un allié.",
			"name_antidote": "Antidote",
			"desc_antidote": "Soigne le venin d'un allié.",

			# Battle Catalog - Armes
			"name_epee_ordre": "Épée de l'Ordre",
			"desc_epee_ordre": "L'épée des Ashwardens, trempée dans la flamme de l'Ordre.",
			"name_arc_frene": "Arc de frêne",
			"desc_arc_frene": "Léger et précis. Ysolde l'a taillé elle-même.",
			"name_lame_braise": "Lame de braise",
			"desc_lame_braise": "Forgée par le forgeron d'Eclatvin dans la pierre-de-braise de la grotte. La lame garde une lueur rouge, comme un charbon sous la cendre.",

			# Battle Catalog - Armures
			"name_cuir_ashwarden": "Cuir d'Ashwarden",
			"desc_cuir_ashwarden": "Cuir renforcé de plaques de métal, usé par les routes.",
			"name_brigandine": "Brigandine légère",
			"desc_brigandine": "Une veste de toile doublée de petites plaques d'acier : elle ne gêne pas le tir.",
			"name_cotte_mailles": "Cotte de mailles",
			"desc_cotte_mailles": "Une cotte de mailles un peu rouillée, oubliée dans les ruines. Lourde, mais elle tient.",

			# Battle Catalog - Accessoires
			"name_anneau_marchand": "Anneau du marchand",
			"desc_anneau_marchand": "Un anneau d'argent trouvé sous les caisses du chariot. Il porte le sceau d'une guilde marchande.",
			"name_talisman_cendres": "Talisman des Cendres",
			"desc_talisman_cendres": "Un médaillon noirci, frappé de la flamme de l'Ordre. Il chauffe au contact de la peau.",
			"name_carquois_tresse": "Carquois tressé",
			"desc_carquois_tresse": "Un carquois de cuir tressé, léger : les flèches viennent toutes seules sous les doigts.",
			"name_caillou_pepin": "Caillou porte-bonheur",
			"desc_caillou_pepin": "Un caillou percé d'un trou, poli par des années de poche. Pépin jure qu'il porte bonheur : c'est son trésor.",
			"name_ruban_brenna": "Ruban de Brenna",
			"desc_ruban_brenna": "Un ruban de soie bleue, élimé, qui appartenait à la mère de Brenna et d'Aldric. Il porte chance à ceux qui reviennent.",
			"name_amulette_yrenn": "Amulette des Yrenn",
			"desc_amulette_yrenn": "Une pierre turquoise sertie d'argent, gravée d'une lune. Elle luit faiblement dans le noir.",

			# Battle Catalog - Slots & Stats
			"slot_arme": "Arme",
			"slot_armure": "Armure",
			"slot_accessoire": "Accessoire",
			"stat_attaque": "Attaque",
			"stat_defense": "Défense",
			"stat_magie": "Magie",
			"stat_vitesse": "Vitesse",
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

			# Battle Catalog - Signes (Zylrak)
			"name_feu": "Fire",
			"desc_feu": "Flames that burn one enemy. Moderate damage.",
			"name_rempart": "Ash Wall",
			"desc_rempart": "Reduces damage taken by 50% for 3 turns.",
			"name_phoenix": "Phoenix",
			"desc_phoenix": "Restores significant HP. Also cures poison.",

			# Battle Catalog - Talents (Ysolde)
			"name_percante": "Piercing Arrow",
			"desc_percante": "Arrow that ignores armor. Affects one enemy.",
			"name_pluie": "Arrow Rain",
			"desc_pluie": "Volley of arrows. Affects all enemies.",
			"name_pillage": "Plunder",
			"desc_pillage": "Steals a potion or mana vial from an enemy. Free.",

			# Battle Catalog - Items
			"name_potion": "Potion",
			"desc_potion": "Restores 15 HP to an ally.",
			"name_fiole": "Mana Vial",
			"desc_fiole": "Restores 8 MP to an ally.",
			"name_antidote": "Antidote",
			"desc_antidote": "Cures poison from an ally.",

			# Battle Catalog - Weapons
			"name_epee_ordre": "Sword of Order",
			"desc_epee_ordre": "The sword of the Ashwardens, forged in the flame of Order.",
			"name_arc_frene": "Ash Bow",
			"desc_arc_frene": "Light and precise. Ysolde carved it herself.",
			"name_lame_braise": "Ember Blade",
			"desc_lame_braise": "Forged by Eclatvin's blacksmith in cave fire-stone. The blade keeps a red glow, like a coal under ash.",

			# Battle Catalog - Armor
			"name_cuir_ashwarden": "Ashwarden Leather",
			"desc_cuir_ashwarden": "Leather reinforced with metal plates, worn by travel.",
			"name_brigandine": "Light Brigandine",
			"desc_brigandine": "A canvas jacket lined with small steel plates - doesn't hinder archery.",
			"name_cotte_mailles": "Chain Mail",
			"desc_cotte_mailles": "A somewhat rusty chain mail, left in the ruins. Heavy, but it holds.",

			# Battle Catalog - Accessories
			"name_anneau_marchand": "Merchant's Ring",
			"desc_anneau_marchand": "A silver ring found under wagon crates. It bears the seal of a merchant guild.",
			"name_talisman_cendres": "Talisman of Ashes",
			"desc_talisman_cendres": "A blackened pendant, marked with the flame of Order. It warms at skin contact.",
			"name_carquois_tresse": "Woven Quiver",
			"desc_carquois_tresse": "A woven leather quiver, light: arrows come naturally to your fingers.",
			"name_caillou_pepin": "Lucky Stone",
			"desc_caillou_pepin": "A stone pierced with a hole, polished by years in a pocket. Pepin swears it brings luck - it's his treasure.",
			"name_ruban_brenna": "Brenna's Ribbon",
			"desc_ruban_brenna": "A worn blue silk ribbon that belonged to Brenna and Aldric's mother. It brings luck to those who return.",
			"name_amulette_yrenn": "Yrenn Amulet",
			"desc_amulette_yrenn": "A turquoise stone set in silver, carved with a moon. It glows faintly in darkness.",

			# Battle Catalog - Slots & Stats
			"slot_arme": "Weapon",
			"slot_armure": "Armor",
			"slot_accessoire": "Accessory",
			"stat_attaque": "Attack",
			"stat_defense": "Defense",
			"stat_magie": "Magic",
			"stat_vitesse": "Speed",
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
