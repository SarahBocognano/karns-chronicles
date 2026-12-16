extends FenetreParchemin
class_name PanneauContratsUI

## Le panneau des contrats (voir scripts/contrats.gd) : les affiches à gauche, le détail à droite.
## Entrée sur un contrat : « Accepter / Plus tard ». Un contrat accepté passe dans le journal.

func _ready() -> void:
	super._ready()
	set_title(tr("Panneau des contrats"))
	set_side(tr("%d écus") % PlayerData.ecus)
	_run.call_deferred()

func _run() -> void:
	if not Contrats.board_open():
		set_footer(Tactile.hint(tr("Entrée  ·  Suppr  fermer")))
		ink(tr("Le panneau est vide."), 32, Vector2(60, 60), UiKit.INK_GOLD)
		ink(tr("Quelques clous rouillés, des bouts de papier arrachés... Rien d'intéressant pour l'instant."), 26, Vector2(60, 130), UiKit.INK, 720)
		await wait_key()
		close()
		return
	set_footer(Tactile.hint(tr("↑ ↓  choisir      Entrée  lire / accepter      Suppr  fermer")))
	list.moved.connect(_show)
	while true:
		_refresh_list()
		_show(list.index)
		var i: int = await list.choose()
		if i < 0:
			break
		var c: Dictionary = Contrats.LIST[i]
		if Contrats.accepted(c.id):
			continue
		var answer: int = await ask([tr("Accepter le contrat"), tr("Plus tard")], Vector2(60, CARD_SIZE.y - 120))
		if answer == 0:
			PlayerData.set_flag(Contrats.flag_for(c.id), true)
	close()

func _refresh_list() -> void:
	var names: Array = []
	for c in Contrats.LIST:
		names.append(("✓ " if Contrats.accepted(c.id) else "") + tr(c.titre))
	list.set_entries(names)

func _show(k: int) -> void:
	clear_card()
	var c: Dictionary = Contrats.LIST[k]
	ink(tr(c.titre), 34, Vector2(60, 40), UiKit.INK_GOLD)
	ink(tr("Commanditaire : %s") % tr(c.commanditaire), 24, Vector2(62, 96), UiKit.INK_SOFT)
	ink(tr("Lieu : %s") % tr(c.lieu), 24, Vector2(62, 128), UiKit.INK_SOFT)
	ink(tr("Récompense : %s") % tr(c.recompense), 24, Vector2(62, 160), UiKit.INK_SOFT)
	ink(tr(c.texte), 26, Vector2(60, 214), UiKit.INK, 720)
	if Contrats.accepted(c.id):
		ink(tr("Contrat accepté : voir le journal du grimoire."), 24, Vector2(60, CARD_SIZE.y - 80), UiKit.INK_GOLD)
