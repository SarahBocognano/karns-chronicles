extends Control
class_name BoutonGrimoire

## Pastille en haut à droite, à gauche du bouton du son : un livre fermé et la touche « Espace »,
## pour dire aux joueurs au clavier que le grimoire existe. Un clic l'ouvre aussi.
## Elle disparaît sur téléphone/tablette (le bouton Grimoire des contrôles tactiles le remplace),
## et quand le grimoire ne peut pas s'ouvrir (dialogue, combat, menu déjà ouvert…).

const HEIGHT := 56.0
const WIDTH := 178.0
const PLATE := Color("#1a1410", 0.78)
const GOLD := Color("#f2c14e")
const CREAM := Color("#f4e6c4")
const COVER := Color("#7a3b2e")

var _hover := false
var _key: Label

func _ready() -> void:
	custom_minimum_size = Vector2(WIDTH, HEIGHT)
	size = custom_minimum_size
	mouse_filter = Control.MOUSE_FILTER_STOP
	mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	tooltip_text = tr("Grimoire")
	_key = UiKit.label(tr("Espace"), 24, CREAM)
	_key.add_theme_constant_override("outline_size", 0)
	_key.position = Vector2(66, 0)
	_key.size = Vector2(WIDTH - 66 - 14, HEIGHT)
	_key.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_key.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_key.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_key)
	mouse_entered.connect(func(): _hover = true; queue_redraw())
	mouse_exited.connect(func(): _hover = false; queue_redraw())

func _process(_delta: float) -> void:
	var tactile := get_node_or_null("/root/Tactile")
	var show: bool = not (tactile and tactile.get("_active")) and MenuPause._can_open() and not MenuPause.is_open
	if show != visible:
		visible = show

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		accept_event()
		if MenuPause._can_open():
			MenuPause.open()

func _draw() -> void:
	var gold := GOLD if _hover else GOLD.darkened(0.25)
	# plaque arrondie
	var plate := StyleBoxFlat.new()
	plate.bg_color = PLATE
	plate.border_color = gold
	plate.set_border_width_all(3)
	plate.set_corner_radius_all(int(HEIGHT / 2.0))
	draw_style_box(plate, Rect2(Vector2.ZERO, size))
	# livre fermé : couverture, tranche de pages, dos et fermoir
	var o := Vector2(20, HEIGHT / 2.0 - 15)
	draw_rect(Rect2(o + Vector2(3, 3), Vector2(26, 30)), CREAM)            # pages
	draw_rect(Rect2(o, Vector2(26, 30)), COVER)                            # couverture
	draw_rect(Rect2(o, Vector2(6, 30)), COVER.darkened(0.35))              # dos
	draw_rect(Rect2(o + Vector2(10, 8), Vector2(12, 4)), gold)             # titre
	draw_rect(Rect2(o + Vector2(10, 16), Vector2(8, 2)), gold.darkened(0.2))
	# touche du clavier autour de « Espace »
	var key := StyleBoxFlat.new()
	key.bg_color = Color(1, 1, 1, 0.10)
	key.border_color = CREAM if _hover else CREAM.darkened(0.3)
	key.set_border_width_all(2)
	key.border_width_bottom = 4
	key.set_corner_radius_all(6)
	draw_style_box(key, Rect2(Vector2(66, 10), Vector2(WIDTH - 66 - 14, HEIGHT - 20)))
