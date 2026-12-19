extends Node

## Lecteur de musique du jeu (autoload « Musique ») : fondu enchaîné d'un morceau à l'autre,
## et pendant un combat, la musique de la carte est mise de côté puis reprend là où elle en était.
## Un petit bouton en haut à droite de l'écran coupe ou remet la musique (bus audio « Musique »).

## Durée des fondus, en secondes.
const FADE := 0.8
## Volume de la musique (en décibels ; 0 = volume du fichier).
const VOLUME_DB := -6.0
const SILENCE_DB := -40.0
const BUS := "Musique"
## Écart entre le bouton et les bords de l'écran (même marge que la mini-carte).
const BUTTON_MARGIN := Vector2(26, 22)

var current: AudioStream
var _player: AudioStreamPlayer
var _fading_out: Array[AudioStreamPlayer] = []
var _saved: AudioStream
var _saved_position := 0.0

var _button: BoutonSon
var _grimoire_button: BoutonGrimoire

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	if AudioServer.get_bus_index(BUS) == -1:
		AudioServer.add_bus()
		AudioServer.set_bus_name(AudioServer.bus_count - 1, BUS)
		AudioServer.set_bus_send(AudioServer.bus_count - 1, "Master")
	var layer := CanvasLayer.new()
	layer.layer = 41
	add_child(layer)
	_button = BoutonSon.new()
	layer.add_child(_button)
	_button.anchor_left = 1.0
	_button.anchor_right = 1.0
	_button.offset_left = -BoutonSon.SIZE - BUTTON_MARGIN.x
	_button.offset_right = -BUTTON_MARGIN.x
	_button.offset_top = BUTTON_MARGIN.y
	_button.offset_bottom = BUTTON_MARGIN.y + BoutonSon.SIZE
	_button.toggled_mute.connect(func(): set_muted(not is_muted()))
	# Rappel du grimoire (Espace), juste à gauche du bouton du son ; masqué avec lui pendant l'intro.
	_grimoire_button = BoutonGrimoire.new()
	layer.add_child(_grimoire_button)
	_grimoire_button.anchor_left = 1.0
	_grimoire_button.anchor_right = 1.0
	_grimoire_button.offset_right = _button.offset_left - 12.0
	_grimoire_button.offset_left = _grimoire_button.offset_right - BoutonGrimoire.WIDTH
	_grimoire_button.offset_top = BUTTON_MARGIN.y
	_grimoire_button.offset_bottom = BUTTON_MARGIN.y + BoutonGrimoire.HEIGHT

## Coupe (true) ou remet (false) la musique ; les morceaux continuent de défiler en silence.
func set_muted(value: bool) -> void:
	AudioServer.set_bus_mute(AudioServer.get_bus_index(BUS), value)
	var sons := get_node_or_null("/root/Sons")
	if sons:
		sons.set_muted(value)   # le bouton coupe aussi les bruitages
	_button.muted = value

## Affiche ou cache le bouton du son (caché pendant l'intro).
func set_button_visible(value: bool) -> void:
	_button.visible = value

func is_muted() -> bool:
	return AudioServer.is_bus_mute(AudioServer.get_bus_index(BUS))

## Joue `stream` en boucle, en fondu depuis le morceau en cours (rien ne change si c'est déjà lui).
func play(stream: AudioStream, fade := FADE, from_position := 0.0) -> void:
	if stream == null:
		stop(fade)
		return
	if stream == current and _player and _player.playing:
		return
	_fade_out_current(fade)
	if stream is AudioStreamMP3 or stream is AudioStreamOggVorbis:
		stream.loop = true
	current = stream
	_player = AudioStreamPlayer.new()
	_player.bus = BUS
	_player.stream = stream
	_player.volume_db = SILENCE_DB if fade > 0.0 else VOLUME_DB
	add_child(_player)
	_player.play(from_position)
	if fade > 0.0:
		create_tween().tween_property(_player, "volume_db", VOLUME_DB, fade).set_trans(Tween.TRANS_SINE)

## Arrête la musique en fondu.
func stop(fade := FADE) -> void:
	_fade_out_current(fade)
	current = null
	_player = null

func is_playing() -> bool:
	return _player != null and _player.playing

## Début de combat : met la musique de la carte de côté et lance celle du combat.
func start_battle(stream: AudioStream) -> void:
	_saved = current
	_saved_position = _player.get_playback_position() if is_playing() else 0.0
	play(stream, 0.4)

## Fin de combat : reprend la musique de la carte là où elle en était (ou se tait s'il n'y en avait pas).
func end_battle() -> void:
	if _saved:
		play(_saved, FADE, _saved_position)
	else:
		stop(FADE)
	_saved = null

func _fade_out_current(fade: float) -> void:
	if _player == null:
		return
	var old := _player
	_fading_out.append(old)
	if fade <= 0.0:
		old.queue_free()
		return
	var tw := create_tween()
	tw.tween_property(old, "volume_db", SILENCE_DB, fade).set_trans(Tween.TRANS_SINE)
	tw.tween_callback(func():
		_fading_out.erase(old)
		old.queue_free())
