class_name BattleCatalog

## niveau : niveau de Zylrak à partir duquel il connaît le Signe.
const SIGNES: Array[Dictionary] = [
	{"id": "feu", "nom": "Feu", "cout": 4, "type": "degats", "puissance": 1.8, "niveau": 1, "desc": "Flammes qui brûlent un ennemi. Dégâts moyens."},
	{"id": "rempart", "nom": "Rempart de cendres", "cout": 3, "type": "protection", "tours": 3, "niveau": 1, "desc": "Réduit les dégâts reçus de 50% pendant 3 tours."},
	{"id": "phoenix", "nom": "Phoenix", "cout": 5, "type": "soin", "soin": 0.4, "niveau": 2, "desc": "Restaure une part importante des PV. Soigne aussi le venin."},
]

## Talents d'Ysolde (coût en mana). type : "percant" (ignore la défense), "pluie" (tous les ennemis),
## "pillage" (elle dérobe un objet à un monstre ; gratuit).
const TALENTS: Array[Dictionary] = [
	{"id": "percante", "nom": "Flèche perçante", "cout": 3, "type": "percant", "puissance": 1.5, "desc": "Flèche qui ignore l'armure. Affecte un ennemi."},
	{"id": "pluie", "nom": "Pluie de flèches", "cout": 5, "type": "pluie", "puissance": 0.8, "desc": "Volée de flèches. Affecte tous les ennemis."},
	{"id": "pillage", "nom": "Pillage", "cout": 0, "type": "pillage", "desc": "Dérobe une potion ou une fiole de mana à un ennemi. Gratuit."},
]

## soin : PV rendus ; mana : mana rendu ; antidote : soigne le venin (en combat).
const OBJETS: Dictionary = {
	"potion": {"nom": "Potion", "soin": 15, "desc": "Restaure 15 PV à un allié."},
	"fiole": {"nom": "Fiole de mana", "mana": 8, "desc": "Restaure 8 PM à un allié."},
	"antidote": {"nom": "Antidote", "antidote": true, "desc": "Soigne le venin d'un allié."},
}

## Équipement : type ("arme", "armure", "accessoire"), qui peut le porter ("zylrak", "ysolde" ou
## "tous"), bonus ajoutés aux caractéristiques (attaque, defense, magie, vitesse).
const EQUIPEMENTS: Dictionary = {
	"epee_ordre": {"nom": "Épée de l'Ordre", "type": "arme", "pour": "zylrak", "bonus": {"attaque": 1},
		"desc": "L'épée des Ashwardens, trempée dans la flamme de l'Ordre."},
	"cuir_ashwarden": {"nom": "Cuir d'Ashwarden", "type": "armure", "pour": "zylrak", "bonus": {"defense": 1},
		"desc": "Cuir renforcé de plaques de métal, usé par les routes."},
	"arc_frene": {"nom": "Arc de frêne", "type": "arme", "pour": "ysolde", "bonus": {"attaque": 1},
		"desc": "Léger et précis. Ysolde l'a taillé elle-même."},
	"brigandine": {"nom": "Brigandine légère", "type": "armure", "pour": "ysolde", "bonus": {"defense": 1},
		"desc": "Une veste de toile doublée de petites plaques d'acier : elle ne gêne pas le tir."},
	"anneau_marchand": {"nom": "Anneau du marchand", "type": "accessoire", "pour": "tous", "bonus": {"vitesse": 2},
		"desc": "Un anneau d'argent trouvé sous les caisses du chariot. Il porte le sceau d'une guilde marchande."},
	"talisman_cendres": {"nom": "Talisman des Cendres", "type": "accessoire", "pour": "zylrak", "bonus": {"magie": 2},
		"desc": "Un médaillon noirci, frappé de la flamme de l'Ordre. Il chauffe au contact de la peau."},
	"carquois_tresse": {"nom": "Carquois tressé", "type": "accessoire", "pour": "ysolde", "bonus": {"attaque": 1, "vitesse": 1},
		"desc": "Un carquois de cuir tressé, léger : les flèches viennent toutes seules sous les doigts."},
	"cotte_mailles": {"nom": "Cotte de mailles", "type": "armure", "pour": "zylrak", "bonus": {"defense": 2},
		"desc": "Une cotte de mailles un peu rouillée, oubliée dans les ruines. Lourde, mais elle tient."},
	"lame_braise": {"nom": "Lame de braise", "type": "arme", "pour": "zylrak", "bonus": {"attaque": 3},
		"desc": "Forgée par le forgeron d'Eclatvin dans la pierre-de-braise de la grotte. La lame garde une lueur rouge, comme un charbon sous la cendre."},
	"caillou_pepin": {"nom": "Caillou porte-bonheur", "type": "accessoire", "pour": "tous", "bonus": {"defense": 1, "vitesse": 1},
		"desc": "Un caillou percé d'un trou, poli par des années de poche. Pépin jure qu'il porte bonheur : c'est son trésor."},
	"ruban_brenna": {"nom": "Ruban de Brenna", "type": "accessoire", "pour": "tous", "bonus": {"magie": 1, "vitesse": 1},
		"desc": "Un ruban de soie bleue, élimé, qui appartenait à la mère de Brenna et d'Aldric. Il porte chance à ceux qui reviennent."},
	"amulette_yrenn": {"nom": "Amulette des Yrenn", "type": "accessoire", "pour": "tous", "bonus": {"magie": 1, "defense": 1},
		"desc": "Une pierre turquoise sertie d'argent, gravée d'une lune. Elle luit faiblement dans le noir."},
}
const SLOTS := ["arme", "armure", "accessoire"]
const SLOT_NAMES := {"arme": "Arme", "armure": "Armure", "accessoire": "Accessoire"}
const STAT_NAMES := {"attaque": "Attaque", "defense": "Défense", "magie": "Magie", "vitesse": "Vitesse"}

## Ce qu'Ysolde peut dérober aux monstres (Pillage) : [objet, poids].
const BUTIN := [["potion", 3], ["fiole", 2]]

## Traduction des catalogues (utilise Locales si disponible)
static func get_signes() -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	for signe in SIGNES:
		var translated = signe.duplicate()
		if Locales:
			translated["nom"] = Locales.get_text("name_%s" % signe.id)
			translated["desc"] = Locales.get_text("desc_%s" % signe.id)
		result.append(translated)
	return result

static func get_talents() -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	for talent in TALENTS:
		var translated = talent.duplicate()
		if Locales:
			translated["nom"] = Locales.get_text("name_%s" % talent.id)
			translated["desc"] = Locales.get_text("desc_%s" % talent.id)
		result.append(translated)
	return result

static func get_objets() -> Dictionary:
	var result: Dictionary = {}
	for id in OBJETS:
		var obj = OBJETS[id].duplicate()
		if Locales:
			obj["nom"] = Locales.get_text("name_%s" % id)
			obj["desc"] = Locales.get_text("desc_%s" % id)
		result[id] = obj
	return result

static func get_equipements() -> Dictionary:
	var result: Dictionary = {}
	for id in EQUIPEMENTS:
		var equip = EQUIPEMENTS[id].duplicate(true)
		if Locales:
			equip["nom"] = Locales.get_text("name_%s" % id)
			equip["desc"] = Locales.get_text("desc_%s" % id)
		result[id] = equip
	return result

static func get_slot_name(slot: String) -> String:
	if Locales:
		return Locales.get_text("slot_%s" % slot)
	return SLOT_NAMES.get(slot, slot)

static func get_stat_name(stat: String) -> String:
	if Locales:
		return Locales.get_text("stat_%s" % stat)
	return STAT_NAMES.get(stat, stat)
