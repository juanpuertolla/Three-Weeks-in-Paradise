extends Node2D

@export var crt_rect: ColorRect
const SCREEN_WIDTH := 256
const SCREEN_HEIGHT := 192
const MOBILE_SCREEN_WIDTH := 372
const MOBILE_SCREEN_HEIGHT := 192
const MOBILE_LEFT_PANEL := 58
var crt_levels := [0.0, 0.5, 0.66, 0.75, 0.88, 1.0]
var crt_level_index := 2
var crt_level_label: Label
var crt_level_tween: Tween
var current_room_id := 0
var loading := false
# MENÚ Y VIDAS
var transicion_menta_background: Sprite2D = null
var transicion_menta_background_viejo: Sprite2D = null
var transicion_menta_background_timer := 0.0
const TRANSICION_MENTA_DURACION := 0.7
var transicion_agua_background: Sprite2D = null
var transicion_agua_background_viejo: Sprite2D = null
var transicion_agua_background_timer := 0.0
const TRANSICION_AGUA_DURACION := 1.0
var menu_activo := true
var pantalla_carga_activa := true
var juego_iniciado := false
var inicio_inicial := true
var vidas := 5
var game_over := false
var texto_game_over: RichTextLabel = null
var fondo_game_over: ColorRect = null
var progreso_original: AnimatedSprite2D = null
var progreso: AnimatedSprite2D = null
var progreso_iniciado:= false
var porcentaje_progreso := 0
var pantalla_final_activa := false
var congratulations_final: Label = null
var isla_final: Sprite2D = null
var barco_final: Sprite2D = null
var solved_final: Label = null
var congratulations_1: Label = null
var congratulations_2: Label = null
var congratulations_3: Label = null
var ribbit_label: Label = null
var ribbit_animando := false
var ribbit_saliendo := false
var wilma_label: Label = null
var wilma_animando := false
var wilma_saliendo := false
var entrada_tienda_label: Label = null
var entrada_tienda_animando := false
var entrada_tienda_saliendo := false
var tapon_area: Area2D = null
var tapon_area_activa:= false
var tapon_resuelto:= false
var coche_label: Label = null
var coche_animando := false
var coche_saliendo := false
var cocodrilo_label: Label = null
var cocodrilo_animando := false
var cocodrilo_saliendo := false
var herbert_label: Label = null
var herbert_animando := false
var herbert_saliendo := false
var cueva_label: Label = null
var cueva_animando := false
var cueva_saliendo := false
var bosque_frio_label: Label = null
var bosque_frio_animando := false
var bosque_frio_saliendo := false
var bosque_frio_terminado := false
var pavo_label: Label = null
var pavo_animando := false
var pavo_saliendo := false
var cangrejo_label: Label = null
var cangrejo_animando := false
var cangrejo_saliendo := false
var cangrejo_texto_activado := false
var pie1_overlay: AnimatedSprite2D = null
var pie2_overlay: AnimatedSprite2D = null
var tiempo_inactividad_pies := 0.0
const TIEMPO_INACTIVIDAD_PIES := 8.0
@onready var menu_layer: Node2D = $RoomContainer/Menu
@onready var pantalla_carga: Sprite2D = $RoomContainer/Menu/pantalla_carga
@onready var menu: Sprite2D = $RoomContainer/Menu/menu
var last_entrance := ""
var exits_enabled := false
var enter_exit_active: Area2D = null
var enter_exit_target_room := 0
var enter_exit_entrance := ""
var enter_key_released := true
# ==========================================
# CONTROLES TÁCTILES ANDROID
# ==========================================
var movil_tecla_1_pressed := false
var movil_tecla_2_pressed := false
var movil_1_button: TextureButton = null
var movil_2_button: TextureButton = null
var movil_f10_button: TextureButton = null
var movil_activo := false
var movil_left_pressed := false
var movil_right_pressed := false
var movil_up_pressed := false
var movil_movimiento_touch_id := -1
var movil_jump_pressed := false
var movil_use_pressed := false
var movil_menu_pressed := false
var movil_music_pressed := false
var movil_left_button: TextureButton = null
var movil_right_button: TextureButton = null
var movil_up_button: TextureButton = null
var movil_jump_button: TextureButton = null
var movil_use_button: TextureButton = null
var movil_menu_button: TextureButton = null
var movil_music_button: TextureButton = null
var key_1_released := true
var key_2_released := true
var bloquear_recogida := false
var bloquear_recogida2 := false
# PARTIDA GUARDADA
const SAVE_FILE := "user://partida_guardada.json"
const SAVE_VERSION := 1
var object_key_imagen :=""
@onready var background_layer: Node2D = $RoomContainer/Background
@onready var objects_layer: Node2D = $RoomContainer/Objects
@onready var player: CharacterBody2D = $RoomContainer/Actors/Player
@onready var collisions_layer: Node2D = $RoomContainer/Collisions
@onready var overlay_layer: Node2D = $RoomContainer/Overlay
@onready var capa1_layer: Node2D = $RoomContainer/capa1
@onready var capa2_layer: Node2D = $RoomContainer/capa2
@onready var top_layer: Node2D = $RoomContainer/Top
@onready var textos_layer: Node2D = $RoomContainer/textos
var vida1: Sprite2D = null  
var vida2: Sprite2D = null  
var vida3: Sprite2D = null  
var vida4: Sprite2D = null 
var fondo_area: Area2D = null 
var zona_puerta := false
var suelo_playa: StaticBody2D = null
var suelo_playa_siempre: StaticBody2D = null
var estrellas: AnimatedSprite2D = null
var ouch: AnimatedSprite2D = null
var geiser: AnimatedSprite2D = null
var geiser_area: Area2D = null
var geiser_area_creada := false
var geiser_timer: Timer = null
var geiser_aguila: AnimatedSprite2D = null
var ascensor: StaticBody2D = null
const ASCENSOR_Y_INICIAL := 121.0
const ASCENSOR_Y_MAXIMO := 16.0
const ASCENSOR_SPEED := 80.0
var ascensor_y_anterior := 121.0
var ascensor2: StaticBody2D = null
const ASCENSOR2_Y_INICIAL := 126.0
const ASCENSOR2_Y_MAXIMO := 64.0
const ASCENSOR2_SPEED := 80.0
var ascensor2_y_anterior := 126.0
var choza_sola_area: Area2D = null
var choza_sola_area_activa := true
var cangrejo_playa: AnimatedSprite2D = null
var cangrejo_area: Area2D = null
var cangrejo_area_activa := false
var cangrejo_area_creada :=true
var cangrejo_derrotado := false
var fuego_herbert_derrotado := false
var fuego_palos_derrotado:= false
var fuego_fuelle_derrotado:= false
var fuego_herreria: AnimatedSprite2D = null
var fuego_herreria_area: Area2D = null
var fuego_herreria_area_activa := false
var fuego_herbert: AnimatedSprite2D = null
var fuego_herbert_area: Area2D = null
var fuego_herbert_area_activa := false
var juego_pausado := true
# MÚSICA
var musica_menu: AudioStreamPlayer = null
var efecto_menu: AudioStreamPlayer = null
var musica_juego: AudioStreamPlayer = null
var musica_juego_pausada := false
var musica_juego_iniciada := false
var efecto_paso_activo := false
var efecto_coger_dejar: AudioStreamPlayer = null
var efecto_completar: AudioStreamPlayer = null
var efecto_rayo: AudioStreamPlayer = null
var efecto_leon: AudioStreamPlayer = null
var efecto_morir: AudioStreamPlayer = null
var efecto_paso: AudioStreamPlayer = null
var efecto_escalar: AudioStreamPlayer = null
# BUCLE DE EFECTOS DE JUNGLA DEL MENÚ
var jungla_reproducciones_restantes := 0
var jungla_pausa_timer := 0.0
var jungla_en_pausa := false
var antorcha1: AnimatedSprite2D = null
var antorcha2: AnimatedSprite2D = null
var cola_leon: AnimatedSprite2D = null
var cola_leon_area: Area2D = null
var cola_leon_area_activa := false
var cola_leon_derrotado:= false
var indio_totem: AnimatedSprite2D = null
var indio_totem_area_activa := false
var indio_totem_derrotado:= false
var nube_totem: Sprite2D = null
var rayo_totem: Sprite2D = null
var rayo_totem_area: Area2D = null
var rayo_totem_area_activa := false
var rayo_totem_timer: Timer = null
var rayo_totem_room := room_ids["totem"]
var nube_totem_inicializada := false
const NUBE_TOTEM_SPEED := 16.0
var pincho_area: Area2D = null
var pincho_area_activa := false
var gota: AnimatedSprite2D = null
var gota_area_activa := false
var gota_cayendo := false
var concha_llena := false
var menta_area: Area2D = null
var menta_area_activa := false
var menta_resuelta := false
var muro_pozo: Sprite2D = null
var agujero_area_activa := false
var agujero_resuelta := false
var armario: Sprite2D = null
var armario_area_activa := false
var armario_resuelta := false
var botella_area_activa := false
var botella_resuelta := false
var botella_trigger_creado := false
var coche_area_activa := false
var hacha_resuelta := false
var coche_trigger_creado := false
var nido: Sprite2D = null
var herbert1: Sprite2D = null
var herbert2: Sprite2D = null
var wilma1: Sprite2D = null
var wilma_resuelta := false
var wilma_area_activa := false
var wilma_trigger: Area2D = null
var wilma2: Sprite2D = null
var indio_wilma: Sprite2D = null 
var indio_wilma_derrotado = false
var liana_wilma: Sprite2D = null
var caracol: AnimatedSprite2D = null
var caracol_area: Area2D = null
var caracol_area_activa := false
var caracol_area_creada := false
var muerte_iniciada := false
var indio1: AnimatedSprite2D = null
var indio1_area: Area2D = null
var indio1_area_activa := false
var indio1_area_creada := false
var indio1_room := room_ids["totem"]
const INDIO1_SPEED := 28.0
var indio1_direccion := -1.0
var indio1_inicializado := false
var indio1_golpes := 0
# FLECHA DEL ARCO
var flecha: Sprite2D = null
var flecha_direccion := 0
var flecha_activa := false
var flecha_cooldown := 0.0
const FLECHA_SPEED := 120.0
const FLECHA_COOLDOWN := 2.0
var pez1 :AnimatedSprite2D = null
var pez1_area: Area2D = null
var pez1_area_activa := false
var pez2 :AnimatedSprite2D = null
var pez2_area: Area2D = null
var pez2_area_activa := false
var pez3 :AnimatedSprite2D = null
var pez3_area: Area2D = null
var pez3_area_activa := false
var pez4 :AnimatedSprite2D = null
var pez4_area: Area2D = null
var pez4_area_activa := false
var cab1 :AnimatedSprite2D = null
var cab1_area: Area2D = null
var cab1_area_activa := false
var cab2 :AnimatedSprite2D = null
var cab2_area: Area2D = null
var cab2_area_activa := false
var cab3 :AnimatedSprite2D = null
var cab3_area: Area2D = null
var cab3_area_activa := false
var cab4 :AnimatedSprite2D = null
var cab4_area: Area2D = null
var cab4_area_activa := false
var mur1 :AnimatedSprite2D = null
var mur1_area: Area2D = null
var mur1_area_activa := false
var mur2 :AnimatedSprite2D = null
var mur2_area: Area2D = null
var mur2_area_activa := false
var mur3 :AnimatedSprite2D = null
var mur3_area: Area2D = null
var mur3_area_activa := false
var abe1 :AnimatedSprite2D = null
var abe1_area: Area2D = null
var abe1_area_activa := false
var abe2 :AnimatedSprite2D = null
var abe2_area: Area2D = null
var abe2_area_activa := false
var abe3 :AnimatedSprite2D = null
var abe3_area: Area2D = null
var abe3_area_activa := false
const abejas_SPEED := 16.0
var abe1_direccion := Vector2(-1, -1)
var abe2_direccion := Vector2(-1, -1)
var abe3_direccion := Vector2(1, 1)
var ojo1: AnimatedSprite2D = null
var ojo2: AnimatedSprite2D = null
var ojo3: AnimatedSprite2D = null
var ojo4: AnimatedSprite2D = null
var rana: AnimatedSprite2D = null
# CONTROL ANIMACIONES OJOS DEL BOSQUE
var ojos_timer := 0.0
var ojos_fase := 0
# CONTROL ANIMACIÓN RANA
var rana_timer := 0.0
var rana_reproducciones_restantes := 0
var rana_en_espera := false
var leon1_area: Area2D = null
var leon1_area_activa := false
var leon2_area: Area2D = null
var leon2_area_activa := false
var canibal_area: Area2D = null
var canibal_area_activa := false
var pavo_area: Area2D = null
var pavo_area_activa := false
var pavo_muerte_activa := false
var cocodrilo_area: Area2D = null
var cocodrilo_area_activa := false
var burbu1 :AnimatedSprite2D = null
var burbu1_area: Area2D = null
var burbu1_area_activa := false
var burbu2 :AnimatedSprite2D = null
var burbu2_area: Area2D = null
var burbu2_area_activa := false
var burbu3 :AnimatedSprite2D = null
var burbu3_area: Area2D = null
var burbu3_area_activa := false
var burbu4 :AnimatedSprite2D = null
var burbu4_area: Area2D = null
var burbu4_area_activa := false
var arana: Sprite2D = null
var arana_area: Area2D = null
var arana_area_activa := false
var arana_direccion := Vector2(1,0)
const arana_SPEED := 60.0
var arana_temblor_timer: Timer = null
var arana_posicion_original_x: float
var arana_temblor_direccion: int = 0
var arana_estaba_muerta := false
var arana_tembla_por_pecera := false
var arena: Sprite2D = null
# MOVIMIENTO BURBUJAS
const BURBUJAS_SPEED := 12.0
const BURBUJA_PLAYER_SPEED := 36.0
const BURBUJA_PLAYER_OFFSET_Y := 22.0
var burbuja_player: Sprite2D = null
var burbu1_direccion := Vector2(1, -1)
var burbu2_direccion := Vector2(-1, -1)
var burbu3_direccion := Vector2(-1, -1)
var burbu4_direccion := Vector2(1, -1)
var bocacocodrilo: AnimatedSprite2D = null
var bocacocodrilo_muerte_activa := false
var sad: AnimatedSprite2D = null
var aguila: Sprite2D = null
var aguila_area: Area2D = null
var aguila_activa := false
# ROCAS DE LA CUEVA
var rocas_cueva: Node2D = null
const ROCAS_CUEVA_GRANDES := 3
const ROCAS_CUEVA_PEQUENAS := 3
const ROCA_CUEVA_Y_INICIAL := 8.0
const ROCA_CUEVA_Y_FINAL := 112.0
const ROCA_CUEVA_VELOCIDAD_MIN := 25.0
const ROCA_CUEVA_VELOCIDAD_MAX := 70.0
# MOVIMIENTO DE LOS PECES
const PECES_SPEED := 16.0
var pez1_direccion := Vector2(1, -1)
var pez2_direccion := Vector2(-1, -1)
var pez3_direccion := Vector2(-1, -1)
var pez4_direccion := Vector2(1, -1)
# MOVIMIENTO DE LOS caballitos
const CABALLITOS_SPEED := 16.0
var cab1_direccion := Vector2(1, -1)
var cab2_direccion := Vector2(-1, -1)
var cab3_direccion := Vector2(-1, -1)
const MURCIELAGOS_SPEED := 16.0
var mur1_direccion := Vector2(-1, -1)
var mur2_direccion := Vector2(-1, -1)
var mur3_direccion := Vector2(1, 1)
# ESTADOS DE LOS OBJETOS
const objeto_en_pantalla := "pantalla"
const objeto_bolsillo_1 := "bolsillo_1"
const objeto_bolsillo_2 := "bolsillo_2"
const objeto_no_disponible := "no_disponible"
var cubo_activado_por_geiser := false
var pincho_activado := false
# BOLSILLOS DE WALLY
var bolsillo_1 := ""
var bolsillo_2 := ""
var bolsillo_sprite_1: Sprite2D = null
var bolsillo_sprite_2: Sprite2D = null
var bolsillo_escrito_sprite_1: Sprite2D = null
var bolsillo_escrito_sprite_2: Sprite2D = null
# OBJETO SOBRE EL QUE ESTÁ WALLY
var objeto_activo: Area2D = null
# DATOS DE LOS OBJETOS
var objetos := {
	"agujero": {"nombre": "agujero","id": 0,"texto1": "agujero","texto2": "","pantalla": room_ids["bosque_frio"],
		"posicion_x": 88,"posicion_y": 112,"estado": objeto_no_disponible},
	"espinacas": {"nombre": "espinacas","id": 1,"texto1": "espinacas","texto2": "","pantalla": room_ids["peces"],
		"posicion_x": 128,"posicion_y": 112,"estado": objeto_no_disponible},
	"huevo": {"nombre": "huevo","id": 2,"texto1": "huevo","texto2": "","pantalla": room_ids["pavo"],
		"posicion_x": 12,"posicion_y": 112,"estado": objeto_en_pantalla},
	"pecera": {"nombre": "pecera","id": 3,"texto1": "pecera","texto2": "","pantalla": room_ids["elefante"],
		"posicion_x": 214,"posicion_y": 112,"estado": objeto_en_pantalla},
	"hacha": {"nombre": "hacha","id": 4,"texto1": "hacha","texto2": "hacha_afilada","pantalla": room_ids["abejas"],
		"posicion_x": 84,"posicion_y": 112,"estado": objeto_en_pantalla},
	"llave_esqueleto": {"nombre": "llave_esqueleto","id": 5,"texto1": "llave_esqueleto","texto2": "",
		"pantalla": room_ids["arana"],"posicion_x": 56,"posicion_y": 112,"estado": objeto_en_pantalla},
	"concha": {"nombre": "concha","id": 6,"texto1": "concha","texto2": "concha_llena","pantalla": room_ids["choza"],
		"posicion_x": 84,"posicion_y": 104,"estado": objeto_no_disponible},
	"fuelle": {"nombre": "fuelle","id": 7,"texto1": "fuelle","texto2": "","pantalla": room_ids["pozo"],
		"posicion_x": 136,"posicion_y": 72,"estado": objeto_en_pantalla},
	"cubo": {"nombre": "cubo","id": 8,"texto1": "cubo","texto2": "cubo_lleno","pantalla":  room_ids["choza"],
		"posicion_x": 160,"posicion_y": 112,"estado": objeto_en_pantalla},
	"sandalias": {"nombre": "sandalias","id": 9,"texto1": "sandalias","texto2": "","pantalla": room_ids["tienda"],
		"posicion_x": 126,"posicion_y": 112,"estado": objeto_en_pantalla},
	"pincho": {"nombre": "pincho","id": 10,"texto1": "pincho","texto2": "","pantalla": room_ids["herbert"],
		"posicion_x": 207,"posicion_y": 112,"estado": objeto_en_pantalla},
	"pinza": {"nombre": "pinza","id": 11,"texto1": "pinza","texto2": "","pantalla": room_ids["playa_cangrejo"],
		"posicion_x": 152,"posicion_y": 112,"estado": objeto_no_disponible},
	"botella": {"nombre": "botella","id": 12,"texto1": "botella","texto2": "botella_llena","pantalla": room_ids["pozo5"],
		"posicion_x": 154,"posicion_y": 105,"estado": objeto_en_pantalla},
	"cenizas": {"nombre": "cenizas","id": 13,"texto1": "cenizas","texto2": "","pantalla": room_ids["herreria"],
		"posicion_x": 64,"posicion_y": 104,"estado": objeto_no_disponible},
	"arcoflechas": {"nombre": "arcoflechas","id": 14,"texto1": "arcoflechas","texto2": "","pantalla": room_ids["aguila"],
		"posicion_x": 103,"posicion_y": 50,"estado": objeto_en_pantalla},
	"menta": {"nombre": "menta","id": 15,"texto1": "menta","texto2": "","pantalla": room_ids["entrada_tienda"],
		"posicion_x": 80,"posicion_y": 112,"estado": objeto_en_pantalla},
	"puding": {"nombre": "puding","id": 16,"texto1": "puding","texto2": "","pantalla": room_ids["ventana_playa"],
		"posicion_x": 124,"posicion_y": 72,"estado": objeto_en_pantalla},
	"palos": {"nombre": "palos","id": 17,"texto1": "palos","texto2": "","pantalla": room_ids["cocodrilo"],
		"posicion_x": 136,"posicion_y": 112,"estado": objeto_en_pantalla},
	"sacacorchos": {"nombre": "sacacorchos","id": 18,"texto1": "sacacorchos","texto2": "","pantalla": room_ids["herreria"],
		"posicion_x": 186,"posicion_y": 112,"estado": objeto_en_pantalla},
	"bolso_wilma": {"nombre": "bolso_wilma","id": 19,"texto1": "bolso_wilma","texto2": "","pantalla": room_ids["playa"],
		"posicion_x": 132,"posicion_y": 112,"estado": objeto_en_pantalla}
	}
# null = no hay salida
# IDS DE HABITACIONES ESPECIALES
const room_ids := {"elefante": 0,"bosque": 6,"abejas": 7,"herbert": 8,"cocodrilo": 9,"bosque_frio": 10,"bosque2": 11,"choza": 1,
	"hierba_alta": 2,"totem": 3,"entrada_tienda": 4,"tienda": 5,"herreria": 100,"ventana_playa": 101,"estrella_david": 102,
	"pozo": 103,"arana": 104,"coche": 105,"geiser": 106,"playa_cangrejo": 107,"playa": 108,"peces": 109,"caballitos": 110,"cueva": 111,
	"wilma": 112,"pavo": 113,"aguila": 114,"pozo1": 131,"pozo2": 132,"pozo3": 133,"pozo4": 134,"pozo5": 135}
var rooms := {
	room_ids["wilma"]: {"left": room_ids["pavo"],"right": null},
	room_ids["pavo"]: {"left": null,"right": room_ids["wilma"]},
	room_ids["arana"]: {"left": null,"right": room_ids["pozo"]},
	room_ids["pozo"]: {"left": room_ids["arana"],"right": room_ids["estrella_david"]},
	room_ids["herbert"]: {"left": null,"right": room_ids["abejas"]},
	room_ids["herreria"]: {"left": room_ids["ventana_playa"],"right": null,},
	room_ids["abejas"]: {"left": room_ids["herbert"],"right": room_ids["bosque"]},
	room_ids["cocodrilo"]: {"left": room_ids["bosque_frio"],"right": null},
	room_ids["bosque_frio"]: {"left": null,"right": room_ids["cocodrilo"]},
	room_ids["bosque2"]: {"left": null,"right": room_ids["cocodrilo"]},
	room_ids["bosque"]: {"left": room_ids["abejas"],"right": room_ids["elefante"]},
	room_ids["elefante"]: {"left": room_ids["bosque"],"right": room_ids["choza"]},
	room_ids["choza"]: {"left": room_ids["elefante"],"right": room_ids["hierba_alta"]},
	room_ids["hierba_alta"]: {"left": room_ids["choza"],"right": room_ids["totem"]},
	room_ids["totem"]: {"left": room_ids["hierba_alta"],"right": room_ids["entrada_tienda"]},
	room_ids["entrada_tienda"]: {"left": room_ids["totem"],"right": null},
	room_ids["tienda"]: {"left": room_ids["entrada_tienda"],"right": null},
	room_ids["ventana_playa"]: {"left": null,"right": room_ids["herreria"]},
	room_ids["estrella_david"]: {"left": room_ids["pozo"],"right": room_ids["coche"]},
	room_ids["coche"]: {"left": room_ids["estrella_david"],"right": room_ids["geiser"]},
	room_ids["geiser"]: {"left": room_ids["coche"],"right": room_ids["playa_cangrejo"]},
	room_ids["playa_cangrejo"]: {"left": room_ids["geiser"],"right": room_ids["playa"]},
	room_ids["playa"]: {"left": room_ids["playa_cangrejo"],"right": null},
	room_ids["peces"]: {"left": room_ids["caballitos"],"right": room_ids["caballitos"]},
	room_ids["caballitos"]: {"left": room_ids["peces"],"right": room_ids["peces"]},
	room_ids["cueva"]: {"left": null,"right": null},
	room_ids["pozo1"]: {"left": null,"right": null},
	room_ids["pozo2"]: {"left": null,"right": null},
	room_ids["pozo3"]: {"left": null,"right": null},
	room_ids["pozo4"]: {"left": null,"right": null},
	room_ids["pozo5"]: {"left": null,"right": null},
	room_ids["aguila"]: {"left": null,"right": null}}
func crear_musica() -> void:
	# MÚSICA DEL MENÚ
	musica_menu = AudioStreamPlayer.new()
	musica_menu.name = "MusicaMenu"
	musica_menu.stream = load("res://assets/music/melodia_principal_128k.ogg")
	musica_menu.autoplay = false
	musica_menu.finished.connect(
		func():
			musica_menu.play())
	add_child(musica_menu)
		# MÚSICA DEL MENÚ
	efecto_menu = AudioStreamPlayer.new()
	efecto_menu.name = "EfectoMenu"
	efecto_menu.stream = load("res://assets/sounds/efecto_jungla.ogg")
	efecto_menu.autoplay = false
	add_child(efecto_menu)
	# MÚSICA DEL JUEGO
	musica_juego = AudioStreamPlayer.new()
	musica_juego.name = "MusicaJuego"
	#musica_juego.stream = load("res://assets/music/bucle.3w.48k-RAPIDO.ogg")
	musica_juego.stream = load("res://assets/music/bucle.3w.48k.ogg")
	musica_juego.autoplay = false
	musica_juego.finished.connect(
		func():
			musica_juego.play())
	add_child(musica_juego)
	efecto_leon = AudioStreamPlayer.new()
	efecto_leon.name = "Sonidoleon"
	efecto_leon.stream = load("res://assets/sounds/efecto_leon.ogg")
	add_child(efecto_leon)
	efecto_morir = AudioStreamPlayer.new()
	efecto_morir.name = "Sonidomorir"
	efecto_morir.stream = load("res://assets/sounds/efecto_morir_lento.ogg")
	add_child(efecto_morir)
	efecto_paso = AudioStreamPlayer.new()
	efecto_paso.name = "Sonidopaso"
	var paso_stream = load("res://assets/sounds/efecto_paso.ogg")
	paso_stream.loop = true
	efecto_paso.stream = paso_stream
	add_child(efecto_paso)
	efecto_escalar = AudioStreamPlayer.new()
	efecto_escalar.name = "Sonidoescalar"
	var escalar_stream = load("res://assets/sounds/efecto_escalar2.ogg")
	escalar_stream.loop = true
	efecto_escalar.stream = escalar_stream
	add_child(efecto_escalar)
	efecto_rayo = AudioStreamPlayer.new()
	efecto_rayo.name = "Sonidorayo"
	efecto_rayo.stream = load("res://assets/sounds/efecto_rayo.ogg")
	add_child(efecto_rayo)
		# SONIDO COGER / DEJAR / INTERCAMBIAR
	efecto_coger_dejar = AudioStreamPlayer.new()
	efecto_coger_dejar.name = "SonidoCogerDejar"
	efecto_coger_dejar.stream = load("res://assets/sounds/coger-dejar.ogg")
	add_child(efecto_coger_dejar)
		# SONIDO DE COMPLETAR PROGRESO
	efecto_completar = AudioStreamPlayer.new()
	efecto_completar.name = "SonidoCompletar"
	efecto_completar.stream = load("res://assets/sounds/efecto_completar.ogg")
	add_child(efecto_completar)
func iniciar_bucle_jungla() -> void:
	jungla_reproducciones_restantes = randi_range(0, 4)
	jungla_pausa_timer = 0.0
	jungla_en_pausa = false
	if jungla_reproducciones_restantes > 0:
		efecto_menu.play()
		jungla_reproducciones_restantes -= 1
	else:
		jungla_en_pausa = true
		jungla_pausa_timer = randf_range(0.25, 0.75)
func actualizar_bucle_jungla(delta: float) -> void:
	if not menu_activo or pantalla_carga_activa:
		return
	# Estamos esperando entre grupos de sonidos.
	if jungla_en_pausa:
		jungla_pausa_timer -= delta
		if jungla_pausa_timer <= 0.0:
			jungla_reproducciones_restantes = randi_range(0, 4)
			jungla_en_pausa = false
			if jungla_reproducciones_restantes > 0:
				efecto_menu.play()
				jungla_reproducciones_restantes -= 1
			else:
				jungla_en_pausa = true
				jungla_pausa_timer = randf_range(0.25, 0.75)
		return
	# El efecto acaba de terminar.
	if not efecto_menu.playing:
		if jungla_reproducciones_restantes > 0:
			efecto_menu.play()
			jungla_reproducciones_restantes -= 1
		else:
			jungla_en_pausa = true
			jungla_pausa_timer = randf_range(0.25, 1.00)
func _ready() -> void:
	crt_level_index = CRTConfig.crt_level_index
	aplicar_nivel_crt()
	crear_musica()
	if OS.get_name() == "Android" or OS.get_name() == "Web":
		movil_activo = true
		# En móvil usamos una versión diferente del menú.
		menu.texture = load("res://assets/menu_movil.png")

		# Vista lógica con espacio para las dos franjas laterales.
		get_window().content_scale_size = Vector2i(
			MOBILE_SCREEN_WIDTH,
			SCREEN_HEIGHT
		)
		get_window().content_scale_mode = Window.CONTENT_SCALE_MODE_CANVAS_ITEMS
		get_window().content_scale_aspect = Window.CONTENT_SCALE_ASPECT_KEEP

		# Centrar el juego de 256 px en el espacio disponible.
		var ancho_vista := get_viewport_rect().size.x
		$RoomContainer.position.x = (ancho_vista - SCREEN_WIDTH) / 2.0

		crear_controles_movil()
	musica_menu.play()
	indio1 = capa2_layer.get_node_or_null("indio1")
	indio1.position = Vector2(240, 104)
	indio1.play("indio1_izquierda")
	indio1_inicializado = true
	crear_texto_game_over()
	# ==========================================
	# NUEVA PARTIDA SOLICITADA
	# ==========================================
	if Engine.has_meta("nueva_partida"):
		Engine.remove_meta("nueva_partida")
		call_deferred("iniciar_nueva_partida")
	crear_texto_crt()
func crear_texto_game_over() -> void:
	fondo_game_over = ColorRect.new()
	fondo_game_over.name = "FondoGameOver"
	fondo_game_over.position = Vector2(0, 0)
	fondo_game_over.size = Vector2(256, 192)
	fondo_game_over.color = Color.BLACK
	fondo_game_over.mouse_filter = Control.MOUSE_FILTER_IGNORE
	fondo_game_over.z_index = 1000
	fondo_game_over.visible = false
	top_layer.add_child(fondo_game_over)
	texto_game_over = RichTextLabel.new()
	texto_game_over.name = "TextoGameOver"
	texto_game_over.position = Vector2(0, 0)
	texto_game_over.size = Vector2(256, 192)
	texto_game_over.bbcode_enabled = true
	texto_game_over.fit_content = false
	texto_game_over.scroll_active = false
	texto_game_over.mouse_filter = Control.MOUSE_FILTER_IGNORE
	texto_game_over.z_index = 1001
	var fuente = load("res://assets/fonts/zx-spectrum.ttf")
	if fuente != null:
		texto_game_over.add_theme_font_override("normal_font", fuente)
	texto_game_over.add_theme_font_size_override("normal_font_size", 13)
	texto_game_over.add_theme_constant_override("outline_size", 0)
	texto_game_over.add_theme_color_override("font_outline_color", Color.WHITE)
	texto_game_over.add_theme_constant_override("line_separation",2)
	texto_game_over.visible = false
	top_layer.add_child(texto_game_over)
# TRANSICIÓN DE PERSIANA ENTRE HABITACIONES
func cerrar_persiana() -> Array:
	juego_pausado = true
	var persiana := Node2D.new()
	persiana.name = "TransicionPersiana"
	persiana.z_index = 4096
	$RoomContainer.add_child(persiana)
	var numero_barras := 128
	var altura_barra := 128.0
	var barras: Array[ColorRect] = []
	for i in range(numero_barras):
		var barra := ColorRect.new()
		barra.color = Color.BLACK
		barra.position = Vector2(i * 3, 0)
		barra.size = Vector2(1, altura_barra)
		persiana.add_child(barra)
		barras.append(barra)
	var tween := create_tween()
	tween.set_parallel(true)
	for barra in barras:
		tween.tween_property(barra,"size",Vector2(4, 128),0.18
		).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	await tween.finished
	return [persiana, barras]
func abrir_persiana(persiana: Node2D, barras: Array) -> void:
	var tween := create_tween()
	tween.set_parallel(true)
	for barra in barras:
		tween.tween_property(barra,"size",Vector2(0, 128),0.18
		).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	await tween.finished
	persiana.queue_free()
	juego_pausado = false
#FIN TRANSICION DE PERSIANAS

# CARGAR HABITACIÓN
func load_room(room_id: int, entrance: String, posicion_guardada: Variant = null) -> void:
	exits_enabled = false
	var previous_room_id := current_room_id
	var es_pantalla_final := (room_id == room_ids["playa"] and porcentaje_progreso >= 96)
	var hacer_transicion := (
	previous_room_id != room_id
	and juego_iniciado
	)
	var persiana: Node2D = null
	var barras: Array = []
	if hacer_transicion:
		var resultado := await cerrar_persiana()
		persiana = resultado[0]
		barras = resultado[1]
	clear_room_visuals()
		# ENTRADAS ESPECIALES:
	var was_jumping := bool(player.is_jumping)
	var previous_y := player.position.y
	var was_in_water := ( previous_room_id == room_ids["peces"] or previous_room_id == room_ids["caballitos"])
	var entering_water := (room_id == room_ids["peces"] or room_id == room_ids["caballitos"])
	if entrance == "from_caballitos" || entrance == "from_pozo":
		player.facing_direction = 1
	elif entrance == "from_agua":
			player.facing_direction = -1
			was_jumping = false
			player.cancel_jump()
	elif entrance == "from_hierba_alta" || entrance == "from_abejas":
			player.facing_direction = -1
	# Estas tres salidas interrumpen el salto.
	if entrance == "from_ventana_playa_to_david" \
	or entrance == "from_estrella_david_to_ventana" \
	or entrance == "from_ventana_playa_to_playa" \
	or entrance == "from_caballitos" \
	or entrance == "bajada_pozo":
		was_jumping = false
		player.cancel_jump()
	elif not was_jumping:
		player.cancel_jump()
	current_room_id = room_id
	if ribbit_label != null and is_instance_valid(ribbit_label):
		if room_id != room_ids["choza"]:
			ribbit_saliendo = true
	if wilma_label != null and is_instance_valid(wilma_label):
		if room_id != room_ids["wilma"]:
			wilma_saliendo = true
	if entrada_tienda_label != null and is_instance_valid(entrada_tienda_label):
		if room_id != room_ids["entrada_tienda"]:
			entrada_tienda_saliendo = true
	if coche_label != null and is_instance_valid(coche_label):
		if room_id != room_ids["coche"]:
			coche_saliendo = true
	if cocodrilo_label != null and is_instance_valid(cocodrilo_label):
		if room_id != room_ids["cocodrilo"]:
			cocodrilo_saliendo = true
	if herbert_label != null and is_instance_valid(herbert_label):
		if room_id != room_ids["herbert"]:
			herbert_saliendo = true
	if cueva_label != null and is_instance_valid(cueva_label):
		if room_id != room_ids["cueva"]:
			cueva_saliendo = true
	if bosque_frio_label != null and is_instance_valid(bosque_frio_label):
		if room_id != room_ids["bosque_frio"]:
			bosque_frio_saliendo = true
	if pavo_label != null and is_instance_valid(pavo_label):
		if room_id != room_ids["pavo"]:
			pavo_saliendo = true
	if cangrejo_label != null and is_instance_valid(cangrejo_label):
		if room_id != room_ids["playa_cangrejo"]:
			cangrejo_saliendo = true
	if room_id == room_ids["pavo"]:
		if bolsillo_1 == "puding" or bolsillo_2 == "puding":
			mostrar_texto_pavo()
	if room_id == room_ids["playa_cangrejo"] and cangrejo_texto_activado:
		mostrar_texto_cangrejo()
	if room_id == room_ids["choza"]:
		mostrar_texto_choza()
	if room_id == room_ids["wilma"]:
		mostrar_texto_wilma()
	if room_id == room_ids["entrada_tienda"]:
		mostrar_texto_entrada_tienda()
	if room_id == room_ids["coche"]:
		mostrar_texto_coche()
	if room_id == room_ids["cocodrilo"]:
		mostrar_texto_cocodrilo()
	if room_id == room_ids["herbert"]:
		mostrar_texto_herbert()
	if room_id == room_ids["cueva"]:
		mostrar_texto_cueva()
	if room_id == room_ids["bosque_frio"] and not bosque_frio_terminado:
		mostrar_texto_bosque_frio()
	player.swimming = (room_id == room_ids["peces"] or room_id == room_ids["caballitos"])

# COLOCAR A WALLY
	var entrance_x := 1.0
	if current_room_id == room_ids["elefante"]:
		entrance_x = 199.0
	else:
		entrance_x = 1.0
	var entrance_y := 104.0
	if entrance == "from_left":
		entrance_x = 16.0
	elif entrance == "from_right":
		entrance_x = 240.0
	elif entrance == "from_herreria":
		entrance_x = 220.0
	elif entrance == "from_tienda":
		entrance_x = 125.0
	elif entrance == "from_herbert":
		entrance_x = 204.0
	elif entrance == "from_totem":
		entrance_x = 68.0
	elif entrance == "from_wilma":
		entrance_x = 204.0
	elif entrance == "from_ventana_playa_to_david":
		entrance_x = 116.0
		entrance_y = 81.0
	elif entrance == "from_estrella_david_to_ventana":
		entrance_x = 16.0
		entrance_y = 104.0
	elif entrance == "from_ventana_playa_to_playa":
		entrance_x = 112.0
	elif entrance == "from_cocodrilo":
		entrance_x = 84.0
	elif entrance == "bajada_pozo":
		entrance_x = 128.0
		entrance_y = 12.0
	elif entrance == "from_caballitos":
		entrance_x = 120.0
		entrance_y = 18.0
	elif entrance == "from_cueva":
		entrance_x = 84.0
		entrance_y = 100.0
	elif entrance == "from_playa":
		entrance_x = 24.0
		entrance_y = 24.0
	elif entrance == "from_agua":
		entrance_x = 168.0
		entrance_y = 104.0
	elif entrance == "from_pozo_to_pozo":
		entrance_x = 128.0
		entrance_y = 14.0
	elif entrance == "escalar_arriba":
		entrance_x = 174.0
		entrance_y = 108.0
	elif entrance == "escalar_abajo":
		entrance_x = 174.0
		entrance_y = 16.0
	elif entrance == "salida_a_pozo":
		entrance_x = 140.0
		entrance_y = 62.5
	elif entrance == "geiser_subir":
		entrance_x = 153.0
		entrance_y = 110.0
	elif entrance == "aguila_bajar":
		entrance_x = player.position.x
		entrance_y = 8.0
	elif entrance == "from_pavo":
		entrance_x = 16.0
		entrance_y = 104.0
	elif entrance == "from_pozo":
		entrance_x = 24.0
		entrance_y = 104.0
	elif entrance == "from_hierba_alta":
		entrance_x = 238.0
		entrance_y = 104.0
	elif entrance == "from_abejas":
		entrance_x = 238.0
		entrance_y = 104.0
	if posicion_guardada != null:
		player.position = posicion_guardada
	# SI ESTÁ SALTANDO, CONSERVAMOS SU ALTURA
	# COLOCAR A WALLY
	elif entering_water:
		player.start_swimming()
		# ENTRADA EN UNA HABITACIÓN DE AGUA
		if was_in_water:
			# Venía nadando de la otra habitación.
			# Conservamos exactamente su Y.
			player.position = Vector2(entrance_x,previous_y)
		else:
			# Viene de una habitación normal.
			# Entramos en la posición indicada.
			player.position = Vector2(entrance_x,entrance_y)
		# En el agua NO conservamos un salto.
		player.is_jumping = false
		player.is_falling = false
		player.jump_timer = 0.0
		player.fall_speed = 0.0
		player.current_floor = null
		player.standing_on_floor = false
	else:
		if was_jumping:
			var x_difference := entrance_x - player.position.x
			player.position = Vector2(entrance_x,previous_y)
			player.jump_start_position.x += x_difference
		else:
			player.position = Vector2(entrance_x,entrance_y)
		if not was_jumping:
			player.reset_floor_state()
# CREAR BURBUJA EN LA NUEVA HABITACIÓN
	crear_burbuja_player()
	create_room(room_id)
	create_room_collisions(room_id)
	update_pocket_display(1, bolsillo_1)
	update_pocket_display(2, bolsillo_2)
# PANTALLA FINAL
	if es_pantalla_final:
		# Si hay una persiana cerrada, la retiramos directamente.
		if persiana != null and is_instance_valid(persiana):
			persiana.queue_free()
		await mostrar_pantalla_final()
		return
# La nueva habitación ya está completamente creada.
# Ahora abrimos la persiana.
	if hacer_transicion:
		await abrir_persiana(persiana, barras)
	exits_enabled = true

func clear_room_visuals() -> void:
	for layer in [background_layer,objects_layer,collisions_layer,overlay_layer,capa1_layer]:
		for child in layer.get_children():
			child.queue_free()
		# Los gráficos de los bolsillos también
	# pertenecían al overlay anterior.
# BORRAR GRÁFICOS DE LOS BOLSILLOS
	if bolsillo_sprite_1 != null:
		bolsillo_sprite_1.queue_free()
		bolsillo_sprite_1 = null
	if bolsillo_sprite_2 != null:
		bolsillo_sprite_2.queue_free()
		bolsillo_sprite_2 = null
	if bolsillo_escrito_sprite_1 != null:
		bolsillo_escrito_sprite_1.queue_free()
		bolsillo_escrito_sprite_1 = null
	if bolsillo_escrito_sprite_2 != null:
		bolsillo_escrito_sprite_2.queue_free()
		bolsillo_escrito_sprite_2 = null
# CREAR GRÁFICOS DE LA HABITACIÓN
func create_room(room_id: int) -> void:
# ELEGIR FONDO
	var background_file := ""
	# Buscamos automáticamente el nombre de la habitación a partir de su ID.
	for room_name in room_ids:
		if room_ids[room_name] == room_id:
			if room_name == "bosque_frio" and menta_resuelta == true:
				background_file = "res://assets/backgrounds/bosque.png"
			elif room_name == "pozo":
				background_file = "res://assets/backgrounds/pozo_eng.png"
			else:
				background_file = "res://assets/backgrounds/" + room_name + ".png"
			break
	var background := Sprite2D.new()
	background.texture = load(background_file)
	background.position = Vector2(128, 64)
	background_layer.add_child(background)
# PROGRESO
	if progreso == null:
		progreso_original = capa2_layer.get_node_or_null("progreso")
		progreso_original.visible = false
		progreso = progreso_original.duplicate()
		top_layer.add_child(progreso)
		progreso.position = Vector2(176,152)
		if progreso_iniciado == false:
			progreso.visible = false
			progreso.frame = 0
		else:
			progreso.visible = true
# MARCADOR
	var marcador := Sprite2D.new()
	marcador.texture = load("res://assets/marcador.png")
	marcador.position = Vector2(128, 160)
	overlay_layer.add_child(marcador)
	# OBJETOS SUPERPUESTOS Y PLATAFORMAS
	var cocodrilo_original = capa2_layer.get_node_or_null("cocodrilo")
	var sad_original = capa2_layer.get_node_or_null(
	"sad_es" if TranslationServer.get_locale().begins_with("es") else "sad"
)
	var vida_original = Sprite2D.new()
	var can_original = capa2_layer.get_node_or_null("cangrejo_playa")
	var arena_original = capa2_layer.get_node_or_null("arena")
	estrellas = capa2_layer.get_node_or_null("estrellas")
	ouch = capa2_layer.get_node_or_null("ouch")
	geiser = capa2_layer.get_node("geiser")
	geiser_aguila = capa2_layer.get_node("geiser_aguila")
	bocacocodrilo = cocodrilo_original.duplicate()
	fuego_herreria = capa2_layer.get_node_or_null("fuego_herreria")
	fuego_herbert = capa2_layer.get_node_or_null("fuego_herbert")
	cola_leon = capa2_layer.get_node("cola_leon")
	wilma2 = Sprite2D.new()
	herbert2 = Sprite2D.new()
	vida_original.texture = load("res://assets/vida.png")
	wilma2.texture = load("res://assets/wilma2.png")
	herbert2.texture = load("res://assets/herbert2.png")
	sad = sad_original.duplicate()
	vida1 = vida_original.duplicate()
	vida2 = vida_original.duplicate()
	vida3 = vida_original.duplicate()
	vida4 = vida_original.duplicate()
	arena = arena_original.duplicate()
	cangrejo_playa = can_original.duplicate()
	overlay_layer.add_child(wilma2)
	overlay_layer.add_child(herbert2)
	vida_original.visible = false
	sad_original.visible = false
	sad.visible = false
	cocodrilo_original.visible = false
	bocacocodrilo.visible = false
	estrellas.visible = false
	ouch.visible = false
	geiser.visible = false
	geiser_aguila.visible = false
	can_original.visible = false
	arena_original.visible = false
	arena.visible = false
	cangrejo_playa.visible = false
	fuego_herreria.visible = false
	cola_leon.visible = false
	wilma2.visible = false
	vida1.position = Vector2 (128,160)
	vida2.position = Vector2 (112,160)
	vida3.position = Vector2 (128,144)
	vida4.position = Vector2 (112,144)
	wilma2.position = Vector2(224,152)
	herbert2.position = Vector2(248,152)
	background_layer.add_child(sad)
	overlay_layer.add_child(vida1)
	overlay_layer.add_child(vida2)
	overlay_layer.add_child(vida3)
	overlay_layer.add_child(vida4)
	background_layer.add_child(cangrejo_playa)
	objects_layer.add_child(arena)
	vida1.visible = vidas >= 2
	vida2.visible = vidas >= 3
	vida3.visible = vidas >= 4
	vida4.visible = vidas > 4
	if wilma_resuelta and wilma2 != null:
		wilma2.visible = true
	else:
		wilma2.visible = false
	if not fuego_herbert_derrotado:
		herbert2.visible = false
	else:
		herbert2.visible = true
	if fuego_herbert != null:
		fuego_herbert.visible = false
		fuego_herbert.stop()
	if fuego_herreria != null:
		fuego_herreria.stop()
		fuego_herreria.visible = false
	if room_id == room_ids["aguila"]:
		aguila_activa = false
		aguila = null
		aguila_area = null
		var huevo_en_bolsillo := (
			bolsillo_1 == "huevo"
			or bolsillo_2 == "huevo"
		)
		var huevo_en_habitacion: bool = (
			objetos["huevo"]["estado"] == objeto_en_pantalla
			and objetos["huevo"]["pantalla"] == room_ids["aguila"]
		)
		if not huevo_en_bolsillo and not huevo_en_habitacion:
			# Comprobamos que seguimos en la pantalla del águila.
			if current_room_id != room_ids["aguila"]:
				return
			crear_aguila()
	if room_id == room_ids["cocodrilo"]:

		if bolsillo_1 == "bolso_wilma" or bolsillo_2 == "bolso_wilma":
			sad.visible = true
			sad.position = Vector2 (104,90)
			sad.play()
		bocacocodrilo.visible = true
		background_layer.add_child(bocacocodrilo)
		bocacocodrilo.position = Vector2 (109.4,108)
		cocodrilo_area = Area2D.new()
		cocodrilo_area.name = "cocodriloArea"
		background_layer.add_child(cocodrilo_area)
		var collision_shape_cocodrilo := CollisionShape2D.new()
		var rectangle_cocodrilo := RectangleShape2D.new()
		rectangle_cocodrilo.size = Vector2(16,128)
		collision_shape_cocodrilo.shape = rectangle_cocodrilo
		cocodrilo_area.add_child(collision_shape_cocodrilo)
		collision_shape_cocodrilo.position = Vector2 (112,64)
		cocodrilo_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["cocodrilo"] and not loading:
					cocodrilo_area_activa = true
					if bolsillo_1 != "bolso_wilma" and bolsillo_2 != "bolso_wilma":
						player.position = Vector2(148,104)
		)
		
		cocodrilo_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["cocodrilo"]:
					cocodrilo_area_activa = false
		)
	if room_id == room_ids["pavo"]:

		pavo_area = Area2D.new()
		pavo_area.name = "pavoArea"
		background_layer.add_child(pavo_area)
		var collision_shape_pavo := CollisionShape2D.new()
		var rectangle_pavo := RectangleShape2D.new()
		rectangle_pavo.size = Vector2(16,128)
		collision_shape_pavo.shape = rectangle_pavo
		pavo_area.add_child(collision_shape_pavo)
		collision_shape_pavo.position = Vector2 (56,64)
		pavo_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["pavo"] and not loading:
					pavo_area_activa = true
					if bolsillo_1 != "puding" and bolsillo_2 != "puding":
						player.position = Vector2(84,104)
		)
		
		pavo_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["pavo"]:
					pavo_area_activa = false
		)
	if room_id == room_ids["elefante"]:
		var liana := Sprite2D.new()
		liana.texture = load("res://assets/liana.png")
		liana.position = Vector2(107,25)
		overlay_layer.add_child(liana)
		var liana2 := Sprite2D.new()
		liana2.texture = load("res://assets/liana.png")
		liana2.position = Vector2(148,25)
		overlay_layer.add_child(liana2)
		var cartel := Sprite2D.new()
		cartel.texture = load("res://assets/cartel_eng.png")
		cartel.position = Vector2(115.5,84.5)
		overlay_layer.add_child(cartel)
	if room_id == room_ids["choza"] && choza_sola_area_activa == true:
		var choza_sola := Sprite2D.new()
		choza_sola.texture = load("res://assets/choza_sola.png")
		choza_sola.position = Vector2(73,70)
		# AREA DE COLISION DE LA CHOZA
		choza_sola_area = Area2D.new()
		choza_sola_area.name = "choza_sola_area"
		choza_sola.add_child(choza_sola_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2(72, 24)
		collision_shape.shape = rectangle
		collision_shape.position = Vector2(0, -10)
		choza_sola_area.add_child(collision_shape)
		# DETECTAR EL RAYO
		choza_sola_area.area_entered.connect(_on_choza_sola_area_entered)
		background_layer.add_child(choza_sola)
	if room_id == room_ids["estrella_david"]:
		var columna1 := Sprite2D.new()
		columna1.texture = load("res://assets/columna.png")
		columna1.position = Vector2(64,64)
		var columna2 := Sprite2D.new()
		columna2.texture = load("res://assets/columna.png")
		columna2.position = Vector2(192,64)
		overlay_layer.add_child(columna1)
		overlay_layer.add_child(columna2)
	if room_id == room_ids["pozo"]:
		if efecto_escalar.playing:
			efecto_escalar.stop()
		muro_pozo = Sprite2D.new()
		muro_pozo.texture = load("res://assets/muro_pozo.png")
		muro_pozo.position = Vector2(16,104)
		background_layer.add_child(muro_pozo)
		var entrada := Sprite2D.new()
		entrada.texture = load("res://assets/entrada.png")
		entrada.position = Vector2(204,112)
		overlay_layer.add_child(entrada)
		# ZONA QUE ACTIVA muro
		if agujero_resuelta == false:
			var muro_trigger := Area2D.new()
			muro_trigger.name = "muroTrigger"
			muro_trigger.position = Vector2(8,112)
			var trigger_collision := CollisionShape2D.new()
			var trigger_rectangle := RectangleShape2D.new()
			trigger_rectangle.size = Vector2(16,16)
			trigger_collision.shape = trigger_rectangle
			muro_trigger.add_child(trigger_collision)
			collisions_layer.add_child(muro_trigger)
	
			muro_trigger.body_entered.connect(
				func(body):
					if body != player:
						return
					agujero_area_activa = true)
		
			muro_trigger.body_exited.connect(
			func(body):
				if body != player:
					return
				agujero_area_activa = false)
			create_barrier("muro_pozo_izquierda",Vector2(4, 64),Vector2(1, 128))
		if agujero_resuelta:
			muro_pozo.visible = false
			var barrera = collisions_layer.get_node_or_null("muro_pozo_izquierda")
			if barrera != null:
				barrera.collision_layer = 0
				barrera.collision_mask = 0
	if room_id == room_ids["entrada_tienda"]:
		var cartel_tienda := Sprite2D.new()
		cartel_tienda.texture = load("res://assets/cartel_tienda_eng.png")
		cartel_tienda.position = Vector2(80,76)
		overlay_layer.add_child(cartel_tienda)
	if room_id == room_ids["geiser"]:
		geiser.position = Vector2(153,56)
		geiser.sprite_frames.set_animation_loop("geiser",true)
		# El geiser empieza apagado.
		geiser.visible = false
		# AREA DE COLISIÓN DEL GEISER
		if cubo_activado_por_geiser == false:
			if geiser_area_creada == false :
				geiser_area_creada = true
				geiser_area = Area2D.new()
				geiser_area.name = "GeiserArea"
				geiser.add_child(geiser_area)
				var collision_shape := CollisionShape2D.new()
				var rectangle := RectangleShape2D.new()
				rectangle.size = geiser.sprite_frames.get_frame_texture(&"geiser",0).get_size()
				collision_shape.shape = rectangle
				geiser_area.add_child(collision_shape)
				geiser_area.body_entered.connect(
					func(body):
						if body != player:
							return
						if current_room_id == room_ids["geiser"]:
							resolver_cubo_geiser()
				)
			geiser_area.monitoring = false
	if room_id == room_ids["aguila"]:
		create_barrier("arbol_aguila",Vector2(78,64), Vector2(2,128))
		nido = Sprite2D.new()
		nido.texture = load("res://assets/nido.png")
		nido.position = Vector2(100,57)
		overlay_layer.add_child(nido)
		geiser_aguila.position = Vector2(153,64)
		geiser_aguila.sprite_frames.set_animation_loop("geiser_aguila",true)
		# El geiser empieza apagado.
		geiser_aguila.visible = true
		geiser_aguila.play()
	if room_id == room_ids["playa_cangrejo"]:
		crear_suelo_playa_siempre()
		arena.visible = true
		arena.position = Vector2(168,124)
		fondo_area = Area2D.new()
		fondo_area.name = "fondoArea"
		var fondo_shape := CollisionShape2D.new()
		var formafondo := RectangleShape2D.new()
		formafondo.size = Vector2 (256,4)
		fondo_shape.shape = formafondo
		fondo_area.add_child(fondo_shape)
		fondo_area.position = Vector2 (128,190)
		collisions_layer.add_child(fondo_area)
		fondo_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["playa_cangrejo"]:
					player.position.x = 64
					player.position.y = 104
					player.morir()
					if not muerte_iniciada:
						muerte_iniciada = true
						player.morir()
						muerte_iniciada = false
		)
		fondo_area.body_exited.connect(
			func(body):
				if body != player:
					return
		)
		crear_suelo_playa()
		cangrejo_playa.visible = true
		cangrejo_playa.position = Vector2(128,112)
		cangrejo_playa.sprite_frames.set_animation_loop("cangrejo_vivo",true)
		if cangrejo_derrotado and cangrejo_derrotado == true:
			cangrejo_playa.play("cangrejo_mal")
		else:
			cangrejo_playa.play("cangrejo_vivo")
			
			cangrejo_area = Area2D.new()
			cangrejo_area.name = "CangrejoArea"
			cangrejo_playa.add_child(cangrejo_area)
			var collision_shape := CollisionShape2D.new()
			var rectangle := RectangleShape2D.new()
			rectangle.size = cangrejo_playa.sprite_frames.get_frame_texture(&"cangrejo_vivo",0).get_size()
			collision_shape.shape = rectangle
			cangrejo_area.add_child(collision_shape)
			cangrejo_area_creada = true
			cangrejo_area.body_entered.connect(
				func(body):
					if body != player:
						return
					cangrejo_area_activa = true
			)
			cangrejo_area.body_exited.connect(
				func(body):
					if body != player:
						return
					cangrejo_area_activa = false
			)
	if room_id == room_ids["herbert"]:

		cola_leon.visible = true
		cola_leon.position = Vector2(194,97)
		cola_leon.sprite_frames.set_animation_loop("cola_leon",true)
		leon1_area = Area2D.new()
		leon1_area.name = "leon1Area"
		if not cola_leon_derrotado:
			background_layer.add_child(leon1_area)
			cola_leon.stop()
		else:
			cola_leon.play("cola_leon")
		var collision_shape_leon1 := CollisionShape2D.new()
		var rectangle_leon1 := RectangleShape2D.new()
		rectangle_leon1.size = Vector2(2,128)
		collision_shape_leon1.shape = rectangle_leon1
		leon1_area.add_child(collision_shape_leon1)
		collision_shape_leon1.position = Vector2 (176,64)
		leon1_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["herbert"] and not loading:
					leon1_area_activa = true
					player.position = Vector2(208,104)
					efecto_leon.play()
					player.morir()
		)
		leon1_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["herbert"]:
					leon1_area_activa = false
		)
		leon2_area = Area2D.new()
		leon2_area.name = "leon2Area"
		if not cola_leon_derrotado:
			background_layer.add_child(leon2_area)
		var collision_shape_leon2 := CollisionShape2D.new()
		var rectangle_leon2 := RectangleShape2D.new()
		rectangle_leon2.size = Vector2(2,128)
		collision_shape_leon2.shape = rectangle_leon2
		leon2_area.add_child(collision_shape_leon2)
		collision_shape_leon2.position = Vector2 (64,64)
		leon2_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["herbert"] and not loading:
					leon2_area_activa = true
					player.position = Vector2(48,104)
					efecto_leon.play()
					player.morir()
		)
		leon2_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["herbert"]:
					leon2_area_activa = false
		)
		herbert1 = Sprite2D.new()
		herbert1.texture = load("res://assets/herbert1.png")
		herbert1.position = Vector2(126,64)
		background_layer.add_child(herbert1)
		if fuego_herbert_derrotado == true:
			herbert1.visible = false
		fuego_herbert.visible = true
		fuego_herbert.position = Vector2(128,104.1)
		fuego_herbert.sprite_frames.set_animation_loop("fuego_herbert",true)
		if fuego_herbert_derrotado:
			fuego_herbert.visible = false
			fuego_herbert.stop()
		else:
			fuego_herbert.play("fuego_herbert")
		if fuego_herbert_area != null and is_instance_valid(fuego_herbert_area):
			fuego_herbert_area.free()
			fuego_herbert_area = null
		if fuego_herbert_derrotado == false:
			fuego_herbert_area = Area2D.new()
			fuego_herbert_area.name = "Fuego_herbertArea"
			fuego_herbert.add_child(fuego_herbert_area)
			var collision_shape := CollisionShape2D.new()
			var rectangle := RectangleShape2D.new()
			rectangle.size = fuego_herbert.sprite_frames.get_frame_texture(&"fuego_herbert",0).get_size()
			collision_shape.shape = rectangle
			fuego_herbert_area.add_child(collision_shape)
			fuego_herbert_area.body_entered.connect(
				func(body):
					if body != player:
						return
					if  current_room_id == room_ids["herbert"]:
						fuego_herbert_area_activa = true
			)
			fuego_herbert_area.body_exited.connect(
				func(body):
					if body != player:
						return
					if  current_room_id == room_ids["herbert"]:
						fuego_herbert_area_activa = false
			)
	if room_id == room_ids["herreria"]:
		fuego_herreria.visible = false
		fuego_herreria.position = Vector2(64,104.1)
		fuego_herreria.sprite_frames.set_animation_loop("fuego_herreria",true)
		if fuego_palos_derrotado:
			fuego_herreria.visible = true
			fuego_herreria.play("fuego_herreria")
		else:
			fuego_herreria.visible = false
			fuego_herreria.stop()
	if room_id == room_ids["cueva"]:
		rocas_cueva = Node2D.new()
		rocas_cueva.name = "RocasCueva"
		background_layer.add_child(rocas_cueva)
		# 3 ROCAS GRANDES
		for i in ROCAS_CUEVA_GRANDES:
			crear_roca_cueva("grande")
		# 3 ROCAS PEQUEÑAS
		for i in ROCAS_CUEVA_PEQUENAS:
			crear_roca_cueva("pequena")
	crear_pies_overlay()
	create_room_objects(room_id)
func create_room_objects(room_id: int) -> void:
	for object_key in objetos:
		var object_data = objetos[object_key]
		# Solo creamos los objetos que realmente
		# están en esta habitación.
		if object_data["estado"] != objeto_en_pantalla:
			continue
		if object_data["pantalla"] != room_id:
			continue
		create_game_object(object_key,object_data)
func create_game_object(object_key: String,object_data: Dictionary) -> void:
	var game_object := Area2D.new()
	game_object.name = object_key
	game_object.position = Vector2(object_data["posicion_x"],object_data["posicion_y"])
	game_object.set_meta("object_key",object_key)
	# SPRITE
	var imagen_objeto: String = objetos[object_key]["texto1"]
	if object_key == "botella" and botella_resuelta == true:
		imagen_objeto = objetos[object_key]["texto2"]
	var sprite := Sprite2D.new()
	sprite.texture = load("res://assets/objetos/" + imagen_objeto + ".png")
	game_object.add_child(sprite)
	# COLISIÓN 16x16
	var collision_shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	rectangle.size = Vector2(16, 16)
	collision_shape.shape = rectangle
	game_object.add_child(collision_shape)
	# CAPA SUPERIOR
	objects_layer.add_child(game_object)
	# WALLY ENTRA EN CONTACTO
	game_object.body_entered.connect(
		func(body):
			if body != player:
				return
			objeto_activo = game_object
	)
	# WALLY SALE DEL OBJETO
	game_object.body_exited.connect(
		func(body):
			if body != player:
				return
			if objeto_activo == game_object:
				objeto_activo = null
	)
# CREAR COLISIONES DE LA HABITACIÓN, SALIDAS, BARRERAS ETC
func create_room_collisions(room_id: int) -> void:
	await get_tree().create_timer(0.02).timeout
	var caracol_original = capa2_layer.get_node_or_null("caracol")
	var rana_original = capa2_layer.get_node_or_null("rana")
	var antorcha_original = capa2_layer.get_node_or_null("antorcha")
	var ojo_original = capa2_layer.get_node_or_null("ojos")
	var gota_real = capa2_layer.get_node_or_null("gota")
	var pez_original = capa2_layer.get_node_or_null("peces")
	var cab_original = capa2_layer.get_node_or_null("caballito")
	var mur_original = capa2_layer.get_node_or_null("murcielago")
	var abe_original = capa2_layer.get_node_or_null("abeja")
	var burbu_original = capa2_layer.get_node_or_null("burbuja")
	nube_totem = capa2_layer.get_node_or_null("nube_totem")
	indio1 = capa2_layer.get_node_or_null("indio1")
	indio_totem = capa2_layer.get_node_or_null("indio_totem")
	rayo_totem = capa2_layer.get_node_or_null("rayo_totem")
	armario = capa2_layer.get_node_or_null("armario")
	caracol = caracol_original.duplicate()
	rana = rana_original.duplicate()
	antorcha1 = antorcha_original.duplicate()
	antorcha2 = antorcha_original.duplicate()
	ojo1 = ojo_original.duplicate()
	ojo2 = ojo_original.duplicate()
	ojo3 = ojo_original.duplicate()
	ojo4 = ojo_original.duplicate()
	gota = gota_real.duplicate()
	pez1 = pez_original.duplicate()
	pez2 = pez_original.duplicate()
	pez3 = pez_original.duplicate()
	pez4 = pez_original.duplicate()
	cab1 = cab_original.duplicate()
	cab2 = cab_original.duplicate()
	cab3 = cab_original.duplicate()
	mur1 = mur_original.duplicate()
	mur2 = mur_original.duplicate()
	mur3 = mur_original.duplicate()
	abe1 = abe_original.duplicate()
	abe2 = abe_original.duplicate()
	abe3 = abe_original.duplicate()
	burbu1 = burbu_original.duplicate()
	burbu2 = burbu_original.duplicate()
	burbu3 = burbu_original.duplicate()
	burbu4 = burbu_original.duplicate()
	nube_totem.visible = false
	indio1.visible = false
	antorcha_original.visible = false
	caracol_original.visible = false
	rana_original.visible = false
	rana.visible = false
	antorcha1.visible = false
	antorcha2.visible = false
	ojo_original.visible = false
	ojo1.visible = false
	ojo2.visible = false
	ojo3.visible = false
	ojo4.visible = false
	armario.visible = false
	pez_original.visible = false
	cab_original.visible = false
	mur_original.visible = false
	abe_original.visible = false
	burbu_original.visible = false
	pez1.visible = false
	pez2.visible = false
	pez3.visible = false
	pez4.visible = false
	cab1.visible = false
	cab2.visible = false
	cab3.visible = false
	mur1.visible = false
	mur2.visible = false
	mur3.visible = false
	abe1.visible = false
	abe2.visible = false
	abe3.visible = false
	burbu1.visible = false
	burbu2.visible = false
	burbu3.visible = false
	burbu4.visible = false
	indio_totem.visible = false
	rayo_totem.visible = false
	ojo1.sprite_frames.set_animation_loop("ojo", false)
	ojo2.sprite_frames.set_animation_loop("ojo", false)
	ojo3.sprite_frames.set_animation_loop("ojo", false)
	ojo4.sprite_frames.set_animation_loop("ojo", false)
	rana.sprite_frames.set_animation_loop("rana", false)
	objects_layer.add_child(antorcha1)
	objects_layer.add_child(antorcha2)
	objects_layer.add_child(pez1)
	objects_layer.add_child(pez2)
	objects_layer.add_child(pez3)
	objects_layer.add_child(pez4)
	objects_layer.add_child(cab1)
	objects_layer.add_child(cab2)
	objects_layer.add_child(cab3)
	objects_layer.add_child(mur1)
	objects_layer.add_child(mur2)
	objects_layer.add_child(mur3)
	capa1_layer.add_child(abe1)
	capa1_layer.add_child(abe2)
	capa1_layer.add_child(abe3)
	objects_layer.add_child(burbu1)
	objects_layer.add_child(burbu2)
	objects_layer.add_child(burbu3)
	objects_layer.add_child(burbu4)
	var room_data = rooms[room_id]
	# SALIDA IZQUIERDA
	if room_data["left"] != null:
		if room_id == room_ids["tienda"]:
			create_exit(Vector2(4, 64),Vector2(1, 128),room_ids["entrada_tienda"],"from_tienda")
		else:
			# Salida izquierda normal.
			create_exit(Vector2(4, 64),Vector2(1, 128),room_data["left"],"from_right"	)
	# SALIDA DERECHA
	if room_id == room_ids["entrada_tienda"]:
		create_exit(Vector2(138, 64),Vector2(1, 128),room_ids["tienda"],"from_left")
	elif room_id == room_ids["playa"]:
		create_exit(Vector2(200, 64),Vector2(1, 128),room_ids["peces"],"from_playa")
	elif room_data["right"] != null:
# Salida derecha normal.
		create_exit(Vector2(252, 64),Vector2(1, 128),room_data["right"],"from_left")

# SALIDAS ESPECIALES PULSANDO ENTER
	if room_id == room_ids["hierba_alta"]:
		create_enter_exit(Vector2(220, 114),Vector2(10, 10),room_ids["herreria"],"from_hierba_alta")
		var cartel2 := Sprite2D.new()
		cartel2.texture = load("res://assets/cartel_eng.png")
		cartel2.position = Vector2(99.5,92.5)
		overlay_layer.add_child(cartel2)
		var hierba_alta := Sprite2D.new()
		hierba_alta.texture = load("res://assets/objeto_hierba_alta.png")
		hierba_alta.position = Vector2(96.0,116.0)
		overlay_layer.add_child(hierba_alta)
		var entrada := Sprite2D.new()
		entrada.texture = load("res://assets/entrada.png")
		entrada.position = Vector2(220,112)
		overlay_layer.add_child(entrada)
	if room_id == room_ids["herreria"]:
		create_exit(Vector2(252, 64),Vector2(1, 128),room_ids["hierba_alta"],"from_herreria")
	if room_id == room_ids["pozo"]:
		create_enter_exit(Vector2(204, 112),Vector2(10, 10),room_ids["herbert"],"from_pozo")
		create_enter_exit(Vector2(116, 56),Vector2(20, 10),room_ids["pozo1"],"bajada_pozo")
		create_platform("pozo1",Vector2(116, 81),Vector2(112, 1))
		create_platform("pozo2",Vector2(56, 106),Vector2(8, 1))
	if room_id == room_ids["pozo1"]:
		create_exit(Vector2(128, 128),Vector2(64, 1),room_ids["pozo2"],"from_pozo_to_pozo")
		create_exit(Vector2(188, 1),Vector2(20, 1),room_ids["pozo"],"salida_a_pozo")
		create_exit(Vector2(188, 130),Vector2(20, 1),room_ids["pozo2"],"escalar_abajo")
	if room_id == room_ids["pozo2"]:
		create_exit(Vector2(128, 1),Vector2(64, 1),room_ids["pozo1"],"from_pozo_to_pozo")
		create_exit(Vector2(128, 128),Vector2(64, 1),room_ids["pozo3"],"from_pozo_to_pozo")
		create_exit(Vector2(188, 1),Vector2(20, 1),room_ids["pozo1"],"escalar_arriba")
		create_exit(Vector2(188, 130),Vector2(20, 1),room_ids["pozo3"],"escalar_abajo")
	if room_id == room_ids["pozo3"]:
		create_exit(Vector2(128, 1),Vector2(64, 1),room_ids["pozo2"],"from_pozo_to_pozo")
		create_exit(Vector2(128, 128),Vector2(64, 1),room_ids["pozo4"],"from_pozo_to_pozo")
		create_exit(Vector2(188, 1),Vector2(20, 1),room_ids["pozo2"],"escalar_arriba")
		create_exit(Vector2(188, 130),Vector2(20, 1),room_ids["pozo4"],"escalar_abajo")
	if room_id == room_ids["pozo4"]:
		create_exit(Vector2(128, 1),Vector2(64, 1),room_ids["pozo3"],"from_pozo_to_pozo")
		create_exit(Vector2(128, 128),Vector2(64, 1),room_ids["pozo5"],"from_pozo_to_pozo")
		create_exit(Vector2(188, 1),Vector2(20, 1),room_ids["pozo3"],"escalar_arriba")
		create_exit(Vector2(188, 130),Vector2(20, 1),room_ids["pozo5"],"escalar_abajo")
	if room_id == room_ids["pozo5"]:
		create_exit(Vector2(188, 1),Vector2(20, 1),room_ids["pozo4"],"escalar_arriba")
		create_platform("suelo_pozo5",Vector2(128, 113),Vector2(255, 1))
		create_barrier("muro_izq_pozo5",Vector2(78, 64),Vector2(1, 128))

	if room_id == room_ids["geiser"]:
		create_exit(Vector2(156, 1),Vector2(2, 1),room_ids["aguila"],"geiser_subir")
		create_platform("ascensor",Vector2(153,121),Vector2 (16,1) )
	if room_id == room_ids["aguila"]:
		create_exit(Vector2(128, 128),Vector2(256, 1),room_ids["geiser"],"aguila_bajar")
		create_platform("ascensor2",Vector2(153,126),Vector2 (12,1) )
		create_platform("rama",Vector2(104,64),Vector2 (40,1) )
	if room_id == room_ids["pozo5"] || room_id == room_ids["pozo4"] || room_id == room_ids["pozo3"] ||\
	room_id == room_ids["pozo2"] || room_id == room_ids["pozo1"] :
	# ESCALERA
		create_barrier("escalera",Vector2(188, 64),Vector2(8, 128))
	if room_id == room_ids["herbert"]:
		# Salida izquierda -> vuelve a pozo en la salida especial
		create_exit(Vector2(4, 64),Vector2(1, 128),room_ids["pozo"],"from_herbert")
	if room_id == room_ids["totem"]:
		create_enter_exit(Vector2(204, 112),Vector2(10, 10),room_ids["wilma"],"from_totem")

		var entrada := Sprite2D.new()
		entrada.texture = load("res://assets/entrada.png")
		entrada.position = Vector2(204,112)
		overlay_layer.add_child(entrada)
	if room_id == room_ids["wilma"]:
		create_enter_exit(Vector2(68, 112),Vector2(10, 10),room_ids["totem"],"from_wilma")
	if room_id == room_ids["ventana_playa"] || room_id == room_ids["pavo"]:
		background_layer.add_child(caracol)
		caracol.visible = true
		caracol.position = Vector2(164,113)
		caracol.sprite_frames.set_animation_loop("caracol",true)
		caracol.play("caracol")
		# CREAR ÁREA DE COLISIÓN DEL CARACOL
# 		if caracol_area_creada == false:
# 			caracol_area_creada = true
		caracol_area = Area2D.new()
		caracol_area.name = "caracolArea"
		caracol.add_child(caracol_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2 (1,1)
		collision_shape.shape = rectangle
		caracol_area.add_child(collision_shape)
		collision_shape.position = Vector2 (-1,6)
		
		caracol_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["ventana_playa"] || current_room_id == room_ids["pavo"]:
					caracol_area_activa = true
					if not muerte_iniciada:
						muerte_iniciada = true
						player.morir()
						muerte_iniciada = false
		)
		
		caracol_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["ventana_playa"] || current_room_id == room_ids["pavo"]:
					caracol_area_activa = false
		)
	if room_id == room_ids["ventana_playa"]:
		create_chest()
		create_exit(Vector2(4, 64),Vector2(1, 128),room_ids["estrella_david"],"from_ventana_playa_to_david")
		create_exit(Vector2(102, 24),Vector2(8, 12),room_ids["playa"],"from_ventana_playa_to_playa")
		create_platform("plataforma_silla",Vector2(40, 89),Vector2(24, 2))
		create_platform("chest_example",Vector2(92, 97),Vector2(32, 2))
		create_platform("plataforma_mesa",Vector2(168, 82),Vector2(124, 2))
	if room_id == room_ids["estrella_david"]:
		create_exit(Vector2(128, 40),Vector2(16, 16),room_ids["ventana_playa"],"from_estrella_david_to_ventana")
		create_platform("piso1",Vector2(128, 113),Vector2(200, 1))
		create_platform("piso2",Vector2(128, 105),Vector2(126, 1))
		create_platform("piso3",Vector2(128, 97),Vector2(88, 1))
	if room_id == room_ids["abejas"]:
		create_enter_exit(Vector2(84, 112),Vector2(10, 10),room_ids["cocodrilo"],"from_abejas")
		var entrada := Sprite2D.new()
		entrada.texture = load("res://assets/entrada.png")
		entrada.position = Vector2(84,112)
		overlay_layer.add_child(entrada)
		var planta2 := Sprite2D.new()
		planta2.texture = load("res://assets/planta2.png")
		planta2.position = Vector2(48,104)
		background_layer.add_child(planta2)
	if room_id == room_ids["cocodrilo"]:
		create_exit(Vector2(252, 64),Vector2(1, 128),room_ids["abejas"],"from_cocodrilo")
	if room_id == room_ids["caballitos"] || room_id == room_ids["peces"]:
		create_exit(Vector2(128, 4),Vector2(255, 1),room_ids["playa"],"from_agua")
	if room_id == room_ids["cueva"]:
		create_exit(Vector2(4, 64),Vector2(1, 128),room_ids["choza"],"from_cueva")
# MUROS A LA IZQUIERDA
	if room_id == room_ids["arana"] || room_id == room_ids["pavo"] || room_id == room_ids["bosque_frio"]:
		create_barrier("muros_izquierda",Vector2(-2, 64),Vector2(1, 128))
#  MUROS A LA DERECHA
	if room_id == room_ids["tienda"]:
		create_barrier("muro_tienda",Vector2(138, 64),Vector2(1, 128))
	if room_id == room_ids["wilma"] || room_id == room_ids["cueva"] :
		create_barrier("muros_derecha",Vector2(258, 64),Vector2(1, 128))
# SUELO DE LA HABITACIÓN
	if room_id != room_ids["pozo1"]and room_id != room_ids["pozo2"] and room_id != room_ids["pozo3"] and room_id != room_ids["pozo4"] and room_id != room_ids["pozo5"] and room_id != room_ids["aguila"]:
		create_ground()
	if room_id == room_ids["geiser"]:
		# ZONA QUE ACTIVA EL GEISER
		var geiser_trigger := Area2D.new()
		geiser_trigger.name = "GeiserTrigger"
		geiser_trigger.position = Vector2(228,64)
		var trigger_collision := CollisionShape2D.new()
		var trigger_rectangle := RectangleShape2D.new()
		trigger_rectangle.size = Vector2(10,10)
		trigger_collision.shape = trigger_rectangle
		geiser_trigger.add_child(trigger_collision)
		collisions_layer.add_child(geiser_trigger)
		geiser_trigger.body_entered.connect(
			func(body):
				if body != player:
					return
				activar_geiser())
	if room_id == room_ids["herbert"] and cola_leon_derrotado == false:
		# ZONA QUE ACTIVA EL PINCHO
		var pincho_trigger := Area2D.new()
		pincho_trigger.name = "pinchoTrigger"
		pincho_trigger.position = Vector2(207,92)
		var trigger_collision := CollisionShape2D.new()
		var trigger_rectangle := RectangleShape2D.new()
		trigger_rectangle.size = Vector2(16,16)
		trigger_collision.shape = trigger_rectangle
		pincho_trigger.add_child(trigger_collision)
		collisions_layer.add_child(pincho_trigger)
		pincho_trigger.body_entered.connect(
			func(body):
				if body != player:
					return
				pincho_area_activa = true)
		pincho_trigger.body_exited.connect(
		func(body):
			if body != player:
				return
			pincho_area_activa = false)
	if room_id == room_ids["herreria"]:
		antorcha1.visible = true
		antorcha1.sprite_frames.set_animation_loop("antorcha1",true)
		antorcha1.position = Vector2(28,28)
		antorcha1.play("antorcha1")
		antorcha2.visible = true
		antorcha2.sprite_frames.set_animation_loop("antorcha2",true)
		antorcha2.position = Vector2(228,28)
		antorcha2.play("antorcha2")
		var candelabro := Sprite2D.new()
		candelabro.texture = load("res://assets/candelabro.png")
		candelabro.position = Vector2(28,48)
		overlay_layer.add_child(candelabro)
		if fuego_fuelle_derrotado == false:
			# ZONA QUE ACTIVA EL fuego
			var fuego_trigger := Area2D.new()
			fuego_trigger.name = "fuegoTrigger"
			fuego_trigger.position = Vector2(64,104)
			var trigger_collision := CollisionShape2D.new()
			var trigger_rectangle := RectangleShape2D.new()
			trigger_rectangle.size = Vector2(16,16)
			trigger_collision.shape = trigger_rectangle
			fuego_trigger.add_child(trigger_collision)
			collisions_layer.add_child(fuego_trigger)
			fuego_trigger.body_entered.connect(
				func(body):
					if body != player:
						return
					fuego_herreria_area_activa = true)
			
			fuego_trigger.body_exited.connect(
			func(body):
				if body != player:
					return
				fuego_herreria_area_activa = false)
	if room_id == room_ids["choza"]:
		rana.visible = true
		rana.position = Vector2(184,112)
		background_layer.add_child(rana)
		iniciar_rana_choza()
	if room_id == room_ids["bosque"]:
		ojo1.visible = true
		ojo1.position = Vector2(24,96)
		ojo1.frame = 0
		background_layer.add_child(ojo1)
		ojo2.visible = true
		ojo2.position = Vector2(32,40)
		ojo2.frame = 0
		background_layer.add_child(ojo2)
		ojo3.visible = true
		ojo3.position = Vector2(90,72)
		ojo3.frame = 0
		background_layer.add_child(ojo3)
		ojo4.visible = true
		ojo4.position = Vector2(192,88)
		ojo4.frame = 0
		background_layer.add_child(ojo4)

############ PECES ######################
	if room_id == room_ids["peces"]:
		tapon_resuelto = false
		pez1.visible = true
		pez1.position = Vector2(52,50)
		pez1.play("pez_der")
		pez1_direccion = Vector2(1, -1)

		if pez1_area != null and is_instance_valid(pez1_area):
			pez1_area.free()
			pez1_area = null
		pez1_area = Area2D.new()
		pez1_area.name = "pez1Area"
		pez1.add_child(pez1_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2(4,4)
		collision_shape.shape = rectangle
		pez1_area.add_child(collision_shape)
		pez1_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["peces"]:
					pez1_area_activa = true
					if not muerte_iniciada:
						muerte_iniciada = true
						player.morir()
						muerte_iniciada = false)
		pez1_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["peces"]:
					pez1_area_activa = false)
	if room_id == room_ids["peces"]:
		pez2.visible = true
		pez2.position = Vector2(80,92)
		pez2.play("pez_izq")
		pez2_direccion = Vector2(-1, -1)

		if pez2_area != null and is_instance_valid(pez2_area):
			pez2_area.free()
			pez2_area = null
		pez2_area = Area2D.new()
		pez2_area.name = "pez2Area"
		pez2.add_child(pez2_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2(4,4)
		collision_shape.shape = rectangle
		pez2_area.add_child(collision_shape)
		
		pez2_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["peces"]:
					pez2_area_activa = true
					if not muerte_iniciada:
						muerte_iniciada = true
						player.morir()
						muerte_iniciada = false)
		
		pez2_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["peces"]:
					pez2_area_activa = false)
	if room_id == room_ids["peces"]:
		pez3.visible = true
		pez3.position = Vector2(120,16)
		pez3.play("pez_izq")
		pez3_direccion = Vector2(-1, -1)
		
		if pez3_area != null and is_instance_valid(pez3_area):
			pez3_area.free()
			pez3_area = null
		pez3_area = Area2D.new()
		pez3_area.name = "pez3Area"
		pez3.add_child(pez3_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2(4,4)
		collision_shape.shape = rectangle
		pez3_area.add_child(collision_shape)
		
		pez3_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["peces"]:
					pez3_area_activa = true
					if not muerte_iniciada:
						muerte_iniciada = true
						player.morir()
						muerte_iniciada = false)
		
		pez3_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["peces"]:
					pez3_area_activa = false
		)
	if room_id == room_ids["peces"]:
		pez4.visible = true
		pez4.position = Vector2(208,80)
		pez4.play("pez_der")
		pez4_direccion = Vector2(1, -1)
		
		if pez4_area != null and is_instance_valid(pez4_area):
			pez4_area.free()
			pez4_area = null
		pez4_area = Area2D.new()
		pez4_area.name = "pez4Area"
		pez4.add_child(pez4_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2(4,4)
		collision_shape.shape = rectangle
		pez4_area.add_child(collision_shape)
		
		pez4_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["peces"]:
					pez4_area_activa = true
					if not muerte_iniciada:
						muerte_iniciada = true
						player.morir()
						muerte_iniciada = false
		)
		
		pez4_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["peces"]:
					pez4_area_activa = false
		)
########### CABALLITOS DE MAR ###########
	if room_id == room_ids["caballitos"]:
		cab1.visible = true
		cab1.position = Vector2(64,64)
		cab1.play("cab_izq")
		cab1_direccion = Vector2(-1, 1)
		
		if cab1_area != null and is_instance_valid(cab1_area):
			cab1_area.free()
			cab1_area = null
		cab1_area = Area2D.new()
		cab1_area.name = "cab1Area"
		cab1.add_child(cab1_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2(2,6)
		collision_shape.shape = rectangle
		cab1_area.add_child(collision_shape)
		
		cab1_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["caballitos"]:
					cab1_area_activa = true
					if not muerte_iniciada:
						muerte_iniciada = true
						player.morir()
						muerte_iniciada = false
		)
		
		cab1_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["caballitos"]:
					cab1_area_activa = false
		)
	if room_id == room_ids["caballitos"]:
		cab2.visible = true
		cab2.position = Vector2(112,12)
		cab2.play("cab_izq")
		cab2_direccion = Vector2(-1, 1)
		
		if cab2_area != null and is_instance_valid(cab2_area):
			cab2_area.free()
			cab2_area = null
		cab2_area = Area2D.new()
		cab2_area.name = "cab2Area"
		cab2.add_child(cab2_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2(2,6)
		collision_shape.shape = rectangle
		cab2_area.add_child(collision_shape)
		
		cab2_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["caballitos"]:
					cab2_area_activa = true
					if not muerte_iniciada:
						muerte_iniciada = true
						player.morir()
						muerte_iniciada = false
		)
		
		cab2_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["caballitos"]:
					cab2_area_activa = false
		)
	if room_id == room_ids["caballitos"]:
		cab3.visible = true
		cab3.position = Vector2(200,64)
		cab3.play("cab_izq")
		cab3_direccion = Vector2(1, -1)
		
		if cab3_area != null and is_instance_valid(cab3_area):
			cab3_area.free()
			cab3_area = null
		cab3_area = Area2D.new()
		cab3_area.name = "cab3Area"
		cab3.add_child(cab3_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2(2,6)
		collision_shape.shape = rectangle
		cab3_area.add_child(collision_shape)
		
		cab3_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["caballitos"]:
					cab3_area_activa = true
					if not muerte_iniciada:
						muerte_iniciada = true
						player.morir()
						muerte_iniciada = false
		)
		
		cab3_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["caballitos"]:
					cab3_area_activa = false
		)
	if room_id == room_ids["caballitos"] and tapon_resuelto == false:
		tapon_resuelto = false
		tapon_area = Area2D.new()
		tapon_area.name = "taponArea"
		var collision_shape_tapon := CollisionShape2D.new()
		var rectangle_tapon := RectangleShape2D.new()
		rectangle_tapon.size = Vector2(1,1)
		collision_shape_tapon.shape = rectangle_tapon
		tapon_area.add_child(collision_shape_tapon)
		collision_shape_tapon.position = Vector2 (124,116)
		tapon_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["caballitos"]:
					tapon_area_activa = true
		)
		tapon_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["caballitos"]:
					tapon_area_activa = false
		)
		await get_tree().create_timer(0.1).timeout
		collisions_layer.add_child(tapon_area)
########### MUERCIELAGOS ################
	if room_id == room_ids["elefante"] or  room_id == room_ids["coche"] :
		mur1.visible = true
		mur1.position = Vector2(84,42)
		mur1.play("mur1")
		mur1_direccion = Vector2(-1, 1)
		
		if mur1_area != null and is_instance_valid(mur1_area):
			mur1_area.free()
			mur1_area = null
		mur1_area = Area2D.new()
		mur1_area.name = "mur1Area"
		mur1.add_child(mur1_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2 (12,12)
		collision_shape.shape = rectangle
		mur1_area.add_child(collision_shape)
		
		mur1_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["elefante"] or current_room_id == room_ids["coche"]:
					mur1_area_activa = true
					if not muerte_iniciada:
						muerte_iniciada = true
						player.morir()
						muerte_iniciada = false
		)
		
		mur1_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["elefante"] or current_room_id == room_ids["coche"]:
					mur1_area_activa = false
		)
	if room_id == room_ids["elefante"] or  room_id == room_ids["coche"] :
		mur2.visible = true
		mur2.position = Vector2(128,16)
		mur2.play("mur2")
		mur2_direccion = Vector2(-1, -1)
		
		if mur2_area != null and is_instance_valid(mur2_area):
			mur2_area.free()
			mur2_area = null
		mur2_area = Area2D.new()
		mur2_area.name = "mur2Area"
		mur2.add_child(mur2_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2 (12,12)
		collision_shape.shape = rectangle
		mur2_area.add_child(collision_shape)
		
		mur2_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["elefante"] or current_room_id == room_ids["coche"]:
					mur2_area_activa = true
					if not muerte_iniciada:
						muerte_iniciada = true
						player.morir()
						muerte_iniciada = false
		)
		
		mur2_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["elefante"] or current_room_id == room_ids["coche"]:
					mur2_area_activa = false
		)
	if room_id == room_ids["elefante"] or  room_id == room_ids["coche"] :
		mur3.visible = true
		mur3.position = Vector2(212,76)
		mur3.play("mur3")
		mur3_direccion = Vector2(1, -1)
		
		if mur3_area != null and is_instance_valid(mur3_area):
			mur3_area.free()
			mur3_area = null
		mur3_area = Area2D.new()
		mur3_area.name = "mur3Area"
		mur3.add_child(mur3_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2 (12,12)
		collision_shape.shape = rectangle
		mur3_area.add_child(collision_shape)
		
		mur3_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["elefante"] or current_room_id == room_ids["coche"]:
					mur3_area_activa = true
					if not muerte_iniciada:
						muerte_iniciada = true
						player.morir()
						muerte_iniciada = false
		)
		
		mur3_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["elefante"] or current_room_id == room_ids["coche"]:
					mur3_area_activa = false
		)
########### ABEJAS ################
	if room_id == room_ids["abejas"]:
		abe1.visible = true
		abe1.position = Vector2(84,42)
		abe1.play("abe1")
		abe1_direccion = Vector2(-1, 1)
		
		if abe1_area != null and is_instance_valid(abe1_area):
			abe1_area.free()
			abe1_area = null
		abe1_area = Area2D.new()
		abe1_area.name = "abe1Area"
		abe1.add_child(abe1_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2 (12,12)
		collision_shape.shape = rectangle
		abe1_area.add_child(collision_shape)
		
		abe1_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["abejas"]:
					abe1_area_activa = true
					if not muerte_iniciada:
						muerte_iniciada = true
						player.morir()
						muerte_iniciada = false
		)
		
		abe1_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["abejas"]:
					abe1_area_activa = false
		)
	if room_id == room_ids["abejas"]:
		abe2.visible = true
		abe2.position = Vector2(128,16)
		abe2.play("abe2")
		abe2_direccion = Vector2(-1, -1)
		
		if abe2_area != null and is_instance_valid(abe2_area):
			abe2_area.free()
			abe2_area = null
		abe2_area = Area2D.new()
		abe2_area.name = "abe2Area"
		abe2.add_child(abe2_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2 (12,12)
		collision_shape.shape = rectangle
		abe2_area.add_child(collision_shape)
		
		abe2_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["abejas"]:
					abe2_area_activa = true
					if not muerte_iniciada:
						muerte_iniciada = true
						player.morir()
						muerte_iniciada = false
		)
		
		abe2_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["abejas"]:
					abe2_area_activa = false
		)
	if room_id == room_ids["abejas"]:
		abe3.visible = true
		abe3.position = Vector2(212,76)
		abe3.play("abe3")
		abe3_direccion = Vector2(1, -1)
		
		if abe3_area != null and is_instance_valid(abe3_area):
			abe3_area.free()
			abe3_area = null
		abe3_area = Area2D.new()
		abe3_area.name = "abe3Area"
		abe3.add_child(abe3_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2 (12,12)
		collision_shape.shape = rectangle
		abe3_area.add_child(collision_shape)
		
		abe3_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["abejas"]:
					abe3_area_activa = true
					if not muerte_iniciada:
						muerte_iniciada = true
						player.morir()
						muerte_iniciada = false
		)
		
		abe3_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["abejas"]:
					abe3_area_activa = false
		)
		var planta1 := Sprite2D.new()
		planta1.texture = load("res://assets/planta1.png")
		planta1.position = Vector2(152,96)
		capa1_layer.add_child(planta1)
		var liana := Sprite2D.new()
		liana.texture = load("res://assets/liana.png")
		liana.position = Vector2(99.5,25)
		overlay_layer.add_child(liana)
		var liana2 := Sprite2D.new()
		liana2.texture = load("res://assets/liana.png")
		liana2.position = Vector2(84,25)
		overlay_layer.add_child(liana2)
		var liana3 := Sprite2D.new()
		liana3.texture = load("res://assets/liana.png")
		liana3.position = Vector2(124,25)
		overlay_layer.add_child(liana3)
########### BURBUJAS POZO ###########
	if room_id == room_ids["pozo5"] || room_id == room_ids["pozo4"] || room_id == room_ids["pozo3"] || room_id == room_ids["pozo2"] || room_id == room_ids["pozo1"]:
		burbu1.visible = true
		burbu1.position = Vector2(98,64)
		burbu1.play("burbu1")
		burbu1_direccion = Vector2(-1, -1)
		burbu1_area = Area2D.new()
		burbu1_area.name = "burbu1Area"
		burbu1.add_child(burbu1_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2(4,4)
		collision_shape.shape = rectangle
		burbu1_area.add_child(collision_shape)
		collision_shape.position = Vector2 (-4,-4)
		
		burbu1_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["pozo5"] || current_room_id == room_ids["pozo4"] || current_room_id == room_ids["pozo3"] || current_room_id == room_ids["pozo2"] || current_room_id == room_ids["pozo1"] and not loading:
					burbu1_area_activa = true
					if not muerte_iniciada:
						muerte_iniciada = true
						burbu1.queue_free()
						await player.morir()
						player.position.y = 96
						muerte_iniciada = false
		)
		
		burbu1_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["pozo5"] || current_room_id == room_ids["pozo4"] || current_room_id == room_ids["pozo3"] || current_room_id == room_ids["pozo2"] || current_room_id == room_ids["pozo1"]:
					burbu1_area_activa = false
		)
	if room_id == room_ids["pozo5"] || room_id == room_ids["pozo4"] || room_id == room_ids["pozo3"] || room_id == room_ids["pozo2"] || room_id == room_ids["pozo1"]:
		burbu2.visible = true
		burbu2.position = Vector2(112,12)
		burbu2.play("burbu2")
		burbu2_direccion = Vector2(1, -1)
		burbu2_area = Area2D.new()
		burbu2_area.name = "burbu2Area"
		burbu2.add_child(burbu2_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2(4,4)
		collision_shape.shape = rectangle
		burbu2_area.add_child(collision_shape)
		collision_shape.position = Vector2 (-4,-4)
		
		burbu2_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["pozo5"] || current_room_id == room_ids["pozo4"] || current_room_id == room_ids["pozo3"] || current_room_id == room_ids["pozo2"] || current_room_id == room_ids["pozo1"] and not loading:
					burbu2_area_activa = true
					if not muerte_iniciada:
						muerte_iniciada = true
						burbu2.queue_free()
						await player.morir()
						player.position.y = 96
						muerte_iniciada = false
		)
		
		burbu2_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["pozo5"] || current_room_id == room_ids["pozo4"] || current_room_id == room_ids["pozo3"] || current_room_id == room_ids["pozo2"] || current_room_id == room_ids["pozo1"]:
					burbu2_area_activa = false
		)
	if room_id == room_ids["pozo5"] || room_id == room_ids["pozo4"] || room_id == room_ids["pozo3"] || room_id == room_ids["pozo2"] || room_id == room_ids["pozo1"]:
		burbu3.visible = true
		burbu3.position = Vector2(124,86)
		burbu3.play("burbu3")
		burbu3_direccion = Vector2(-1, -1)
		# CREAR ÁREA DE COLISIÓN DEL burbu3
		burbu3_area = Area2D.new()
		burbu3_area.name = "burbu3Area"
		burbu3.add_child(burbu3_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2(4,4)
		collision_shape.shape = rectangle
		burbu3_area.add_child(collision_shape)
		collision_shape.position = Vector2 (-4,-4)
		
		burbu3_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["pozo5"] || current_room_id == room_ids["pozo4"] || current_room_id == room_ids["pozo3"] || current_room_id == room_ids["pozo2"] || current_room_id == room_ids["pozo1"] and not loading:
					burbu3_area_activa = true
					if not muerte_iniciada:
						muerte_iniciada = true
						burbu3.queue_free()
						await player.morir()
						player.position.y = 96
						muerte_iniciada = false
		)
		
		burbu3_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["pozo5"] || current_room_id == room_ids["pozo4"] || current_room_id == room_ids["pozo3"] || current_room_id == room_ids["pozo2"] || current_room_id == room_ids["pozo1"]:
					burbu3_area_activa = false
		)
	if room_id == room_ids["pozo5"] || room_id == room_ids["pozo4"] || room_id == room_ids["pozo3"] || room_id == room_ids["pozo2"] || room_id == room_ids["pozo1"]:
		burbu4.visible = true
		burbu4.position = Vector2(164,72)
		burbu4.play("burbu4")
		burbu4_direccion = Vector2(1, -1)
		burbu4_area = Area2D.new()
		burbu4_area.name = "burbu4Area"
		burbu4.add_child(burbu4_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2(4,4)
		collision_shape.shape = rectangle
		burbu4_area.add_child(collision_shape)
		collision_shape.position = Vector2 (-4,-4)
		
		burbu4_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["pozo5"]  || current_room_id == room_ids["pozo4"] || current_room_id == room_ids["pozo3"] || current_room_id == room_ids["pozo2"] || current_room_id == room_ids["pozo1"] and not loading:
					burbu4_area_activa = true
					if not muerte_iniciada:
						muerte_iniciada = true
						burbu4.queue_free()
						await player.morir()
						player.position.y = 96
						muerte_iniciada = false
		)
		
		burbu4_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["pozo5"] || current_room_id == room_ids["pozo4"] || current_room_id == room_ids["pozo3"] || current_room_id == room_ids["pozo2"] || current_room_id == room_ids["pozo1"]:
					burbu4_area_activa = false
		)
# GOTA CAYENDO
	if gota != null:
		if not gota.animation_finished.is_connected(gota_animation_finished):
			gota.animation_finished.connect(gota_animation_finished)
		gota.stop()
		gota.visible = false
	if room_id == room_ids["pozo5"]:
		objects_layer.add_child(gota)
		gota.visible = true
		gota.position = Vector2(86,2)
		gota.stop()
		gota.animation = "gota"
		gota.sprite_frames.set_animation_loop("gota",false)
		gota_cayendo = true
		# ZONA QUE ACTIVA EL gota
		var gota_trigger := Area2D.new()
		gota_trigger.name = "gotaTrigger"
		gota_trigger.position = Vector2(0,0)
		gota.add_child(gota_trigger)
		var trigger_collision := CollisionShape2D.new()
		var trigger_rectangle := RectangleShape2D.new()
		trigger_rectangle.size = Vector2(8,8)
		trigger_collision.shape = trigger_rectangle
		gota_trigger.add_child(trigger_collision)

		gota_trigger.body_entered.connect(
			func(body):
				if body != player:
					return
				gota_area_activa = true
		)
	
		gota_trigger.body_exited.connect(
		func(body):
			if body != player:
				return
			gota_area_activa = false)
	if room_id == room_ids["bosque_frio"] and menta_resuelta == false:
		# ZONA QUE ACTIVA MENTA
		var menta_trigger := Area2D.new()
		menta_trigger.name = "mentaTrigger"
		menta_trigger.position = Vector2(88,112)
		var trigger_collision := CollisionShape2D.new()
		var trigger_rectangle := RectangleShape2D.new()
		trigger_rectangle.size = Vector2(16,16)
		trigger_collision.shape = trigger_rectangle
		menta_trigger.add_child(trigger_collision)
		collisions_layer.add_child(menta_trigger)

		menta_trigger.body_entered.connect(
			func(body):
				if body != player:
					return
				menta_area_activa = true
		)
	
		menta_trigger.body_exited.connect(
		func(body):
			if body != player:
				return
			menta_area_activa = false)
	if room_id == room_ids["arana"]:
		arana = Sprite2D.new()
		arana.texture = load("res://assets/arania.png")
		arana.position = Vector2(28,112)
		background_layer.add_child(arana)
		# CREAR ÁREA DE COLISIÓN DEL arana
		arana_area = Area2D.new()
		arana_area.name = "aranaArea"
		arana.add_child(arana_area)
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2 (12,12)
		collision_shape.shape = rectangle
		arana_area.add_child(collision_shape)
		
		arana_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["arana"] and not loading:
					arana_area_activa = true
					if not player.muerte_activa:
						muerte_iniciada = true
						arana.position.x = 28
						player.position = Vector2(212,104)
						await player.morir()
						muerte_iniciada = false
		)
		
		arana_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["arana"]:
					arana_area_activa = false)
		create_chest()
	if room_id == room_ids["peces"] and armario_resuelta != true:
		armario = Sprite2D.new()
		armario.texture = load("res://assets/armario.png")
		armario.position = Vector2(128,96)
		background_layer.add_child(armario)
		# ZONA QUE ACTIVA armario
		if armario_resuelta == false:
			var armario_trigger := Area2D.new()
			armario_trigger.name = "armarioTrigger"
			armario_trigger.position = Vector2(128,96)
			var trigger_collision := CollisionShape2D.new()
			var trigger_rectangle := RectangleShape2D.new()
			trigger_rectangle.size = Vector2(16,48)
			trigger_collision.shape = trigger_rectangle
			armario_trigger.add_child(trigger_collision)
			collisions_layer.add_child(armario_trigger)
	
			armario_trigger.body_entered.connect(
				func(body):
					if body != player or loading:
						return
					armario_area_activa = true)
		
			armario_trigger.body_exited.connect(
			func(body):
				if body != player:
					return
				armario_area_activa = false)
	if room_id == room_ids["cocodrilo"] and botella_resuelta == false:
			# ZONA QUE ACTIVA botella
			var botella_trigger := Area2D.new()
			botella_trigger.name = "botellaTrigger"
			botella_trigger.position = Vector2(12,112)
			var trigger_collision := CollisionShape2D.new()
			var trigger_rectangle := RectangleShape2D.new()
			trigger_rectangle.size = Vector2(16,16)
			trigger_collision.shape = trigger_rectangle
			botella_trigger.add_child(trigger_collision)
			collisions_layer.add_child(botella_trigger)

			botella_trigger.body_entered.connect(
				func(body):
					if body != player:
						return
					botella_area_activa = true
			)
		
			botella_trigger.body_exited.connect(
			func(body):
				if body != player:
					return
				botella_area_activa = false)
	if room_id == room_ids["coche"] and hacha_resuelta == false:
		# ZONA QUE ACTIVA coche
		var coche_trigger := Area2D.new()
		coche_trigger.name = "cocheTrigger"
		coche_trigger.position = Vector2(144,112)
		var trigger_collision := CollisionShape2D.new()
		var trigger_rectangle := RectangleShape2D.new()
		trigger_rectangle.size = Vector2(16,16)
		trigger_collision.shape = trigger_rectangle
		coche_trigger.add_child(trigger_collision)
		collisions_layer.add_child(coche_trigger)

		coche_trigger.body_entered.connect(
			func(body):
				if body != player:
					return
				coche_area_activa = true)
	
		coche_trigger.body_exited.connect(
		func(body):
			if body != player:
				return
			coche_area_activa = false)
	if room_id == room_ids["wilma"]:
		var entrada := Sprite2D.new()
		entrada.texture = load("res://assets/entrada.png")
		entrada.position = Vector2(68,112)
		overlay_layer.add_child(entrada)
		canibal_area = Area2D.new()
		canibal_area.name = "canibalArea"
		if not indio_wilma_derrotado:
			background_layer.add_child(canibal_area)
		var collision_shape_canibal := CollisionShape2D.new()
		var rectangle_canibal := RectangleShape2D.new()
		rectangle_canibal.size = Vector2(2,128)
		collision_shape_canibal.shape = rectangle_canibal
		canibal_area.add_child(collision_shape_canibal)
		collision_shape_canibal.position = Vector2 (200,64)
		canibal_area.body_entered.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["wilma"] and not loading:
					canibal_area_activa = true
					player.position = Vector2(174,104)
					player.morir())
		
		canibal_area.body_exited.connect(
			func(body):
				if body != player:
					return
				if  current_room_id == room_ids["wilma"]:
					canibal_area_activa = false)
		var cartel3 := Sprite2D.new()
		cartel3.texture = load("res://assets/cartel_eng.png")
		cartel3.position = Vector2(35.5,84.5)
		overlay_layer.add_child(cartel3)
		wilma1 = Sprite2D.new()
		wilma1.texture = load("res://assets/wilma1.png")
		wilma1.position = Vector2(225,39)
		liana_wilma = Sprite2D.new()
		liana_wilma.texture = load("res://assets/liana_wilma.png")
		liana_wilma.position = Vector2(216,52)
		if wilma_resuelta == true:
			liana_wilma.visible = false
		if wilma_resuelta == true:
			wilma1.visible = false
		indio_wilma = Sprite2D.new()
		indio_wilma.texture = load("res://assets/indio_wilma.png")
		indio_wilma.position = Vector2(196.5,104.5)
		background_layer.add_child(liana_wilma)
		background_layer.add_child(wilma1)
		if not indio_wilma_derrotado:
			background_layer.add_child(indio_wilma)
		
		if wilma_trigger != null and is_instance_valid(wilma_trigger):
			wilma_trigger.free()
			wilma_trigger = null
		# ZONA QUE ACTIVA wilma
		if wilma_resuelta == false:
			wilma_trigger = Area2D.new()
			wilma_trigger.name = "wilmaTrigger"
			wilma_trigger.position = Vector2(212,112)
			var trigger_collision := CollisionShape2D.new()
			var trigger_rectangle := RectangleShape2D.new()
			trigger_rectangle.size = Vector2(8,8)
			trigger_collision.shape = trigger_rectangle
			wilma_trigger.add_child(trigger_collision)
			collisions_layer.add_child(wilma_trigger)
	
			wilma_trigger.body_entered.connect(
				func(body):
					if body != player:
						return
					if current_room_id == room_ids["wilma"]:
						wilma_area_activa = true
			)
		
			wilma_trigger.body_exited.connect(
			func(body):
				if body != player:
					return
				if current_room_id == room_ids["wilma"]:
					wilma_area_activa = false)

	if rayo_totem_area != null and is_instance_valid(rayo_totem_area):
		rayo_totem_area.free()
		rayo_totem_area = null
	rayo_totem_area = Area2D.new()
	rayo_totem.add_child(rayo_totem_area)
	var collision_rayo_shape := CollisionShape2D.new()
	var rectangle_rayo := RectangleShape2D.new()
	rectangle_rayo.size = Vector2(rayo_totem.texture.get_width(),rayo_totem.texture.get_height())
	#rectangle_rayo.size = Vector2(8,32)
	collision_rayo_shape.shape = rectangle_rayo
	rayo_totem_area.add_child(collision_rayo_shape)
	# POSICIÓN INICIAL DE LA NUBE
	if not nube_totem_inicializada:
		nube_totem.position = Vector2(191, 38)
		rayo_totem.position = Vector2(191, 59)
		nube_totem_inicializada = true
	# MOSTRAR NUBE Y RAYO SEGÚN SU HABITACIÓN
	if room_id == rayo_totem_room:
		nube_totem.visible = true
		if indio_totem_derrotado:
			rayo_totem.visible = true
			iniciar_rayo_totem()
		else:
			rayo_totem.visible = false
	if room_id == room_ids["totem"]:
		if indio_totem_derrotado:
			if indio_totem != null:
				indio_totem.play("indio_totem")
		else:
			indio_totem.stop()

		indio_totem.visible = true
		indio_totem.position = Vector2(68, 104)

		if indio_totem_derrotado == false:
			# ZONA QUE ACTIVA EL totem
			var indio_totem_trigger := Area2D.new()
			indio_totem_trigger.name = "indio_totemTrigger"
			indio_totem_trigger.position = Vector2(68,104)
			var trigger_collision := CollisionShape2D.new()
			var trigger_rectangle := RectangleShape2D.new()
			trigger_rectangle.size = Vector2(8,8)
			trigger_collision.shape = trigger_rectangle
			indio_totem_trigger.add_child(trigger_collision)
			collisions_layer.add_child(indio_totem_trigger)
	
			indio_totem_trigger.body_entered.connect(
				func(body):
					if body != player:
						return
					indio_totem_area_activa = true
			)
			
			indio_totem_trigger.body_exited.connect(
			func(body):
				if body != player:
					return
				indio_totem_area_activa = false
			)
	if current_room_id == indio1_room:
		indio1.visible = true
	else:
		indio1.visible = false
	if indio1_area != null and is_instance_valid(indio1_area):
		indio1_area.free()
		indio1_area = null
	# CREAR ÁREA DE COLISIÓN DEL indio1
	indio1_area = Area2D.new()
	indio1_area.name = "indio1Area"
	indio1.add_child(indio1_area)
	var collision_shape2 := CollisionShape2D.new()
	var rectangle2 := RectangleShape2D.new()
	rectangle2.size = Vector2 (12,12)
	collision_shape2.shape = rectangle2
	indio1_area.add_child(collision_shape2)
	
	indio1_area.body_entered.connect(
		func(body):
			if body != player:
				return
			if current_room_id == indio1_room and not loading:
				indio1_area_activa = true
				if not muerte_iniciada and not player.muerte_activa:
					indio1_golpes += 1
					print("GOLPES DEL INDIO1: ", indio1_golpes)
					if indio1_golpes >= 2:
						gestionar_golpe_indio1())
	
	indio1_area.body_exited.connect(
		func(body):
			if body != player:
				return
			if current_room_id == indio1_room:
				indio1_area_activa = false)
func crear_burbuja_player() -> void:
	if burbuja_player != null and is_instance_valid(burbuja_player):
		burbuja_player.visible = false
		burbuja_player.queue_free()
		burbuja_player = null
	if current_room_id != room_ids["peces"] and current_room_id != room_ids["caballitos"]:
		return
	burbuja_player = Sprite2D.new()
	burbuja_player.name = "BurbujaPlayer"
	burbuja_player.texture = load("res://assets/burbujas.png")
	burbuja_player.z_index = 100
	await get_tree().create_timer(0.3).timeout
	objects_layer.add_child(burbuja_player)
	burbuja_player.position = objects_layer.to_local(player.global_position) + Vector2(0, -BURBUJA_PLAYER_OFFSET_Y)
func activar_geiser() -> void:
	if geiser == null:
		return
	# Evitamos volver a activarlo
	# si ya está funcionando.
	if geiser.visible:
		return
	# MOSTRAR GEISER
	geiser.visible = true
	geiser.play("geiser")
	# ACTIVAR INTERACCIÓN DEL GEISER
	if geiser_area != null:
		geiser_area.set_deferred("monitoring",true)
	# TEMPORIZADOR DE 4 SEGUNDOS
	geiser_timer = Timer.new()
	geiser_timer.wait_time = 2.0
	if bolsillo_1 == "espinacas" or bolsillo_2 == "espinacas":
		geiser_timer.wait_time = 8.0
	geiser_timer.one_shot = true
	add_child(geiser_timer)
	geiser_timer.timeout.connect(
		desactivar_geiser
	)
	geiser_timer.start()
func desactivar_geiser() -> void:
	if geiser != null:
		geiser.stop()
		geiser.visible = false
	if geiser_area != null:
		geiser_area.set_deferred("monitoring",false)
func create_barrier(barrier_name: String,barrier_position: Vector2,barrier_size: Vector2) -> void:
	var barrier := StaticBody2D.new()
	barrier.name = barrier_name
	barrier.position = barrier_position
	# ESCALERA
	if barrier_name == "escalera":
		barrier.set_meta("ladder", true)
		barrier.add_to_group("ladder")
	var collision_shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	rectangle.size = barrier_size
	collision_shape.shape = rectangle
	barrier.add_child(collision_shape)
	collisions_layer.add_child(barrier)
# CREAR ZONA DE SALIDA
func create_exit(exit_position: Vector2,exit_size: Vector2,target_room: int,entrance: String) -> void:
	var exit_area := Area2D.new()
	exit_area.name = "RoomExit"
	exit_area.position = exit_position
	var collision_shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	rectangle.size = exit_size
	collision_shape.shape = rectangle
	exit_area.add_child(collision_shape)
	collisions_layer.add_child(exit_area)
# Cuando Wally entra, cambiar habitación.
	exit_area.body_entered.connect(
		func(body):
			if body != player:
				return
			if not exits_enabled:
				return
			# Esta salida ya se ha activado.
			# La desactivamos de forma diferida.
			exit_area.set_deferred("monitoring",false)
			request_room_change(target_room,entrance))
func request_room_change(target_room: int,entrance: String) -> void:
	load_room(target_room,entrance)
	last_entrance = entrance
# MOVIMIENTO DE LOS PECES
func mover_peces(delta: float) -> void:
	if current_room_id != room_ids["peces"]:
		return
	if pez1 != null and is_instance_valid(pez1) and pez1.visible:
		pez1.position += pez1_direccion * PECES_SPEED * delta
		if pez1.position.x <= 8:
			pez1.position.x = 8
			pez1_direccion.x *= -1
			pez1.play("pez_der" if pez1_direccion.x > 0 else "pez_izq")
		elif pez1.position.x >= 250:
			pez1.position.x = 250
			pez1_direccion.x *= -1
			pez1.play("pez_der" if pez1_direccion.x > 0 else "pez_izq")
		if pez1.position.y <= 8:
			pez1.position.y = 8
			pez1_direccion.y *= -1
		elif pez1.position.y >= 114:
			pez1.position.y = 114
			pez1_direccion.y *= -1
	if pez2 != null and is_instance_valid(pez2) and pez2.visible:
		pez2.position += pez2_direccion * PECES_SPEED * delta
		if pez2.position.x <= 8:
			pez2.position.x = 8
			pez2_direccion.x *= -1
			pez2.play("pez_der" if pez2_direccion.x > 0 else "pez_izq")
		elif pez2.position.x >= 250:
			pez2.position.x = 250
			pez2_direccion.x *= -1
			pez2.play("pez_der" if pez2_direccion.x > 0 else "pez_izq")
		if pez2.position.y <= 8:
			pez2.position.y = 8
			pez2_direccion.y *= -1
		elif pez2.position.y >= 114:
			pez2.position.y = 114
			pez2_direccion.y *= -1
	if pez3 != null and is_instance_valid(pez3) and pez3.visible:
		pez3.position += pez3_direccion * PECES_SPEED * delta
		if pez3.position.x <= 8:
			pez3.position.x = 8
			pez3_direccion.x *= -1
			pez3.play("pez_der" if pez3_direccion.x > 0 else "pez_izq")
		elif pez3.position.x >= 250:
			pez3.position.x = 250
			pez3_direccion.x *= -1
			pez3.play("pez_der" if pez3_direccion.x > 0 else "pez_izq")
		if pez3.position.y <= 8:
			pez3.position.y = 8
			pez3_direccion.y *= -1
		elif pez3.position.y >= 114:
			pez3.position.y = 114
			pez3_direccion.y *= -1
	if pez4 != null and is_instance_valid(pez4) and pez4.visible:
		pez4.position += pez4_direccion * PECES_SPEED * delta
		if pez4.position.x <= 8:
			pez4.position.x = 8
			pez4_direccion.x *= -1
			pez4.play("pez_der" if pez4_direccion.x > 0 else "pez_izq")
		elif pez4.position.x >= 250:
			pez4.position.x = 250
			pez4_direccion.x *= -1
			pez4.play("pez_der" if pez4_direccion.x > 0 else "pez_izq")
		if pez4.position.y <= 8:
			pez4.position.y = 8
			pez4_direccion.y *= -1
		elif pez4.position.y >= 106:
			pez4.position.y = 106
			pez4_direccion.y *= -1
func mover_caballitos(delta: float) -> void:
	if current_room_id != room_ids["caballitos"]:
		return
	if cab1 != null and is_instance_valid(cab1) and cab1.visible:
		cab1.position += cab1_direccion * CABALLITOS_SPEED * delta
		if cab1.position.x <= 8:
			cab1.position.x = 8
			cab1_direccion.x *= -1
			cab1.play("cab_izq")
		elif cab1.position.x >= 250:
			cab1.position.x = 250
			cab1_direccion.x *= -1
			cab1.play("cab_izq")
		if cab1.position.y <= 16:
			cab1.position.y = 16
			cab1_direccion.y *= -1
		elif cab1.position.y >= 106:
			cab1.position.y = 106
			cab1_direccion.y *= -1
	if cab2 != null and is_instance_valid(cab2) and cab2.visible:
		cab2.position += cab2_direccion * CABALLITOS_SPEED * delta
		if cab2.position.x <= 8:
			cab2.position.x = 8
			cab2_direccion.x *= -1
			cab2.play("cab_izq")
		elif cab2.position.x >= 250:
			cab2.position.x = 250
			cab2_direccion.x *= -1
			cab2.play("cab_izq")
		if cab2.position.y <= 16:
			cab2.position.y = 16
			cab2_direccion.y *= -1
		elif cab2.position.y >= 106:
			cab2.position.y = 106
			cab2_direccion.y *= -1
	if cab3 != null and is_instance_valid(cab3) and cab3.visible:
		cab3.position += cab3_direccion * CABALLITOS_SPEED * delta
		if cab3.position.x <= 8:
			cab3.position.x = 8
			cab3_direccion.x *= -1
			cab3.play("cab_izq")
		elif cab3.position.x >= 250:
			cab3.position.x = 250
			cab3_direccion.x *= -1
			cab3.play("cab_izq")
		if cab3.position.y <= 16:
			cab3.position.y = 16
			cab3_direccion.y *= -1
		elif cab3.position.y >= 106:
			cab3.position.y = 106
			cab3_direccion.y *= -1
func mover_murcielagos(delta: float) -> void:
	if current_room_id != room_ids["elefante"] and current_room_id != room_ids["coche"] :
		return
	if mur1 != null and is_instance_valid(mur1) and mur1.visible:
		mur1.position += mur1_direccion * MURCIELAGOS_SPEED * delta
		if mur1.position.x <= 16:
			mur1.position.x = 16
			mur1_direccion.x *= -1
			mur1.play("mur1")
		elif mur1.position.x >= 242:
			mur1.position.x = 242
			mur1_direccion.x *= -1
			mur1.play("mur1")
		if mur1.position.y <= 8:
			mur1.position.y = 8
			mur1_direccion.y *= -1
		elif mur1.position.y >= 110:
			mur1.position.y = 110
			mur1_direccion.y *= -1
	if mur2 != null and is_instance_valid(mur2) and mur2.visible:
		mur2.position += mur2_direccion * MURCIELAGOS_SPEED * delta
		if mur2.position.x <= 16:
			mur2.position.x = 16
			mur2_direccion.x *= -1
			mur2.play("mur2")
		elif mur2.position.x >= 242:
			mur2.position.x = 242
			mur2_direccion.x *= -1
			mur2.play("mur2")
		if mur2.position.y <= 8:
			mur2.position.y = 8
			mur2_direccion.y *= -1
		elif mur2.position.y >= 110:
			mur2.position.y = 110
			mur2_direccion.y *= -1
	if mur3 != null and is_instance_valid(mur3) and mur3.visible:
		mur3.position += mur3_direccion * MURCIELAGOS_SPEED * delta
		if mur3.position.x <= 16:
			mur3.position.x = 16
			mur3_direccion.x *= -1
			mur3.play("mur3")
		elif mur3.position.x >= 242:
			mur3.position.x = 242
			mur3_direccion.x *= -1
			mur3.play("mur3")
		if mur3.position.y <= 8:
			mur3.position.y = 8
			mur3_direccion.y *= -1
		elif mur3.position.y >= 110:
			mur3.position.y = 110
			mur3_direccion.y *= -1
func mover_abejas(delta: float) -> void:
	if current_room_id != room_ids["abejas"]:
		return
	if abe1 != null and is_instance_valid(abe1) and abe1.visible:
		abe1.position += abe1_direccion * abejas_SPEED * delta
		if abe1.position.x <= 8:
			abe1.position.x = 8
			abe1_direccion.x *= -1
			abe1.play("abe1")
		elif abe1.position.x >= 248:
			abe1.position.x = 248
			abe1_direccion.x *= -1
			abe1.play("abe1")
		if abe1.position.y <= 12:
			abe1.position.y = 12
			abe1_direccion.y *= -1
		elif abe1.position.y >= 108:
			abe1.position.y = 108
			abe1_direccion.y *= -1
	if abe2 != null and is_instance_valid(abe2) and abe2.visible:
		abe2.position += abe2_direccion * abejas_SPEED * delta
		if abe2.position.x <= 8:
			abe2.position.x = 8
			abe2_direccion.x *= -1
			abe2.play("abe2")
		elif abe2.position.x >= 248:
			abe2.position.x = 248
			abe2_direccion.x *= -1
			abe2.play("abe2")
		if abe2.position.y <= 12:
			abe2.position.y = 12
			abe2_direccion.y *= -1
		elif abe2.position.y >= 108:
			abe2.position.y = 108
			abe2_direccion.y *= -1
	if abe3 != null and is_instance_valid(abe3) and abe3.visible:
		abe3.position += abe3_direccion * abejas_SPEED * delta
		if abe3.position.x <= 8:
			abe3.position.x = 8
			abe3_direccion.x *= -1
			abe3.play("abe3")
		elif abe3.position.x >= 248:
			abe3.position.x = 248
			abe3_direccion.x *= -1
			abe3.play("abe3")
		if abe3.position.y <= 12:
			abe3.position.y = 12
			abe3_direccion.y *= -1
		elif abe3.position.y >= 108:
			abe3.position.y = 108
			abe3_direccion.y *= -1
func mover_burbujas(delta: float) -> void:
	if current_room_id != room_ids["pozo5"] and current_room_id != room_ids["pozo4"] and current_room_id != room_ids["pozo3"]\
	 and current_room_id != room_ids["pozo2"] and current_room_id != room_ids["pozo1"]:
		return
	if burbu1 != null and is_instance_valid(burbu1) and burbu1.visible:
		burbu1.position += burbu1_direccion * BURBUJAS_SPEED * delta
		if burbu1.position.x <= 86:
			burbu1.position.x = 86
			burbu1_direccion.x *= -1
			burbu1.play("burbu1")
		elif burbu1.position.x >= 176:
			burbu1.position.x = 176
			burbu1_direccion.x *= -1
			burbu1.play("burbu1")
		if burbu1.position.y <= 8:
			burbu1.position.y = 8
			burbu1_direccion.y *= -1
		elif burbu1.position.y >= 106:
			burbu1.position.y = 106
			burbu1_direccion.y *= -1
	if burbu2 != null and is_instance_valid(burbu2) and burbu2.visible:
		burbu2.position += burbu2_direccion * BURBUJAS_SPEED * delta
		if burbu2.position.x <= 86:
			burbu2.position.x = 86
			burbu2_direccion.x *= -1
			burbu2.play("burbu2")
		elif burbu2.position.x >= 176:
			burbu2.position.x = 176
			burbu2_direccion.x *= -1
			burbu2.play("burbu2")
		if burbu2.position.y <= 8:
			burbu2.position.y = 8
			burbu2_direccion.y *= -1
		elif burbu2.position.y >= 106:
			burbu2.position.y = 106
			burbu2_direccion.y *= -1
	if burbu3 != null and is_instance_valid(burbu3) and burbu3.visible:
		burbu3.position += burbu3_direccion * BURBUJAS_SPEED * delta
		if burbu3.position.x <= 86:
			burbu3.position.x = 86
			burbu3_direccion.x *= -1
			burbu3.play("burbu3")
		elif burbu3.position.x >= 176:
			burbu3.position.x = 176
			burbu3_direccion.x *= -1
			burbu3.play("burbu3")
		if burbu3.position.y <= 8:
			burbu3.position.y = 8
			burbu3_direccion.y *= -1
		elif burbu3.position.y >= 106:
			burbu3.position.y = 106
			burbu3_direccion.y *= -1
	if burbu4 != null and is_instance_valid(burbu4) and burbu4.visible:
		burbu4.position += burbu4_direccion * BURBUJAS_SPEED * delta
		if burbu4.position.x <= 86:
			burbu4.position.x = 86
			burbu4_direccion.x *= -1
			burbu4.play("burbu4")
		elif burbu4.position.x >= 176:
			burbu4.position.x = 176
			burbu4_direccion.x *= -1
			burbu4.play("burbu4")
		if burbu4.position.y <= 8:
			burbu4.position.y = 8
			burbu4_direccion.y *= -1
		elif burbu4.position.y >= 106:
			burbu4.position.y = 106
			burbu4_direccion.y *= -1
func mover_arana(delta: float) -> void:
	if current_room_id != room_ids["arana"]:
		return
	if arana != null and is_instance_valid(arana) and arana.visible:
		if bolsillo_1 == "pecera" or bolsillo_2 == "pecera":
			arana_tembla_por_pecera = true
			arana.position.x = 28
			iniciar_movimiento_arana()
		else:
			if arana_tembla_por_pecera:
				detener_movimiento_arana()
				arana_tembla_por_pecera = false
			if not player.muerte_activa:
				# Si veníamos de estar muertos,
				# detenemos el temblor UNA sola vez
				if arana_estaba_muerta:
					detener_movimiento_arana()
					arana_estaba_muerta = false
				if arana.position.x <= 256:
					arana.position += arana_direccion * arana_SPEED * delta
					arana_direccion.x = 1
			else:
				arana_estaba_muerta = true
				iniciar_movimiento_arana()
func iniciar_ojos_bosque() -> void:
	ojos_timer = 0.0
	ojos_fase = 0
	if current_room_id != room_ids["bosque"]:
		return
	ojo1.stop()
	ojo2.stop()
	ojo3.stop()
	ojo4.stop()
	ojo1.frame = 0
	ojo2.frame = 0
	ojo3.frame = 0
	ojo4.frame = 0
	ojo4.play("ojo")
func iniciar_rana_choza() -> void:
	rana_timer = 0.0
	rana_reproducciones_restantes = randi_range(0, 3)
	rana_en_espera = false
	rana.stop()
	rana.frame = 0
	# Si el sorteo da 0, no reproduce nada.
	if rana_reproducciones_restantes == 0:
		rana_en_espera = true
		return
	# Primera reproducción.
	rana.play("rana")
	rana_reproducciones_restantes -= 1
func actualizar_rana(delta: float) -> void:
	if current_room_id != room_ids["choza"]:
		return
	if rana == null or not is_instance_valid(rana):
		return
	# Contamos los 4 segundos desde que comenzó
	# este ciclo.
	rana_timer += delta
	# Mientras queden reproducciones del grupo,
	# esperamos a que termine la actual y lanzamos
	# inmediatamente la siguiente.
	if rana_reproducciones_restantes > 0:
		if not rana.is_playing():
			rana.frame = 0
			rana.play("rana")
			rana_reproducciones_restantes -= 1
		return
	# Ya hemos hecho todas las reproducciones
	# sorteadas. Esperamos hasta los 4 segundos.
	if rana_timer >= 4.0:
		rana_timer = 0.0
		# Nuevo sorteo: 0, 1, 2 o 3.
		rana_reproducciones_restantes = randi_range(0, 3)
		rana.stop()
		rana.frame = 0
		if rana_reproducciones_restantes > 0:
			rana.play("rana")
			rana_reproducciones_restantes -= 1
func actualizar_ojos(delta: float) -> void:
	if current_room_id != room_ids["bosque"]:
		return
	ojos_timer += delta
	# OJO 2 -> 1 segundo después de OJO 4
	if ojos_fase == 0 and ojos_timer >= 1.0:
		ojos_fase = 1
		ojo2.play("ojo")
	# OJO 3 -> 1 segundo después de OJO 2
	elif ojos_fase == 1 and ojos_timer >= 2.0:
		ojos_fase = 2
		ojo3.play("ojo")
	# OJO 1 -> 0,5 segundos después de OJO 3
	elif ojos_fase == 2 and ojos_timer >= 2.5:
		ojos_fase = 3
		ojo1.play("ojo")
	# Un segundo después vuelve a empezar con OJO 4
	elif ojos_fase == 3 and ojos_timer >= 3.5:
		ojos_timer = 0.0
		ojos_fase = 0
		ojo4.play("ojo")
func _physics_process(delta: float) -> void:
	actualizar_bucle_jungla(delta)
	if juego_pausado or loading:
		return
	if Input.is_key_pressed(KEY_Q) \
	or Input.is_key_pressed(KEY_W) \
	or Input.is_key_pressed(KEY_SPACE) \
	or Input.is_key_pressed(KEY_ENTER) \
	or movil_left_pressed \
	or movil_right_pressed \
	or movil_jump_pressed \
	or movil_use_pressed:
		reiniciar_inactividad_pies()
	else:
		actualizar_inactividad_pies(delta)
	actualizar_transicion_menta_background(delta)
	actualizar_transicion_agua_background(delta)
	comprobar_tapon_area()
	mover_burbuja_player(delta)
	actualizar_ojos(delta)
	actualizar_rana(delta)
	mover_rocas_cueva(delta)
	comprobar_coco()
	actualizar_flecha(delta)
	mover_arana(delta)
	comprobar_cocodrilo_area()
	comprobar_pavo_area()
	actualizar_boca_cocodrilo()
	mover_aguila(delta)
	mover_burbujas(delta)
	mover_abejas(delta)
	mover_murcielagos(delta)
	mover_caballitos(delta)
	mover_peces(delta)
	# MOVIMIENTO DEL CARACOL
	if caracol != null:
		if current_room_id == room_ids["ventana_playa"] or current_room_id == room_ids["pavo"]:
			if caracol.visible:
				caracol.position.x -= 15.0 * delta
				if caracol.position.x <= 8.0:
					caracol.position.x = 248.0
	mover_nube_totem(delta)
	mover_indio1(delta)
	# ASCENSOR DEL GEISER
	if ascensor != null:
		if current_room_id == room_ids["geiser"]:
			if geiser != null and geiser.visible:
				if bolsillo_1 != "espinacas" and bolsillo_2 != "espinacas":
					return
				# Si Wally está sobre el ascensor
				# y todavía no está pegado a él,
				# comenzamos la subida.
				if not player.pegado_al_ascensor:
					if abs(player.position.x - ascensor.position.x) <= 8.0:
						player.pegado_al_ascensor = true
						player.cancel_jump()
						efecto_paso.stop()
						# Centramos a Wally sobre el ascensor.
						player.position.x = ascensor.position.x
						# Colocamos sus pies exactamente sobre la plataforma.
						player.position.y = (ascensor.position.y - player.FEET_OFFSET)
						player.current_floor = ascensor
						player.standing_on_floor = true
				# ASCENSOR SUBIENDO
				if player.pegado_al_ascensor:
					# Posición anterior.
					ascensor_y_anterior = ascensor.position.y
					# Subir ascensor.
					ascensor.position.y -= (
						ASCENSOR_SPEED * delta
					)
					# No pasar de Y=16.
					if ascensor.position.y < ASCENSOR_Y_MAXIMO:
						ascensor.position.y = (
							ASCENSOR_Y_MAXIMO
						)
					# MOVER A WALLY EXACTAMENTE LO MISMO
					var desplazamiento_y := (
						ascensor.position.y
						- ascensor_y_anterior
					)
					player.position.y += desplazamiento_y
					# Wally permanece centrado sobre el ascensor.
					player.position.x = ascensor.position.x
					# HEMOS LLEGADO ARRIBA
					if ascensor.position.y <= ASCENSOR_Y_MAXIMO:
						ascensor.position.y = ASCENSOR_Y_MAXIMO
						player.position.y = (
							ascensor.position.y
							- player.FEET_OFFSET
						)
						player.position.x = ascensor.position.x
						player.current_floor = ascensor
						player.standing_on_floor = true
						# Ya puede volver a moverse normalmente.
						player.pegado_al_ascensor = false
			# GEISER APAGADO
			else:
				ascensor.position.y = ASCENSOR_Y_INICIAL
				# Por seguridad, liberamos a Wally.
				player.pegado_al_ascensor = false
	# ASCENSOR 2 - HABITACIÓN ÁGUILA
	if ascensor2 != null and is_instance_valid(ascensor2):
		if current_room_id == room_ids["aguila"]:
			# Solo continúa si Wally llega
			# procedente del ascensor del geiser.
			if player.pegado_al_ascensor:
				# Posición anterior.
				ascensor2_y_anterior = ascensor2.position.y
				# Subir ascensor2.
				ascensor2.position.y -= (
					ASCENSOR2_SPEED * delta
				)
				# No pasar de Y=64.
				if ascensor2.position.y < ASCENSOR2_Y_MAXIMO:
					ascensor2.position.y = (
						ASCENSOR2_Y_MAXIMO
					)
				# MOVER A WALLY EXACTAMENTE LO MISMO
				var desplazamiento_y := (
					ascensor2.position.y
					- ascensor2_y_anterior
				)
				player.position.y += desplazamiento_y
				# Wally permanece centrado sobre ascensor2.
				player.position.x = ascensor2.position.x
				# HEMOS LLEGADO A Y=64
				if ascensor2.position.y <= ASCENSOR2_Y_MAXIMO:
					ascensor2.position.y = ASCENSOR2_Y_MAXIMO
					player.position.y = (
						ascensor2.position.y
						- player.FEET_OFFSET
					)
					player.position.x = ascensor2.position.x
					player.current_floor = ascensor2
					player.standing_on_floor = true
					# Wally vuelve a estar disponible.
					player.pegado_al_ascensor = false
	# GOTA CAYENDO
	if gota != null:
		if current_room_id == room_ids["pozo5"]:
			if gota_cayendo:
				gota.position.y += 16.0 * delta
				if gota.position.y >= 108.0:
					gota.position.y = 108.0
					gota_cayendo = false
					gota.frame = 1
					gota.play("gota")
# CONTROL DE LA TECLA ENTER / USAR MÓVIL
	if (not Input.is_key_pressed(KEY_ENTER) and not Input.is_key_pressed(KEY_UP) and not movil_use_pressed):
		enter_key_released = true
	# Y que el jugador no se haya muerto
	if player.muerte_activa:
		return
	# ACTIVAR SALIDA CON ENTER
	if enter_exit_active != null:
		if exits_enabled:
			if (    Input.is_key_pressed(KEY_ENTER)    or Input.is_key_pressed(KEY_UP)    or movil_use_pressed):
				# Solo activamos la puerta si ENTER
				# había sido soltado anteriormente.
				if enter_key_released:
					if player.muerte_activa:
						return
					if zona_puerta:
						var target_room := enter_exit_target_room
						var entrance := enter_exit_entrance
						# Bloqueamos ENTER hasta que el jugador
						# vuelva a soltar la tecla.
						enter_key_released = false
						request_room_change(target_room,entrance)
# PUZZLE DEL CANGREJO
	if (    Input.is_key_pressed(KEY_ENTER)    or Input.is_key_pressed(KEY_UP)    or movil_use_pressed):
		if current_room_id == room_ids["playa_cangrejo"]:
			if enter_key_released:
				if cangrejo_area_activa:
					enter_key_released = false
					resolver_cangrejo_playa()
# PUZZLE DE los palos y  PUZZLE DEL fuelle
	if (    Input.is_key_pressed(KEY_ENTER)    or Input.is_key_pressed(KEY_UP)    or movil_use_pressed):
		if current_room_id == room_ids["herreria"]:
			if enter_key_released:
				if fuego_herreria_area_activa:
					enter_key_released = false
					resolver_cenizas()
					resolver_fuego()
# PUZZLE gota
	if gota_area_activa:
		if current_room_id == room_ids["pozo5"]:
			resolver_gota()
# PUZZLE DEL PINCHO Y HERBERT
	if (    Input.is_key_pressed(KEY_ENTER)    or Input.is_key_pressed(KEY_UP)    or movil_use_pressed):
		if current_room_id == room_ids["herbert"]:
			if enter_key_released:
				if pincho_area_activa:
					enter_key_released = false
					resolver_pincho()
				elif fuego_herbert_area_activa:
					enter_key_released = false
					resolver_herbert()
	# PUZZLE MENTA
	if (    Input.is_key_pressed(KEY_ENTER)    or Input.is_key_pressed(KEY_UP)    or movil_use_pressed):
		if current_room_id == room_ids["bosque_frio"]:
			if enter_key_released:
				if menta_area_activa:
					enter_key_released = false
					resolver_menta()
	# PUZZLE AGUJERO
	if (    Input.is_key_pressed(KEY_ENTER)    or Input.is_key_pressed(KEY_UP)    or movil_use_pressed):
		if current_room_id == room_ids["pozo"]:
			if enter_key_released:
				if agujero_area_activa:
					enter_key_released = false
					resolver_agujero()
	# PUZZLE ARMARIO
	if current_room_id == room_ids["peces"]:
		if armario_area_activa:
			resolver_armario()
	# PUZZLE BOTELLA
	if (    Input.is_key_pressed(KEY_ENTER)    or Input.is_key_pressed(KEY_UP)    or movil_use_pressed):
		if current_room_id == room_ids["cocodrilo"]:
			if enter_key_released:
				if botella_area_activa:
					enter_key_released = false
					resolver_botella()
	# PUZZLE HACHA
	if (    Input.is_key_pressed(KEY_ENTER)    or Input.is_key_pressed(KEY_UP)    or movil_use_pressed):
		if current_room_id == room_ids["coche"]:
			if enter_key_released:
				if coche_area_activa:
					enter_key_released = false
					resolver_hacha()
	# PUZZLE WILMA
	if (    Input.is_key_pressed(KEY_ENTER)    or Input.is_key_pressed(KEY_UP)    or movil_use_pressed):
		if current_room_id == room_ids["wilma"]:
			if enter_key_released:
				if wilma_area_activa:
					enter_key_released = false
					resolver_wilma()
	# DISPARAR FLECHA
	if (    Input.is_key_pressed(KEY_ENTER)    or Input.is_key_pressed(KEY_UP)    or movil_use_pressed):
		if enter_key_released:
			if bolsillo_1 == "arcoflechas" or bolsillo_2 == "arcoflechas":
				if not flecha_activa and flecha_cooldown <= 0.0 and not zona_puerta and not efecto_escalar.playing:
					enter_key_released = false
					disparar_flecha()
	# PUZZLE DEL totem
	if (    Input.is_key_pressed(KEY_ENTER)    or Input.is_key_pressed(KEY_UP)    or movil_use_pressed):
		if current_room_id == room_ids["totem"]:
			if enter_key_released:
				if indio_totem_area_activa:
					enter_key_released = false
					resolver_totem()
	# TECLA 1
# Detectamos que la tecla ha sido soltada.
	if not Input.is_key_pressed(KEY_1) and not movil_tecla_1_pressed:
		key_1_released = true
		bloquear_recogida = false
	# Solo hacemos una acción por pulsación.
	if Input.is_key_pressed(KEY_1) or movil_tecla_1_pressed:
		if key_1_released:
			# Bloqueamos la tecla hasta que se suelte.
			key_1_released = false
			if bloquear_recogida:
				return
			# ======================================
			# SI HAY UN OBJETO EN EL SUELO
			# ======================================
			if objeto_activo != null:
				var object_key: String = objeto_activo.get_meta("object_key")

				# El pincho no se puede recoger hasta resolver su puzzle.
				if object_key == "pincho" and not pincho_activado:
					return

				if player.muerte_activa:
					return

				pick_up_object_pocket_1(object_key,objeto_activo)
			# ======================================
			# SI NO HAY OBJETO, DEJAMOS EL QUE
			# TENEMOS EN EL BOLSILLO 1
			# ======================================
			elif bolsillo_1 != "":
				if player.muerte_activa:
					return
				drop_object_pocket_1()
	# TECLA 2
	# Detectamos que la tecla ha sido soltada.
	if not Input.is_key_pressed(KEY_2) and not movil_tecla_2_pressed:
		key_2_released = true
		bloquear_recogida2 = false
# Solo hacemos una acción por pulsación.
	if Input.is_key_pressed(KEY_2) or movil_tecla_2_pressed:
		if key_2_released:
			# Bloqueamos la tecla hasta que se suelte.
			key_2_released = false
			if bloquear_recogida2:
				return
			# ======================================
			# SI HAY UN OBJETO EN EL SUELO
			# ======================================
			if objeto_activo != null:
				var object_key: String = objeto_activo.get_meta("object_key")

				# El pincho no se puede recoger hasta resolver su puzzle.
				if object_key == "pincho" and not pincho_activado:
					return

				if player.muerte_activa:
					return

				pick_up_object_pocket_2(object_key,objeto_activo)
			# ======================================
			# SI NO HAY OBJETO, DEJAMOS EL QUE
			# TENEMOS EN EL BOLSILLO 2
			# ======================================
			elif bolsillo_2 != "":
				if player.muerte_activa:
					return
				drop_object_pocket_2()
func create_ground() -> void:
	var ground := StaticBody2D.new()
	ground.name = "Ground"
	# MARCAMOS ESTE OBJETO COMO SUELO
	ground.set_meta("ground", true)
	var collision_shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	if current_room_id != room_ids["playa_cangrejo"]:
	# Todo el ancho de la pantalla.
		rectangle.size = Vector2(256,8)
		ground.position = Vector2(128,124)
		collision_shape.shape = rectangle
	# El suelo empieza en Y = 120.
	# Como la posición es el centro,
	# lo situamos en 124 para que ocupe
	# desde 120 hasta 128.
		ground.add_child(collision_shape)
		collisions_layer.add_child(ground)
func create_chest() -> void:
	# GRÁFICO DEL COFRE
	var chest_sprite := Sprite2D.new()
	chest_sprite.name = "Chest"
	chest_sprite.texture = load("res://assets/cofre.png")
	if current_room_id == room_ids["ventana_playa"]:
		chest_sprite.position = Vector2(92,108)
	else:
		chest_sprite.position = Vector2(100,108)
	overlay_layer.add_child(chest_sprite)
func create_enter_exit(exit_position: Vector2,exit_size: Vector2,target_room: int,entrance: String) -> void:
	var exit_area := Area2D.new()
	exit_area.name = "EnterExit"
	exit_area.position = exit_position
	var collision_shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	rectangle.size = exit_size
	collision_shape.shape = rectangle
	exit_area.add_child(collision_shape)
	collisions_layer.add_child(exit_area)
	exit_area.body_entered.connect(
		func(body):
			if body != player:
				return
			enter_exit_active = exit_area
			enter_exit_target_room = target_room
			enter_exit_entrance = entrance
			zona_puerta = true
	)
	
	exit_area.body_exited.connect(
		func(body):
			if body != player:
				print("RECHAZADO: body no es player")
				return
			if enter_exit_active == exit_area:
				enter_exit_active = null
				zona_puerta = false
)
# CREAR PLATAFORMA INVISIBLE
func create_platform(platform_name: String,platform_position: Vector2,platform_size: Vector2) -> void:
	var platform := StaticBody2D.new()
	platform.name = platform_name
	if platform_name == "ascensor":
		ascensor = platform
	if platform_name == "ascensor2":
		ascensor2 = platform
	# La marcamos como plataforma.
	platform.set_meta("floor", true)
	# Guardamos el ancho de la plataforma.
	platform.set_meta("platform_width",platform_size.x)
	# La añadimos al grupo que Player busca
	# para detectar plataformas durante el salto.
	platform.add_to_group("floors")
	var collision_shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	rectangle.size = platform_size
	collision_shape.shape = rectangle
	# COLISIÓN DE UNA SOLA DIRECCIÓN
	#
	# Wally puede atravesar la plataforma
	# por debajo y por los lados, pero puede
	# caer encima.
	collision_shape.one_way_collision = true
	collision_shape.one_way_collision_margin = 1.1
	platform.position = platform_position
	platform.add_child(collision_shape)
	collisions_layer.add_child(platform)
func pick_up_object_pocket_1(object_key: String,object_node: Area2D) -> void:
	if not player.standing_on_floor:
		return
	var old_object := ""
	if bolsillo_1 != "":
		old_object = bolsillo_1
		objetos[old_object]["estado"] = objeto_en_pantalla
		objetos[old_object]["pantalla"] = current_room_id
		objetos[old_object]["posicion_x"] = object_node.position.x
		objetos[old_object]["posicion_y"] = object_node.position.y
	bolsillo_1 = object_key
	if current_room_id == room_ids["pavo"] and object_key == "puding":
		pavo_saliendo = false
		mostrar_texto_pavo()
	if current_room_id == room_ids["playa_cangrejo"]:
		if object_key == "sandalias" or old_object == "sandalias":
			call_deferred("crear_suelo_playa")
	objetos[object_key]["estado"] = objeto_bolsillo_1
	update_pocket_display(1,bolsillo_1)
	objeto_activo = null
	object_node.queue_free()
	efecto_coger_dejar.play()
	if old_object != "":
		create_game_object(old_object,objetos[old_object])
func drop_object_pocket_1() -> void:
	# Si no hay nada, no hacemos nada.
	if bolsillo_1 == "":
		return
	if not player.standing_on_floor:
		return
	var object_key := bolsillo_1
	if current_room_id == room_ids["pavo"] and object_key == "puding":
		pavo_saliendo = true
	objetos[object_key]["estado"] = objeto_en_pantalla
	objetos[object_key]["pantalla"] = current_room_id
	if  player.facing_direction == -1:
		objetos[object_key]["posicion_x"] = player.position.x - 8
	else:
		objetos[object_key]["posicion_x"] = player.position.x + 8
	objetos[object_key]["posicion_y"] = player.position.y + 8
	bolsillo_1 = ""
	if object_key == "sandalias" and current_room_id == room_ids["playa_cangrejo"]:
		call_deferred("crear_suelo_playa")
	update_pocket_display(1,"")
	create_game_object(object_key,objetos[object_key])
	efecto_coger_dejar.play()
func update_pocket_display(pocket_number: int,object_key: String) -> void:
	var sprite: Sprite2D
	if pocket_number == 1:
		if bolsillo_sprite_1 != null:
			bolsillo_sprite_1.queue_free()
			bolsillo_sprite_1 = null
		if bolsillo_escrito_sprite_1 != null:
			bolsillo_escrito_sprite_1.queue_free()
			bolsillo_escrito_sprite_1 = null
		if object_key == "":
			return
		var imagen_final: String = objetos[object_key]["texto1"]
		if object_key == "botella" and botella_resuelta == true:
			imagen_final = objetos[object_key]["texto2"]
		sprite = Sprite2D.new()
		sprite.name = "Pocket2Object"
		sprite.texture = load("res://assets/objetos/" + imagen_final + ".png")
		sprite.position = Vector2(8, 144)
		overlay_layer.add_child(sprite)
		bolsillo_sprite_1 = sprite
		var texto_escrito: String = objetos[object_key]["texto1"]
		if object_key == "cubo" and cubo_activado_por_geiser:
			texto_escrito = objetos[object_key]["texto2"]
		if object_key == "concha" and concha_llena:
			texto_escrito = objetos[object_key]["texto2"]
		if object_key == "botella" and botella_resuelta:
			texto_escrito = objetos[object_key]["texto2"]
		if object_key == "hacha" and hacha_resuelta:
			texto_escrito = objetos[object_key]["texto2"]
		var escrito := Sprite2D.new()
		escrito.texture = load("res://assets/escritos/" + texto_escrito + ".png")
		escrito.position = Vector2(60, 144)
		escrito.modulate = Color("#00FF00")
		overlay_layer.add_child(escrito)
		bolsillo_escrito_sprite_1 = escrito
	elif pocket_number == 2:
		if bolsillo_sprite_2 != null:
			bolsillo_sprite_2.queue_free()
			bolsillo_sprite_2 = null
		if bolsillo_escrito_sprite_2 != null:
			bolsillo_escrito_sprite_2.queue_free()
			bolsillo_escrito_sprite_2 = null
		if object_key == "":
			return
		var imagen_final: String = objetos[object_key]["texto1"]
		if object_key == "botella" and botella_resuelta == true:
			imagen_final = objetos[object_key]["texto2"]
		sprite = Sprite2D.new()
		sprite.name = "Pocket2Object"
		sprite.texture = load("res://assets/objetos/" + imagen_final + ".png")
		sprite.position = Vector2(8, 160)
		overlay_layer.add_child(sprite)
		bolsillo_sprite_2 = sprite
		var texto_escrito: String = objetos[object_key]["texto1"]
		if object_key == "cubo" and cubo_activado_por_geiser:
			texto_escrito = objetos[object_key]["texto2"]
		if object_key == "concha" and concha_llena:
			texto_escrito = objetos[object_key]["texto2"]
		if object_key == "botella" and botella_resuelta:
			texto_escrito = objetos[object_key]["texto2"]
		if object_key == "hacha" and hacha_resuelta:
			texto_escrito = objetos[object_key]["texto2"]
		var escrito := Sprite2D.new()
		escrito.texture = load("res://assets/escritos/" + texto_escrito +".png")
		escrito.position = Vector2(60, 160)
		escrito.modulate = Color("#00FFFF")
		overlay_layer.add_child(escrito)
		bolsillo_escrito_sprite_2 = escrito
func pick_up_object_pocket_2(object_key: String,object_node: Area2D) -> void:
	if not player.standing_on_floor:
		return
	var old_object := ""
	# GUARDAR EL OBJETO QUE YA ESTABA
	# EN EL BOLSILLO 2
	if bolsillo_2 != "":
		old_object = bolsillo_2
		# EL OBJETO VIEJO PASA AL SUELO
		# EN LA POSICIÓN DEL OBJETO RECOGIDO
		objetos[old_object]["estado"] = objeto_en_pantalla
		objetos[old_object]["pantalla"] = current_room_id
		objetos[old_object]["posicion_x"] = object_node.position.x
		objetos[old_object]["posicion_y"] = object_node.position.y
	# EL NUEVO OBJETO PASA AL BOLSILLO 2
	bolsillo_2 = object_key
	if current_room_id == room_ids["pavo"] and object_key == "puding":
		pavo_saliendo = false
		mostrar_texto_pavo()
	if current_room_id == room_ids["playa_cangrejo"]:
		if object_key == "sandalias" or old_object == "sandalias":
			call_deferred("crear_suelo_playa")
	objetos[object_key]["estado"] = objeto_bolsillo_2
	# Actualizamos el gráfico del bolsillo 2.
	update_pocket_display(2,bolsillo_2)
	# QUITAR EL OBJETO DEL SUELO
	objeto_activo = null
	object_node.queue_free()
	efecto_coger_dejar.play()
	# CREAR EN EL SUELO EL OBJETO ANTIGUO
	if old_object != "":
		create_game_object(old_object,objetos[old_object])
# DEJAR OBJETO DEL BOLSILLO 2
func drop_object_pocket_2() -> void:
	# Si no hay nada, no hacemos nada.
	if bolsillo_2 == "":
		return
	if not player.standing_on_floor:
		return
	var object_key := bolsillo_2
	if current_room_id == room_ids["pavo"] and object_key == "puding":
		pavo_saliendo = true
	# ACTUALIZAR DATOS DEL OBJETO
	objetos[object_key]["estado"] = objeto_en_pantalla
	objetos[object_key]["pantalla"] = current_room_id
	if  player.facing_direction == -1:
		objetos[object_key]["posicion_x"] = player.position.x - 8
	else:
		objetos[object_key]["posicion_x"] = player.position.x + 8
	objetos[object_key]["posicion_y"] = player.position.y + 8
	objetos[object_key]["posicion_y"] = player.position.y + 8
	# VACIAR BOLSILLO
	bolsillo_2 = ""
	if object_key == "sandalias" and current_room_id == room_ids["playa_cangrejo"]:
		call_deferred("crear_suelo_playa")
	update_pocket_display(2,"")
	# CREAR OBJETO EN EL SUELO
	create_game_object(object_key,objetos[object_key])
	efecto_coger_dejar.play()
func resolver_cubo_geiser() -> void:
	if cubo_activado_por_geiser:
		return
	if bolsillo_1 == "cubo" or bolsillo_2 == "cubo":
		cubo_activado_por_geiser = true
		if bolsillo_1 == "cubo":
			update_pocket_display(1, bolsillo_1)
		if bolsillo_2 == "cubo":
			update_pocket_display(2, bolsillo_2)
		avanzar_progreso()
func resolver_cangrejo_playa() -> void:
	if bolsillo_1 != "cubo" and bolsillo_2 != "cubo":
		return
	if not cubo_activado_por_geiser:
		return
	if bolsillo_1 == "cubo":
		bolsillo_1 = ""
		update_pocket_display(1,"")
	elif bolsillo_2 == "cubo":
		bolsillo_2 = ""
		update_pocket_display(2,"")
	objetos["cubo"]["estado"] = objeto_no_disponible
	objetos["cubo"]["pantalla"] = current_room_id
	if cangrejo_playa != null:
		cangrejo_playa.stop()
		cangrejo_derrotado = true
		cangrejo_playa.play("cangrejo_mal")
	objetos["pinza"]["estado"] = objeto_en_pantalla
	objetos["pinza"]["pantalla"] = room_ids["playa_cangrejo"]
	create_game_object("pinza",objetos["pinza"])
	cangrejo_area_activa = false
	cangrejo_texto_activado = true
	mostrar_texto_cangrejo()
	avanzar_progreso()
func resolver_pincho() -> void:
	if bolsillo_1 != "pinza" and bolsillo_2 != "pinza":
		return
	if bolsillo_1 == "pinza":
		bolsillo_1 = ""
		update_pocket_display(1,"")
	elif bolsillo_2 == "pinza":
		bolsillo_2 = ""
		update_pocket_display(2,"")
	objetos["pinza"]["estado"] = objeto_no_disponible
	objetos["pinza"]["pantalla"] = current_room_id
	if cola_leon != null:
		cola_leon_derrotado = true
		cola_leon.play("cola_leon")
		# Guardamos la nueva posición para futuras entradas
		# en la habitación.
		objetos["pincho"]["posicion_x"] = 218
		objetos["pincho"]["posicion_y"] = 112
		var pincho_actual := objects_layer.get_node_or_null("pincho")
		if pincho_actual != null:
			pincho_actual.position = Vector2(218,112)
		background_layer.remove_child(leon1_area)
		background_layer.remove_child(leon2_area)
		pincho_activado = true
		avanzar_progreso()
func resolver_canibal () ->void:
	background_layer.remove_child(indio_wilma)
	background_layer.remove_child(canibal_area)
	avanzar_progreso()
	indio_wilma_derrotado = true
func resolver_choza() -> void:
	if choza_sola_area_activa == true:
		choza_sola_area.get_parent().visible = false
		objetos["concha"]["estado"] = objeto_en_pantalla
		objetos["concha"]["pantalla"] = room_ids["choza"]
		call_deferred("create_game_object","concha",objetos["concha"])
		choza_sola_area_activa = false
		avanzar_progreso()
func resolver_fuego() -> void:
	if bolsillo_1 != "palos" and bolsillo_2 != "palos":
		return
	if bolsillo_1 == "palos":
		bolsillo_1 = ""
		update_pocket_display(1,"")
	elif bolsillo_2 == "palos":
		bolsillo_2 = ""
		update_pocket_display(2,"")
	objetos["palos"]["estado"] = objeto_no_disponible
	objetos["palos"]["pantalla"] = current_room_id
	if fuego_herreria != null:
		fuego_palos_derrotado = true
		fuego_herreria.visible = true
		fuego_herreria.position = Vector2(64,104.1)
		fuego_herreria.play("fuego_herreria")
		fuego_herreria_area_activa = true
		avanzar_progreso()
func resolver_cenizas() -> void:
	if bolsillo_1 != "fuelle" and bolsillo_2 != "fuelle":
		return
	if fuego_palos_derrotado:
		fuego_fuelle_derrotado = true
		fuego_palos_derrotado = false
		fuego_herreria.visible = false
		fuego_herreria.stop()
		objetos["cenizas"]["estado"] = objeto_en_pantalla
		objetos["cenizas"]["pantalla"] = room_ids["herreria"]
		create_game_object("cenizas",objetos["cenizas"])
		fuego_herreria_area_activa = false
		avanzar_progreso()
func mover_nube_totem(delta: float) -> void:
	if nube_totem == null:
		return
	if rayo_totem == null:
		return
	if current_room_id != rayo_totem_room:
		return
	if bolsillo_1 != "fuelle" and bolsillo_2 != "fuelle":
		return
	var direccion := 0.0
	if player.position.x < nube_totem.position.x:
		direccion = 1.0
	elif player.position.x > nube_totem.position.x:
		direccion = -1.0
	# Si están exactamente en la misma X,
	# no hacemos nada.
	if direccion == 0.0:
		return
	var movimiento := direccion * NUBE_TOTEM_SPEED * delta
	nube_totem.position.x += movimiento
	var nueva_x = nube_totem.position.x + movimiento
	if rayo_totem_room == room_ids["totem"] and nueva_x > 224:
		nueva_x = 224
		nube_totem.position.x = nueva_x
	if rayo_totem_room == room_ids["choza"] and nueva_x < 24:
		nueva_x = 24
		nube_totem.position.x = nueva_x
	# El rayo SIEMPRE acompaña a la nube en X.
	rayo_totem.position.x = nube_totem.position.x
	# LA NUBE SALE POR LA DERECHA
	if nube_totem.position.x > 242.0:
		var siguiente_room = rooms[rayo_totem_room]["right"]
		if siguiente_room != null:
			rayo_totem_room = siguiente_room
			nube_totem.position.x = 24.0
			rayo_totem.position.x = 24.0
			actualizar_visibilidad_nube_totem()
		else:
			nube_totem.position.x = 256.0
			rayo_totem.position.x = 256.0
	# LA NUBE SALE POR LA IZQUIERDA
	elif nube_totem.position.x < 14.0:
		var siguiente_room = rooms[rayo_totem_room]["left"]
		if siguiente_room != null:
			rayo_totem_room = siguiente_room
			nube_totem.position.x = 228.0
			rayo_totem.position.x = 228.0
			actualizar_visibilidad_nube_totem()
		else:
			nube_totem.position.x = 32.0
			rayo_totem.position.x = 32.0
# VISIBILIDAD NUBE Y RAYO
func actualizar_visibilidad_nube_totem() -> void:
	if nube_totem == null:
		return
	if rayo_totem == null:
		return
	if current_room_id == rayo_totem_room:
		nube_totem.visible = true
		rayo_totem.visible = true
	else:
		nube_totem.visible = false
		rayo_totem.visible = false
func iniciar_rayo_totem() -> void:
	if rayo_totem == null:
		return
	if current_room_id != rayo_totem_room:
		rayo_totem.visible = false
		return
	if rayo_totem_timer == null:
		rayo_totem_timer = Timer.new()
		rayo_totem_timer.one_shot = true
		add_child(rayo_totem_timer)
		rayo_totem_timer.timeout.connect(
			rayo_totem_timer_timeout
		)
	rayo_totem.visible = false
	rayo_totem_timer.wait_time = randf_range(0.1,2.0)
	rayo_totem_timer.start()
# CONTROL DEL PARPADEO DEL RAYO
func rayo_totem_timer_timeout() -> void:
	if rayo_totem == null:
		return
	# Si Wally ya no está en la habitación
	# donde está el rayo, lo ocultamos.
	if current_room_id != rayo_totem_room:
		rayo_totem.visible = false
		rayo_totem_timer.stop()
		return
	# SI ESTABA OCULTO -> MOSTRAR 0,1 SEGUNDOS
	if not rayo_totem.visible:
		rayo_totem.visible = true
		comprobar_rayo_choza()
		rayo_totem_timer.wait_time = 0.1
		if not juego_pausado:
			efecto_rayo.play()
		rayo_totem_timer.start()
	# SI ESTABA VISIBLE -> OCULTAR Y ESPERAR
	else:
		rayo_totem.visible = false
		rayo_totem_timer.wait_time = randf_range(0.1,2.0)
		rayo_totem_timer.start()
func _on_choza_sola_area_entered(area: Area2D) -> void:
	if rayo_totem_room == room_ids["choza"]:
		if area == rayo_totem_area and rayo_totem.visible:
			resolver_choza()
func gestionar_golpe_indio1() -> void:
	if muerte_iniciada or player.muerte_activa:
		return
	muerte_iniciada = true
	await player.morir()
	# Tras completar la muerte, el siguiente choque
	# volverá a ser el primero.
	indio1_golpes = 0
	muerte_iniciada = false
# MOVIMIENTO DEL INDIO1
func mover_indio1(delta: float) -> void:
	if indio1 == null:
		return
	if not indio1_inicializado:
		return
	# MOVER INDIO
	indio1.position.x += indio1_direccion * INDIO1_SPEED * delta
	# VA HACIA LA IZQUIERDA
	if indio1_direccion < 0.0:
		# Ha llegado a la habitación CHOZA
		if indio1_room == room_ids["choza"]:
			if indio1.position.x <= 12.0:
				indio1.position.x = 12.0
				indio1_direccion = 1.0
				indio1.play("indio1_derecha")
		# Ha salido por la izquierda de otra habitación
		elif indio1.position.x < 8.0:
			var siguiente_room = rooms[indio1_room]["left"]
			if siguiente_room != null:
				indio1_room = siguiente_room
				indio1.position.x = 256.0
				indio1.play("indio1_izquierda")
	# VA HACIA LA DERECHA
	else:
		# Ha llegado a TOTEM
		if indio1_room == room_ids["totem"]:
			if indio1.position.x >= 240.0:
				indio1.position.x = 240.0
				indio1_direccion = -1.0
				indio1.play("indio1_izquierda")
		# Ha salido por la derecha de otra habitación
		elif indio1.position.x > 242.0:
			var siguiente_room = rooms[indio1_room]["right"]
			if siguiente_room != null:
				indio1_room = siguiente_room
				indio1.position.x = 0.0
				indio1.play("indio1_derecha")
	# MOSTRAR SOLO SI WALLY ESTÁ EN SU HABITACIÓN
	indio1.visible = (current_room_id == indio1_room)
func gota_animation_finished() -> void:
	if gota == null:
		return
	if current_room_id != room_ids["pozo5"]:
		return
	gota.position.y = 2.0
	gota.stop()
	gota_cayendo = true
func resolver_gota() -> void:
	if current_room_id != room_ids["pozo5"]:
		return
	else:
		if concha_llena:
			return
	if bolsillo_1 == "concha" or bolsillo_2 == "concha":
		concha_llena = true
		avanzar_progreso()
		if bolsillo_1 == "concha":
			update_pocket_display(1, bolsillo_1)
		if bolsillo_2 == "concha":
			update_pocket_display(2, bolsillo_2)
func resolver_herbert() -> void:
	if fuego_herbert_derrotado == true:
		return
	# COMPROBAR QUE WALLY LLEVA concha
	if bolsillo_1 != "concha" and bolsillo_2 != "concha" :
		return
	if concha_llena == false:
		return
	else:
		if bolsillo_1 == "concha":
			bolsillo_1 = ""
			update_pocket_display(1,"")
		elif bolsillo_2 == "concha":
			bolsillo_2 = ""
			update_pocket_display(2,"")
		objetos["concha"]["estado"] = objeto_no_disponible
		objetos["concha"]["pantalla"] = current_room_id
	fuego_herbert_derrotado = true
	# El texto termina el ciclo actual y no vuelve a empezar
	herbert_saliendo = true
	fuego_herbert.visible = false
	fuego_herbert.stop()
	herbert1.visible = false
	herbert2.visible = true
	avanzar_progreso()
func resolver_menta() -> void:
	if bolsillo_1 != "menta" and bolsillo_2 != "menta":
		return
	if bolsillo_1 == "menta":
		bolsillo_1 = ""
		update_pocket_display(1,"")
	elif bolsillo_2 == "menta":
		bolsillo_2 = ""
		update_pocket_display(2,"")
	objetos["menta"]["estado"] = objeto_no_disponible
	objetos["menta"]["pantalla"] = current_room_id
	objetos["agujero"]["estado"] = objeto_en_pantalla
	objetos["agujero"]["pantalla"] = room_ids["bosque_frio"]
	create_game_object("agujero",objetos["agujero"])
	if current_room_id == room_ids["bosque_frio"]:
		iniciar_transicion_menta_background()
	menta_resuelta = true
	menta_area_activa = false
	# El texto termina el ciclo actual y no vuelve a empezar
	bosque_frio_terminado = true
	if bosque_frio_label != null and is_instance_valid(bosque_frio_label):
		bosque_frio_saliendo = true
	avanzar_progreso()
func resolver_agujero() -> void:
	if bolsillo_1 != "agujero" and bolsillo_2 != "agujero":
		return
	if bolsillo_1 == "agujero":
		bolsillo_1 = ""
		update_pocket_display(1,"")
	elif bolsillo_2 == "agujero":
		bolsillo_2 = ""
		update_pocket_display(2,"")
	objetos["agujero"]["estado"] = objeto_no_disponible
	objetos["agujero"]["pantalla"] = current_room_id
	if current_room_id == room_ids["pozo"]:
		if muro_pozo != null:
			muro_pozo.visible = false
		var muro_pozo_barrera = collisions_layer.get_node_or_null("muro_pozo_izquierda")
		if muro_pozo_barrera != null:
			muro_pozo_barrera.collision_layer = 0
			muro_pozo_barrera.collision_mask = 0
		agujero_resuelta = true
		agujero_area_activa = false
		avanzar_progreso()
func resolver_armario() -> void:
	if bolsillo_1 != "llave_esqueleto" and bolsillo_2 != "llave_esqueleto":
		return
	if bolsillo_1 == "llave_esqueleto":
		bolsillo_1 = ""
		update_pocket_display(1,"")
	elif bolsillo_2 == "llave_esqueleto":
		bolsillo_2 = ""
		update_pocket_display(2,"")
	objetos["llave_esqueleto"]["estado"] = objeto_no_disponible
	objetos["llave_esqueleto"]["pantalla"] = current_room_id
	objetos["espinacas"]["estado"] = objeto_en_pantalla
	objetos["espinacas"]["pantalla"] = room_ids["peces"]
	create_game_object("espinacas",objetos["espinacas"])
	if current_room_id == room_ids["peces"]:
		if armario != null:
			armario.visible = false
		armario_resuelta = true
		armario_area_activa = false
		avanzar_progreso()
func resolver_botella() -> void:
	# COMPROBAR QUE WALLY LLEVA botella y sacacorchos
	if botella_resuelta == true:
			return
	if bolsillo_1 != "botella" and bolsillo_2 != "botella":
		return
	if bolsillo_1 != "sacacorchos" and bolsillo_2 != "sacacorchos":
		return
	botella_resuelta = true
	if bolsillo_1 == "sacacorchos":
		bolsillo_1 = ""
		update_pocket_display(1,"")
	elif bolsillo_2 == "sacacorchos":
		bolsillo_2 = ""
		update_pocket_display(2,"")
	if bolsillo_1 == "botella":
		update_pocket_display(1, bolsillo_1)
	if bolsillo_2 == "botella":
		update_pocket_display(2, bolsillo_2)
	objetos["sacacorchos"]["estado"] = objeto_no_disponible
	objetos["sacacorchos"]["pantalla"] = current_room_id
	if current_room_id == room_ids["cocodrilo"]:
		botella_area_activa = false
		avanzar_progreso()
func resolver_hacha() -> void:
	if hacha_resuelta == true:
			return
	if bolsillo_1 != "hacha" and bolsillo_2 != "hacha":
		return
	if bolsillo_1 != "botella" and bolsillo_2 != "botella":
		return
	if botella_resuelta != true:
		return
	hacha_resuelta = true
	if bolsillo_1 == "botella":
		bolsillo_1 = ""
		update_pocket_display(1,"")
	elif bolsillo_2 == "botella":
		bolsillo_2 = ""
		update_pocket_display(2,"")
	if bolsillo_1 == "hacha":
		update_pocket_display(1, bolsillo_1)
	if bolsillo_2 == "hacha":
		update_pocket_display(2, bolsillo_2)
	objetos["botella"]["estado"] = objeto_no_disponible
	objetos["botella"]["pantalla"] = current_room_id
	if current_room_id == room_ids["coche"]:
		coche_area_activa = false
		avanzar_progreso()
func resolver_wilma() -> void:
	if wilma_resuelta == true:
		return
# SI EL HACHA NO ESTA AFILADA NO RESOLVER PUZZLE#
	if hacha_resuelta != true:
		return
	if bolsillo_1 != "hacha" and bolsillo_2 != "hacha":
		return
	wilma_resuelta = true
	if current_room_id == room_ids["wilma"]:
		wilma_area_activa = false
		liana_wilma.visible = false
		if wilma1 != null:
			var tween := create_tween()
			tween.tween_property(wilma1,"position:y",92.0,1.5)
			tween.tween_callback(
				func():
					wilma1.visible = false
					wilma2.visible = true
			)
			pie2_overlay.visible = false
			avanzar_progreso()
func mover_arana2() -> void:
	if arana == null:
		return
	if arana_temblor_direccion == 0:
		# Primera mitad: desplazamiento de 1 píxel
		if randi_range(0, 1) == 0:
			arana.position.x = arana_posicion_original_x - 1
		else:
			arana.position.x = arana_posicion_original_x + 1
		arana_temblor_direccion = 1
	else:
		# Segunda mitad: volver siempre al punto original
		arana.position.x = arana_posicion_original_x
		arana_temblor_direccion = 0
func iniciar_movimiento_arana() -> void:
	if arana == null:
		return
	# Si ya existe el timer, no creamos otro
	if arana_temblor_timer != null:
		return
	arana_posicion_original_x = arana.position.x
	arana_temblor_timer = Timer.new()
	arana_temblor_timer.wait_time = 0.25
	arana_temblor_timer.autostart = true
	arana_temblor_timer.timeout.connect(mover_arana2)
	add_child(arana_temblor_timer)
func detener_movimiento_arana() -> void:
	if arana_temblor_timer != null:
		arana_temblor_timer.stop()
		arana_temblor_timer.queue_free()
		arana_temblor_timer = null
	if arana != null:
		arana.position.x = arana_posicion_original_x
	arana_temblor_direccion = 0
func actualizar_boca_cocodrilo() -> void:
	if current_room_id != room_ids["cocodrilo"]:
		return
	if bocacocodrilo == null or not is_instance_valid(bocacocodrilo):
		return
	if bocacocodrilo_muerte_activa:
		return
	# Con el bolso de Wilma, la boca permanece cerrada
	if bolsillo_1 == "bolso_wilma" or bolsillo_2 == "bolso_wilma":
		bocacocodrilo.frame = 0
		return
	# Sin el bolso, depende de la posición de Wally
	if player.position.x >= 188:
		bocacocodrilo.frame = 0
	elif player.position.x >= 162:
		bocacocodrilo.frame = 1
	else:
		bocacocodrilo.frame = 2
func comprobar_cocodrilo_area() -> void:
	if not cocodrilo_area_activa:
		return
	if bolsillo_1 == "bolso_wilma" or bolsillo_2 == "bolso_wilma":
		return
	if bocacocodrilo_muerte_activa:
		return
	bocacocodrilo_muerte_activa = true
	# La boca empieza a reproducir la animación completa en bucle
	bocacocodrilo.sprite_frames.set_animation_loop(bocacocodrilo.animation,true)
	bocacocodrilo.play()
	player.position = Vector2(148,104)
	iniciar_muerte_cocodrilo()
func comprobar_pavo_area() -> void:
	if not pavo_area_activa:
		return
	if bolsillo_1 == "puding" or bolsillo_2 == "puding":
		return
	if pavo_muerte_activa:
		return
	pavo_muerte_activa = true
	player.position = Vector2(118,104)
	iniciar_muerte_pavo()
func crear_suelo_playa() -> void:
	# Borramos la plataforma anterior si existe.
	if is_instance_valid(suelo_playa):
		suelo_playa.queue_free()
		suelo_playa = null
	# CON SANDALIAS
	if bolsillo_1 == "sandalias" or bolsillo_2 == "sandalias":
		suelo_playa = StaticBody2D.new()
		suelo_playa.name = "suelo_playa"
		suelo_playa.set_meta("floor", true)
		suelo_playa.set_meta("platform_width", 176.0)
		suelo_playa.add_to_group("floors")
		var collision_shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2(176, 8)
		collision_shape.shape = rectangle
		collision_shape.one_way_collision = true
		collision_shape.one_way_collision_margin = 1.1
		suelo_playa.position = Vector2(168,124)
		suelo_playa.add_child(collision_shape)
		collisions_layer.add_child(suelo_playa)
# DISPARAR FLECHA
func disparar_flecha() -> void:
	if flecha_activa:
		return
	# CREAR LA FLECHA
	flecha = Sprite2D.new()
	# Dirección de Wally
	flecha_direccion = player.current_direction
	# Si por alguna razón Wally está quieto,
	# usamos su última dirección conocida.
	if flecha_direccion == 0:
		flecha_direccion = player.facing_direction
	# CARGAR BITMAP
	if flecha_direccion < 0:
		flecha.texture = load("res://assets/flecha_izq.png")
	else:
		flecha.texture = load("res://assets/flecha_der.png")
	# Primero metemos la flecha en la misma capa que Wally.
	objects_layer.add_child(flecha)
	# Ahora sí usamos la posición global de Wally.
	flecha.global_position = player.global_position
	flecha.visible = true
	flecha_activa = true
# ACTUALIZAR FLECHA
func actualizar_flecha(delta: float) -> void:
	# CUENTA ATRÁS DEL TIEMPO ENTRE FLECHAS
	if flecha_cooldown > 0.0:
		flecha_cooldown -= delta
		if flecha_cooldown < 0.0:
			flecha_cooldown = 0.0
	# NO HAY FLECHA
	if not flecha_activa:
		return
	if flecha == null or not is_instance_valid(flecha):
		flecha_activa = false
		return
	# MOVER FLECHA
	flecha.position.x += flecha_direccion * FLECHA_SPEED * delta
	# COMPROBAR INDIO1
	if indio1 != null and is_instance_valid(indio1):
		if indio1.visible and current_room_id == indio1_room:
			var distancia = abs(
				flecha.global_position.x -
				indio1.global_position.x
			)
			var distancia_y = abs(
				flecha.global_position.y -
				indio1.global_position.y
			)
			if distancia <= 8.0 and distancia_y <= 8.0:
				# La flecha toca al indio.
				indio1_direccion *= -1.0
				if indio1_direccion < 0.0:
					indio1.play("indio1_izquierda")
				else:
					indio1.play("indio1_derecha")
				eliminar_flecha()
				return
	# COMPROBAR CANIBAL
	if not indio_wilma_derrotado and indio_wilma != null and is_instance_valid(indio_wilma):
		if indio_wilma.visible and current_room_id == room_ids["wilma"]:
			var distancia = abs(
				flecha.global_position.x -
				indio_wilma.global_position.x
			)
			var distancia_y = abs(
				flecha.global_position.y -
				indio_wilma.global_position.y
			)
			if distancia <= 8.0 and distancia_y <= 8.0:
				# La flecha toca al indio.
				eliminar_flecha()
				resolver_canibal()
				return
	# LÍMITE IZQUIERDO
	if flecha.position.x <= 8.0:
		eliminar_flecha()
		return
	# LÍMITE DERECHO
	if flecha.position.x >= 248.0:
		eliminar_flecha()
		return
# ELIMINAR FLECHA
func eliminar_flecha() -> void:
	if flecha != null and is_instance_valid(flecha):
		flecha.queue_free()
	flecha = null
	flecha_activa = false
	# Esperar 2 segundos antes de permitir
	# otro disparo.
	flecha_cooldown = FLECHA_COOLDOWN
func comprobar_coco() -> void:
	if current_room_id == room_ids["cocodrilo"]:
		if bolsillo_1 == "bolso_wilma" or bolsillo_2 == "bolso_wilma":
			sad.visible = true
			sad.position = Vector2 (104,90)
			sad.play()
		else:
			sad.stop()
			sad.visible = false
func resolver_totem() -> void:
	if indio_totem_derrotado:
		return
	if bolsillo_1 != "cenizas" and bolsillo_2 != "cenizas":
		return
	if bolsillo_1 == "cenizas":
		bolsillo_1 = ""
		update_pocket_display(1,"")
	elif bolsillo_2 == "cenizas":
		bolsillo_2 = ""
		update_pocket_display(2,"")
	objetos["cenizas"]["estado"] = objeto_no_disponible
	objetos["cenizas"]["pantalla"] = current_room_id
	indio_totem_derrotado = true
	indio_totem.play("indio_totem")
	iniciar_rayo_totem()
	indio_totem_area_activa = false
	avanzar_progreso()
func iniciar_muerte_cocodrilo() -> void:
	await player.morir()
	# La muerte de Wally ha terminado.
	# Paramos completamente la animación de la boca.
	bocacocodrilo_muerte_activa = false
	if bocacocodrilo != null and is_instance_valid(bocacocodrilo):
		bocacocodrilo.stop()
		# La rutina normal volverá a decidir el frame.
		actualizar_boca_cocodrilo()
# MOVIMIENTO DEL ÁGUILA
func iniciar_muerte_pavo() -> void:
	await player.morir()
	pavo_muerte_activa = false
	# La muerte de Wally ha terminado.
	# Paramos completamente la animación de la boca.
func mover_aguila(delta: float) -> void:
	if not aguila_activa:
		return
	if aguila == null or not is_instance_valid(aguila):
		return
	if current_room_id != room_ids["aguila"]:
		return
	# El águila se mueve de derecha a izquierda.
	aguila.position.x -= 100.0 * delta
	# La colisión debe acompañar exactamente al águila.
	if aguila_area != null and is_instance_valid(aguila_area):
		aguila_area.position = aguila.position
	# Cuando llega a x=8, desaparece.
	if aguila.position.x <= 8.0:
		aguila.position.x = 8.0
		aguila_activa = false
		aguila.queue_free()
		if aguila_area != null and is_instance_valid(aguila_area):
			aguila_area.queue_free()
		aguila = null
		aguila_area = null
func crear_suelo_playa_siempre()-> void:
	suelo_playa_siempre = StaticBody2D.new()
	suelo_playa_siempre.name = "suelo_playa_siempre"
	suelo_playa_siempre.set_meta("floor", true)
	suelo_playa_siempre.set_meta("platform_width", 80.0)
	suelo_playa_siempre.add_to_group("floors")
	var collision_shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	rectangle.size = Vector2(80, 8)
	collision_shape.shape = rectangle
	collision_shape.one_way_collision = true
	collision_shape.one_way_collision_margin = 1.1
	# De x=0 a x=160
	suelo_playa_siempre.position = Vector2(40,124)
	suelo_playa_siempre.add_child(collision_shape)
	collisions_layer.add_child(suelo_playa_siempre)
# CREAR ÁGUILA
func crear_aguila() -> void:
	if aguila_activa:
		return
	if current_room_id != room_ids["aguila"]:
		return
	aguila_activa = true
	# SPRITE DEL ÁGUILA
	aguila = Sprite2D.new()
	aguila.texture = load("res://assets/aguila.png")
	aguila.position = Vector2(250, 48)
	background_layer.add_child(aguila)
	# ÁREA DE COLISIÓN DEL ÁGUILA
	aguila_area = Area2D.new()
	aguila_area.name = "aguilaArea"
	background_layer.add_child(aguila_area)
	aguila_area.position = aguila.position
	var collision_shape_aguila := CollisionShape2D.new()
	var rectangle_aguila := RectangleShape2D.new()
	rectangle_aguila.size = Vector2(1, 8)
	collision_shape_aguila.shape = rectangle_aguila
	aguila_area.add_child(collision_shape_aguila)
	collision_shape_aguila.position = Vector2 (-8, 0)
	# WALLY TOCA EL ÁGUILA
	aguila_area.body_entered.connect(
		func(body):
			if body != player:
				return
			if not aguila_activa:
				return
			player.position = Vector2(140, 72)
			# Iniciamos la muerte.
			player.morir()
	)
# CREAR ROCA DE LA CUEVA
func crear_roca_cueva(tipo: String) -> void:
	if current_room_id != room_ids["cueva"]:
		return
	if rocas_cueva == null:
		return
	var roca := Area2D.new()
	if tipo == "grande":
		roca.name = "roca_grande"
		roca.set_meta("tipo_roca", "grande")
	else:
		roca.name = "roca_pequena"
		roca.set_meta("tipo_roca", "pequena")
	# POSICIÓN
	var roca_x := randf_range(0.0, 256.0)
	while roca_x >= 98.0 and roca_x <= 144.0:
		roca_x = randf_range(0.0, 256.0)
	roca.position = Vector2(
		roca_x,
		randf_range(0.0, 96.0)
	)
	# VELOCIDAD ALEATORIA
	roca.set_meta(
		"velocidad",
		randf_range(
			ROCA_CUEVA_VELOCIDAD_MIN,
			ROCA_CUEVA_VELOCIDAD_MAX
		)
	)
	# SPRITE
	var sprite := Sprite2D.new()
	if tipo == "grande":
		sprite.texture = load("res://assets/roca_grande.png")
	else:
		sprite.texture = load("res://assets/roca.peque.png")
	roca.add_child(sprite)
	# COLISIÓN
	var collision_shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	if sprite.texture != null:
		rectangle.size = Vector2(4, 4)
	else:
		rectangle.size = Vector2(4, 4)
	collision_shape.shape = rectangle
	roca.add_child(collision_shape)
	collision_shape.position.y = -4
	# WALLY TOCA LA ROCA
	roca.body_entered.connect(
		func(body):
			if body != player:
				return
			if current_room_id != room_ids["cueva"]:
				return
			player.morir()
	)
	rocas_cueva.add_child(roca)
# MOVIMIENTO DE LAS ROCAS DE LA CUEVA
func mover_rocas_cueva(delta: float) -> void:
	if current_room_id != room_ids["cueva"]:
		return
	if rocas_cueva == null:
		return
	for roca in rocas_cueva.get_children():
		if not is_instance_valid(roca):
			continue
		var velocidad: float = roca.get_meta(
			"velocidad",
			ROCA_CUEVA_VELOCIDAD_MIN
		)
		roca.position.y += velocidad * delta
		# LA ROCA HA LLEGADO A Y=120
		if roca.position.y >= ROCA_CUEVA_Y_FINAL:
			var tipo: String = roca.get_meta(
				"tipo_roca",
				"grande"
			)
			# Destruimos la roca anterior.
			roca.queue_free()
			# Creamos otra del MISMO TAMAÑO
			# empezando en Y=8.
			crear_roca_cueva_desde_arriba(tipo)
# CREAR NUEVA ROCA DESDE ARRIBA
func crear_roca_cueva_desde_arriba(tipo: String) -> void:
	if current_room_id != room_ids["cueva"]:
		return
	if rocas_cueva == null:
		return
	var roca := Area2D.new()
	if tipo == "grande":
		roca.name = "roca_grande"
		roca.set_meta("tipo_roca", "grande")
	else:
		roca.name = "roca_pequena"
		roca.set_meta("tipo_roca", "pequena")
	# X aleatoria, Y SIEMPRE 8
	roca.position = Vector2(
		randf_range(0.0, 256.0),
		ROCA_CUEVA_Y_INICIAL
	)
	# Nueva velocidad aleatoria
	roca.set_meta(
		"velocidad",
		randf_range(
			ROCA_CUEVA_VELOCIDAD_MIN,
			ROCA_CUEVA_VELOCIDAD_MAX
		)
	)
	# SPRITE
	var sprite := Sprite2D.new()
	if tipo == "grande":
		sprite.texture = load("res://assets/roca_grande.png")
	else:
		sprite.texture = load("res://assets/roca.peque.png")
	roca.add_child(sprite)
	# COLISIÓN
	var collision_shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	if sprite.texture != null:
		rectangle.size = Vector2(4, 4)
	else:
		rectangle.size = Vector2(4, 4)
	collision_shape.shape = rectangle
	roca.add_child(collision_shape)
	collision_shape.position.y = -4
	# WALLY TOCA LA ROCA
	roca.body_entered.connect(
		func(body):
			if body != player:
				return
			if current_room_id != room_ids["cueva"]:
				return
			player.morir()
	)
	rocas_cueva.add_child(roca)
func poner_juego_transparente(transparente: bool) -> void:
	if transparente:
		background_layer.visible = false
		top_layer.visible = false
		objects_layer.visible = false
		textos_layer.visible = false
	else:
		background_layer.visible = true
		top_layer.visible = true
		objects_layer.visible = true
		textos_layer.visible = true
func iniciar_nueva_partida() -> void:
	menu_activo = false
	pantalla_carga_activa = false
	juego_iniciado = true
	juego_pausado = false
	inicio_inicial = false
	game_over = false
	pantalla_final_activa = false
	# ------------------------------------------
	# MÚSICA
	# ------------------------------------------
	musica_menu.stop()
	musica_juego.stop()
	musica_juego.stream_paused = false
	musica_juego.play()
	musica_juego_iniciada = true
	musica_juego_pausada = false
	efecto_paso_activo = false
	efecto_paso.stop()
	# ------------------------------------------
	# MOSTRAR JUEGO
	# ------------------------------------------
	poner_juego_transparente(false)
	pantalla_carga.visible = false
	menu.visible = false
	menu_layer.visible = false
	bloquear_recogida = true
	bloquear_recogida2 = true
	# ------------------------------------------
	# HABITACIÓN INICIAL
	# ------------------------------------------
	load_room(room_ids["elefante"], "start")
func crear_controles_movil() -> void:
	var canvas := CanvasLayer.new()
	canvas.name = "ControlesMovil"
	canvas.layer = 100
	add_child(canvas)
	var panel_derecho := MOBILE_SCREEN_WIDTH - MOBILE_LEFT_PANEL

	# MÚSICA: esquina superior izquierda
	movil_music_button = crear_boton_movil(canvas,"res://assets/botonmusica.png",
		Rect2(16, 4, 22, 26))
	movil_music_button.button_down.connect(_movil_music_down)
	movil_f10_button = crear_boton_movil(canvas,"res://assets/f10.png",
		Rect2(16, 40, 21, 21))
	movil_f10_button.button_down.connect(_movil_f10_down)
	movil_menu_button = crear_boton_movil(canvas,"res://assets/botonmenu.png",
		Rect2(panel_derecho + 16, 4, 22, 26))
	movil_menu_button.button_down.connect(_movil_menu_down)
	# MOVIMIENTO: parte inferior izquierda
	movil_left_button = crear_boton_movil(canvas,"res://assets/botonL.png",
		Rect2(0, 162, 24, 24))
	movil_right_button = crear_boton_movil(canvas,"res://assets/botonR.png",
		Rect2(30, 162, 24, 24))
	# SALTO: parte inferior derecha
	movil_jump_button = crear_boton_movil(canvas,"res://assets/botonA.png",
		Rect2(panel_derecho + 4, 162, 22, 26))
	movil_jump_button.button_down.connect(_movil_jump_down)
	movil_jump_button.button_up.connect(_movil_jump_up)
	# USAR: esquina inferior derecha
	movil_use_button = crear_boton_movil(canvas,"res://assets/botonB.png",
		Rect2(panel_derecho + 30, 162, 22, 26))
	movil_use_button.button_down.connect(_movil_use_down)
	movil_use_button.button_up.connect(_movil_use_up)
	# TECLA 1: recoger/dejar objeto del bolsillo 1
	movil_1_button = crear_boton_movil(canvas,"res://assets/boton1.png",
		Rect2(panel_derecho + 4, 132, 22, 22))
	movil_1_button.button_down.connect(_movil_1_down)
	movil_1_button.button_up.connect(_movil_1_up)
	# TECLA 2: recoger/dejar objeto del bolsillo 2
	movil_2_button = crear_boton_movil(canvas,"res://assets/boton2.png",
		Rect2(panel_derecho + 30, 132, 22, 22))
	movil_2_button.button_down.connect(_movil_2_down)
	movil_2_button.button_up.connect(_movil_2_up)


	# ZONAS TÁCTILES TRANSPARENTES DEL MENÚ PRINCIPAL
	crear_zonas_menu_movil(canvas)
func crear_boton_movil(canvas: CanvasLayer,ruta: String,rect: Rect2) -> TextureButton:
	var boton := TextureButton.new()
	boton.texture_normal = load(ruta)
	boton.texture_pressed = load(ruta)
	boton.position = rect.position
	boton.size = rect.size
	boton.ignore_texture_size = true
	boton.stretch_mode = TextureButton.STRETCH_SCALE
	boton.z_index = 100
	boton.focus_mode = Control.FOCUS_NONE
	boton.mouse_filter = Control.MOUSE_FILTER_STOP
	canvas.add_child(boton)
	return boton
func crear_zonas_menu_movil(canvas: CanvasLayer) -> void:
	# El menú ocupa el área central de 256 px.
	# Las franjas laterales tienen 43 px cada una.
	var ancho_vista := get_viewport_rect().size.x
	var x_menu := (ancho_vista - SCREEN_WIDTH) / 2.0
	var ancho_menu := float(SCREEN_WIDTH)
	var filas := [
		Rect2(x_menu + 7, 3, ancho_menu - 14, 19),
		Rect2(x_menu + 7, 22, ancho_menu - 14, 19),
		Rect2(x_menu + 7, 41, ancho_menu - 14, 19),
		Rect2(x_menu + 7, 60, ancho_menu - 14, 20)
	]
	var teclas := [KEY_1, KEY_2, KEY_3, KEY_4]

	for i in range(4):
		var zona := Button.new()
		zona.position = filas[i].position
		zona.size = filas[i].size
		zona.text = ""
		zona.flat = true
		zona.modulate.a = 0.0
		zona.focus_mode = Control.FOCUS_NONE
		zona.mouse_filter = Control.MOUSE_FILTER_STOP
		zona.z_index = 110
		canvas.add_child(zona)

		var tecla: Key = teclas[i] as Key
		zona.pressed.connect(
			func():
				if menu_activo and menu.visible:
					simular_tecla_menu(tecla)
		)
func simular_tecla_menu(tecla: Key) -> void:
	var evento := InputEventKey.new()
	evento.keycode = tecla
	evento.pressed = true
	Input.parse_input_event(evento)

	evento = InputEventKey.new()
	evento.keycode = tecla
	evento.pressed = false
	Input.parse_input_event(evento)
func _movil_jump_down() -> void:
	movil_jump_pressed = true
func _movil_jump_up() -> void:
	movil_jump_pressed = false
func _movil_use_down() -> void:
	movil_use_pressed = true
func _movil_use_up() -> void:
	movil_use_pressed = false
func _movil_music_down() -> void:
	if juego_iniciado and not menu_activo and not player.muerte_activa and not muerte_iniciada:
		cambiar_musica_efecto()
func _input(event: InputEvent) -> void:

	# ==========================================
	# TOQUE EN PANTALLAS ESPECIALES
	# ==========================================
	if event is InputEventScreenTouch and event.pressed:

		# PANTALLA FINAL:
		# Solo se puede avanzar cuando ya ha aparecido YOU SOLVED 100%
		if pantalla_final_activa and solved_final != null and solved_final.visible:
			get_tree().reload_current_scene()
			return

		# GAME OVER:
		# Al tocar la pantalla después de perder todas las vidas,
		# volvemos a la pantalla de carga inicial.
		if game_over:
			get_tree().reload_current_scene()
			return

		# PANTALLA DE CARGA INICIAL:
		# Cualquier toque lleva al menú principal.
		if pantalla_carga_activa:
			pantalla_carga_activa = false
			menu_activo = true
			musica_menu.stop()
			pantalla_carga.visible = false
			menu.visible = true
			iniciar_bucle_jungla()
			return

	# ==========================================
	# CONTROL MÓVIL IZQUIERDA / DERECHA
	# ==========================================
	if event is InputEventScreenTouch:

		if event.pressed:
			var pos: Vector2 = event.position

			if movil_left_button != null and movil_left_button.get_global_rect().has_point(pos):
				movil_movimiento_touch_id = event.index
				movil_left_pressed = true
				movil_right_pressed = false

			elif movil_right_button != null and movil_right_button.get_global_rect().has_point(pos):
				movil_movimiento_touch_id = event.index
				movil_left_pressed = false
				movil_right_pressed = true

		elif event.index == movil_movimiento_touch_id:
			movil_movimiento_touch_id = -1
			movil_left_pressed = false
			movil_right_pressed = false

		return

	# ==========================================
	# DESLIZAR EL DEDO ENTRE IZQUIERDA Y DERECHA
	# ==========================================
	if event is InputEventScreenDrag:

		if event.index == movil_movimiento_touch_id:

			var pos: Vector2 = event.position

			if movil_left_button != null and movil_left_button.get_global_rect().has_point(pos):
				movil_left_pressed = true
				movil_right_pressed = false

			elif movil_right_button != null and movil_right_button.get_global_rect().has_point(pos):
				movil_left_pressed = false
				movil_right_pressed = true

		return
func _unhandled_input(event: InputEvent) -> void:
	if not event is InputEventKey:
		return
	if not event.pressed:
		return
	if event.echo:
		return
	reiniciar_inactividad_pies()
	# F11: alternar pantalla completa
	if event.keycode == KEY_F11:
		if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
			get_viewport().set_input_as_handled()
			return

	# F10: activar/desactivar el shader CRT
	if event.keycode == KEY_F10:
		alternar_nivel_crt()
		get_viewport().set_input_as_handled()
		return

	if pantalla_final_activa and solved_final.visible:
		get_tree().reload_current_scene()
		return
	if game_over:
		get_tree().reload_current_scene()
		return
	if pantalla_carga_activa:
		pantalla_carga_activa = false
		menu_activo = true
		musica_menu.stop()
		pantalla_carga.visible = false
		menu.visible = true
		iniciar_bucle_jungla()
		return
	if juego_iniciado and not menu_activo and not player.muerte_activa and not muerte_iniciada:
		if event.keycode == KEY_5:
				cambiar_musica_efecto()
				return
	if menu_activo:
		# ==========================================
		# 1 = NUEVA PARTIDA
		# ==========================================
		if event.keycode == KEY_1:
			# ==========================================
			# NUEVA PARTIDA COMPLETAMENTE DESDE CERO
			# ==========================================
			Engine.set_meta("nueva_partida", true)
			get_tree().reload_current_scene()
			return
		# ==========================================
		# 2 = CARGAR PARTIDA
		# ==========================================
		if event.keycode == KEY_2:
			efecto_menu.stop()
			jungla_reproducciones_restantes = 0
			jungla_pausa_timer = 0.0
			jungla_en_pausa = false
			bloquear_recogida2 = true
			cargar_partida()
			textos_layer.visible = true
			objects_layer.visible = true
			return
		# ==========================================
		# 3 = GUARDAR PARTIDA Y CONTINUAR
		# ==========================================
		if event.keycode == KEY_3:
			## Guardar partida solo funciona si ya estabamos en una partida, inicio_inical = false
			if inicio_inicial:
				return
			guardar_partida()
			menu_activo = false
			juego_iniciado = true
			juego_pausado = false
			efecto_menu.stop()
			jungla_reproducciones_restantes = 0
			jungla_pausa_timer = 0.0
			jungla_en_pausa = false
			# Continuar exactamente como estaba.
			if musica_juego_pausada:
				musica_juego.stream_paused = true
				efecto_paso_activo = true
			else:
				musica_juego.stream_paused = false
				efecto_paso_activo = false
				efecto_paso.stop()
			poner_juego_transparente(false)
			menu_layer.visible = false
			bloquear_recogida = true
			return
		# ==========================================
		# 4 = CONTINUAR PARTIDA
		# ==========================================
		if event.keycode == KEY_4 or event.keycode == KEY_ESCAPE :
			## Continuar partida solo funciona si ya estabamos en una partida, inicio_inical = false
			if inicio_inicial:
				return
			menu_activo = false
			juego_iniciado = true
			juego_pausado = false
			efecto_menu.stop()
			jungla_reproducciones_restantes = 0
			jungla_pausa_timer = 0.0
			jungla_en_pausa = false
			# Continuar exactamente como estaba.
			if musica_juego_pausada:
				musica_juego.stream_paused = true
				efecto_paso_activo = true
			else:
				musica_juego.stream_paused = false
				efecto_paso_activo = false
				efecto_paso.stop()
			poner_juego_transparente(false)
			menu_layer.visible = false
			bloquear_recogida = true
			return
	if event.keycode == KEY_ESCAPE and not player.muerte_activa and not muerte_iniciada and not pantalla_final_activa:
		juego_pausado = true
		efecto_paso.stop()
		menu_activo = true
		musica_menu.stop()
		# Pausar, pero NO cambiar el estado de la música.
		# musica_juego_pausada conserva si estaba ON u OFF.
		musica_juego.stream_paused = true
		# Si la música estaba apagada, los pasos pueden seguir
		# siendo el modo activo al volver.
		if musica_juego_pausada:
			efecto_paso_activo = true
		iniciar_bucle_jungla()
		# El juego queda visible detrás del menú
		poner_juego_transparente(true)
		menu.visible = true
		menu_layer.visible = true
		return
# PERDER UNA VIDA
func perder_vida() -> void:
	vidas -= 1
	print("VIDAS RESTANTES: ", vidas)
	if vidas == 4:
		vida4.visible = false
	elif vidas == 3:
		vida3.visible = false
	elif vidas == 2:
		vida2.visible = false
	elif vidas == 1:
		vida1.visible = false
	elif vidas <= 0:
		mostrar_game_over()
func mostrar_game_over() -> void:
	musica_juego.stop()
	game_over = true
	juego_pausado = true
	ribbit_animando = false
	wilma_animando = false
	entrada_tienda_animando = false
	coche_animando = false
	cocodrilo_animando = false
	herbert_animando = false
	cueva_animando = false
	bosque_frio_animando = false
	pavo_animando = false
	cangrejo_animando = false
	player.visible = false
	player.set_process(false)
	player.set_physics_process(false)
	background_layer.visible = false
	objects_layer.visible = false
	overlay_layer.visible = false
	capa1_layer.visible = false
	capa2_layer.visible = false
	menu_layer.visible = false
	textos_layer.visible = false
	if progreso != null:
		progreso.visible = false
	texto_game_over.text = tr("WALLY_GAME_OVER").replace("\\n", "\n") % porcentaje_progreso
	fondo_game_over.visible = true
	texto_game_over.visible = true
# GUARDAR PARTIDA
func guardar_partida() -> void:
	var partida := {
		"version": SAVE_VERSION,
		# ------------------------------
		# HABITACIÓN
		# ------------------------------
		"current_room_id": current_room_id,
		"last_entrance": last_entrance,
		"musica_juego_activa": not musica_juego_pausada,
		# ------------------------------
		# VIDAS
		# ------------------------------
		"vidas": vidas,
		# ------------------------------
		# WALLY
		# ------------------------------
		"player_position_x": player.position.x,
		"player_position_y": player.position.y,
		"player_facing_direction": player.facing_direction,
		# ------------------------------
		# BOLSILLOS
		# ------------------------------
		"bolsillo_1": bolsillo_1,
		"bolsillo_2": bolsillo_2,
		# ------------------------------
		# TODOS LOS OBJETOS
		# ------------------------------
		"objetos": objetos,
		# ------------------------------
		# PUZZLES / MECANISMOS
		# ------------------------------
		"cubo_activado_por_geiser": cubo_activado_por_geiser,
		"pincho_activado": pincho_activado,
		"cangrejo_derrotado": cangrejo_derrotado,
		"cangrejo_texto_activado": cangrejo_texto_activado,
		"fuego_herbert_derrotado": fuego_herbert_derrotado,
		"fuego_palos_derrotado": fuego_palos_derrotado,
		"fuego_fuelle_derrotado": fuego_fuelle_derrotado,
		"cola_leon_derrotado": cola_leon_derrotado,
		"indio_totem_derrotado": indio_totem_derrotado,
		"indio_wilma_derrotado": indio_wilma_derrotado,
		"concha_llena": concha_llena,
		"menta_resuelta": menta_resuelta,
		"agujero_resuelta": agujero_resuelta,
		"armario_resuelta": armario_resuelta,
		"botella_resuelta": botella_resuelta,
		"hacha_resuelta": hacha_resuelta,
		"wilma_resuelta": wilma_resuelta,
		# ------------------------------
		# OTROS ESTADOS PERSISTENTES
		# ------------------------------
		"progreso_iniciado": progreso_iniciado,
		"progreso_frame": progreso.frame if progreso != null else 0,
		"porcentaje_progreso": porcentaje_progreso,
		"choza_sola_area_activa": choza_sola_area_activa,
		"rayo_totem_room": rayo_totem_room,
		"nube_totem_position_x": nube_totem.position.x,
		"indio1_room": indio1_room,
		"indio1_direccion": indio1_direccion,
		"indio1_golpes": indio1_golpes,
		"wilma2_existe": wilma2 != null,
		"wilma2_visible": wilma2 != null and wilma2.visible,
		"herbert2_existe": herbert2 != null,
		"herbert2_visible": herbert2 != null and herbert2.visible,
		# Posición actual del indio que viaja
		"indio1_position_x": indio1.position.x
	}
	var archivo := FileAccess.open(
		SAVE_FILE,
		FileAccess.WRITE
	)
	if archivo == null:
		print("ERROR: NO SE PUDO CREAR EL ARCHIVO DE GUARDADO")
		return
	archivo.store_string(
		JSON.stringify(partida)
	)
	archivo.close()
	print("PARTIDA GUARDADA")
# CARGAR PARTIDA
func cargar_partida() -> void:
	if not FileAccess.file_exists(SAVE_FILE):
		print("NO EXISTE NINGUNA PARTIDA GUARDADA")
		return
	var archivo := FileAccess.open(SAVE_FILE,FileAccess.READ)
	if archivo == null:
		print("ERROR: NO SE PUDO ABRIR LA PARTIDA")
		return
	var texto := archivo.get_as_text()
	archivo.close()
	var partida = JSON.parse_string(texto)
	if partida == null or not partida is Dictionary:
		print("ERROR: PARTIDA GUARDADA NO VALIDA")
		return
	if not partida.has("version"):
		print("ERROR: PARTIDA SIN VERSION")
		return
	# PAUSAMOS MIENTRAS SE CARGA Y MARCAMOS QUE YA NO ES LA PRIMERA PARTIDA
	loading = true
	juego_pausado = true
	inicio_inicial = false;
	clear_room_visuals()
	# RESTAURAR DATOS
	current_room_id = int(partida["current_room_id"])
	last_entrance = str(partida["last_entrance"])
	vidas = int(partida["vidas"])
	# BOLSILLOS
	bolsillo_1 = str(partida["bolsillo_1"])
	bolsillo_2 = str(partida["bolsillo_2"])
	# OBJETOS
	if partida.has("objetos"):
		objetos = partida["objetos"]
	# PUZZLES / MECANISMOS
	cubo_activado_por_geiser = bool(partida["cubo_activado_por_geiser"])
	pincho_activado = bool(partida["pincho_activado"])
	cangrejo_derrotado = bool(partida["cangrejo_derrotado"])
	cangrejo_texto_activado = bool(partida.get("cangrejo_texto_activado", false))
	fuego_herbert_derrotado = bool(partida["fuego_herbert_derrotado"])
	fuego_palos_derrotado = bool(partida["fuego_palos_derrotado"])
	fuego_fuelle_derrotado = bool(partida["fuego_fuelle_derrotado"])
	cola_leon_derrotado = bool(partida["cola_leon_derrotado"])
	indio_totem_derrotado = bool(partida["indio_totem_derrotado"])
	indio_wilma_derrotado = bool(partida["indio_wilma_derrotado"])
	concha_llena = bool(partida["concha_llena"])
	menta_resuelta = bool(partida["menta_resuelta"])
	bosque_frio_terminado = menta_resuelta
	agujero_resuelta = bool(partida["agujero_resuelta"])
	armario_resuelta = bool(partida["armario_resuelta"])
	botella_resuelta = bool(partida["botella_resuelta"])
	hacha_resuelta = bool(partida["hacha_resuelta"])
	wilma_resuelta = bool(partida["wilma_resuelta"])
	# OTROS ESTADOS
	choza_sola_area_activa = bool(partida["choza_sola_area_activa"])
	rayo_totem_room = int(partida["rayo_totem_room"])
	indio1_room = int(partida["indio1_room"])
	progreso_iniciado = bool(partida.get("progreso_iniciado", false))
	var progreso_frame_guardado := int(partida.get("progreso_frame", 0))
	porcentaje_progreso = int(partida.get("porcentaje_progreso", 0))
	# LIMPIAR LAS ZONAS ACTIVAS DE LA PARTIDA ANTERIOR
	limpiar_zonas_activas_player()
	# CARGAR LA HABITACIÓN
	load_room(current_room_id,"save",Vector2(float(partida["player_position_x"]),float(partida["player_position_y"])))
	# RESTAURAR POSICIÓN DE LA NUBE DEL TOTEM
	if nube_totem != null and partida.has("nube_totem_position_x"):
		nube_totem.position.x = float(partida["nube_totem_position_x"])
	# El rayo siempre acompaña a la nube
	if rayo_totem != null:
		rayo_totem.position.x = nube_totem.position.x
	if progreso != null:
		progreso.frame = progreso_frame_guardado
		progreso.visible = progreso_iniciado
	player.facing_direction = int(partida["player_facing_direction"])
	player.current_direction = 0
	if partida.get("wilma2_existe", false):
		wilma2.visible = partida.get("wilma2_visible", true)
	# RESTAURAR POSICIÓN DEL INDIO
	if indio1 != null:
		indio1.position.x = float(partida["indio1_position_x"])
		if partida.get("indio1_direccion"):
			indio1_direccion = int(partida["indio1_direccion"])
		if partida.get("indio1_golpes"):
			indio1_golpes = int(partida["indio1_golpes"])
	# ACTUALIZAR VIDAS VISUALES
	if vida1 != null:
		vida1.visible = vidas >= 2
	if vida2 != null:
		vida2.visible = vidas >= 3
	if vida3 != null:
		vida3.visible = vidas >= 4
	if vida4 != null:
		vida4.visible = vidas > 4
	if indio1_direccion < 0.0:
		indio1.play("indio1_izquierda")
	else:
		indio1.play("indio1_derecha")
	menu_activo = false
	pantalla_carga_activa = false
	juego_iniciado = true
	juego_pausado = false
	musica_menu.stop()
	player.cancel_jump()
	# ==========================================
	# RESTAURAR ESTADO DE LA MÚSICA
	# ==========================================
	var musica_guardada := bool(partida.get("musica_juego_activa", true))
	# Al cargar partida la música siempre empieza
	# desde el principio si estaba encendida.
	if musica_guardada:
		musica_juego.stream_paused = false
		musica_juego.play()
		musica_juego_iniciada = true
		musica_juego_pausada = false
		efecto_paso_activo = false
		efecto_paso.stop()
	else:
		# La música queda preparada desde el principio,
		# pero permanece apagada.
		musica_juego.play()
		musica_juego.stream_paused = true
		musica_juego_iniciada = true
		musica_juego_pausada = true
		efecto_paso_activo = true
	poner_juego_transparente(false)
	menu_layer.visible = false
	bloquear_recogida = true
	bloquear_recogida2 = true
	print("PARTIDA CARGADA")
	print("MUSICA GUARDADA: ", musica_guardada)
	await get_tree().create_timer(0.1).timeout
	loading = false
func limpiar_zonas_activas_player() -> void:
	# SALIDAS Y PUERTAS
	enter_exit_active = null
	enter_exit_target_room = 0
	enter_exit_entrance = ""
	zona_puerta = false
	# REFERENCIA A LA SALIDA DE LA HABITACIÓN
	enter_key_released = true
	exits_enabled = false
func avanzar_progreso() ->void:
	efecto_completar.play()
	porcentaje_progreso += 6
	print ("PORCENTAJE PROGRESO: ", porcentaje_progreso)
	if progreso_iniciado == false:
		progreso_iniciado = true
		progreso.visible = true
	else:
		progreso.frame = progreso.frame + 1
func mostrar_pantalla_final() -> void:
	efecto_paso.stop()
	musica_juego.stop()
	pantalla_final_activa = true
	juego_pausado = true
	exits_enabled = false
	textos_layer.visible = false
	# No Pongo musica durante la pantalla final, quedaria bien
	# pero el original no la tenia asi que :-)
	#  musica_menu.play()
	player.visible = false
	player.set_process(false)
	player.set_physics_process(false)
	# FONDO NEGRO
	var fondo = ColorRect.new()
	fondo.name = "FondoPantallaFinal"
	fondo.position = Vector2(0, 0)
	fondo.size = Vector2(256, 192)
	fondo.color = Color.BLACK
	fondo.mouse_filter = Control.MOUSE_FILTER_IGNORE
	fondo.z_index = 2000
	top_layer.add_child(fondo)
	# ISLA
	isla_final = Sprite2D.new()
	isla_final.name = "IslaFinal"
	isla_final.texture = load("res://assets/isla.png")
	isla_final.position = Vector2(128, 96)
	isla_final.z_index = 2001
	top_layer.add_child(isla_final)
# CONGRATULATIONS
	congratulations_1 = Label.new()
	congratulations_1.name = "Congratulations1"
	congratulations_1.position = Vector2(0, 0)
	congratulations_1.size = Vector2(102, 24)
	congratulations_1.text = tr("WALLY_CONGRATULATIONS_1")
	congratulations_1.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	congratulations_1.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	congratulations_2 = Label.new()
	congratulations_2.name = "Congratulations2"
	congratulations_2.position = Vector2(101, 0)
	congratulations_2.size = Vector2(102, 24)
	congratulations_2.text = tr("WALLY_CONGRATULATIONS_2")
	congratulations_2.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	congratulations_2.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	congratulations_3 = Label.new()
	congratulations_3.name = "Congratulations3"
	congratulations_3.position = Vector2(164, 0) if TranslationServer.get_locale().begins_with("es") else Vector2(196, 0)
	congratulations_3.size = Vector2(64, 24) if TranslationServer.get_locale().begins_with("es") else Vector2(52, 24)
	congratulations_3.text = tr("WALLY_CONGRATULATIONS_3")
	congratulations_3.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT if TranslationServer.get_locale().begins_with("es") else HORIZONTAL_ALIGNMENT_LEFT
	congratulations_3.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var fuente = load("res://assets/fonts/zx_spectrum-7_bold.ttf")
	for texto in [congratulations_1, congratulations_2, congratulations_3]:
		if fuente != null:
			texto.add_theme_font_override("font", fuente)
		texto.add_theme_font_size_override("font_size", 40)
		texto.add_theme_constant_override("outline_size", 0)
		texto.add_theme_color_override("font_outline_color", Color.TRANSPARENT)
		texto.mouse_filter = Control.MOUSE_FILTER_IGNORE
		texto.z_index = 2002
		top_layer.add_child(texto)
# YOU SOLVED 100%
	# YOU SOLVED
	var solved_1 := Label.new()
	solved_1.name = "Solved1"
	solved_1.position = Vector2(15, 146) if TranslationServer.get_locale().begins_with("es") else Vector2(24, 146)
	solved_1.size = Vector2(136, 24)
	solved_1.text = tr("WALLY_SOLVED_1")
	solved_1.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	solved_1.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	# 100
	var solved_2 := Label.new()
	solved_2.name = "Solved2"
	solved_2.position = Vector2(164, 146) if TranslationServer.get_locale().begins_with("es") else Vector2(160, 146)
	solved_2.size = Vector2(60, 24)
	solved_2.text = "100"
	solved_2.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	solved_2.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	# %
	var solved_3 := Label.new()
	solved_3.name = "Solved3"
	solved_3.position = Vector2(226, 146) if TranslationServer.get_locale().begins_with("es") else Vector2(222, 146)
	solved_3.size = Vector2(60, 24)
	solved_3.text = "%"
	solved_3.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	solved_3.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	for texto in [solved_1, solved_2, solved_3]:
		if fuente != null:
			texto.add_theme_font_override("font", fuente)
		texto.add_theme_font_size_override("font_size", 36)
		texto.add_theme_constant_override("outline_size", 0)
		texto.add_theme_color_override("font_outline_color", Color.TRANSPARENT)
		texto.mouse_filter = Control.MOUSE_FILTER_IGNORE
		texto.z_index = 2002
		texto.visible = false
		top_layer.add_child(texto)
	solved_final = solved_1
	# BARCO
	barco_final = Sprite2D.new()
	barco_final.name = "BarcoFinal"
	barco_final.texture = load("res://assets/barco.png")
	barco_final.position = Vector2(152, 110)
	barco_final.z_index = 2003
	barco_final.visible = false
	top_layer.add_child(barco_final)
		# DURANTE 5 SEGUNDOS: CONGRATULATIONS CAMBIA POR GRUPOS
	var colores_spectrum := [
		Color.WHITE,
		Color.YELLOW,
		Color.MAGENTA,
		Color.CYAN,
		Color.GREEN,
		Color.RED,
		Color.BLUE
	]
	var tiempo := 0.0
	var indice_color := 0
	while tiempo < 24.0 and pantalla_final_activa:
		congratulations_1.add_theme_color_override(
			"font_color",
			colores_spectrum[indice_color]
		)
		congratulations_2.add_theme_color_override(
			"font_color",
			colores_spectrum[(indice_color) % colores_spectrum.size()]
		)
		congratulations_3.add_theme_color_override(
			"font_color",
			colores_spectrum[(indice_color) % colores_spectrum.size()]
		)
		indice_color = (indice_color + 3) % colores_spectrum.size()
		await get_tree().create_timer(0.025).timeout
		tiempo += 0.08
	if not pantalla_final_activa:
		return
	# CONGRATULATIONS SE QUEDA BLANCO
	congratulations_1.add_theme_color_override("font_color", Color.WHITE)
	congratulations_2.add_theme_color_override("font_color", Color.WHITE)
	congratulations_3.add_theme_color_override("font_color", Color.WHITE)
	# APARECE EL BARCO
	barco_final.visible = true
	barco_final.position.x = 152.0
	barco_final.position.y = 110.0
	# MOVIMIENTO DEL BARCO X=200 -> X=256
	var duracion_barco := 3.0
	var tiempo_barco := 0.0
	while tiempo_barco < duracion_barco and pantalla_final_activa:
		var porcentaje := tiempo_barco / duracion_barco
		barco_final.position.x = lerp(152.0, 256.0, porcentaje)
		await get_tree().process_frame
		tiempo_barco += get_process_delta_time()
	if not pantalla_final_activa:
		return
	# DESAPARECE EL BARCO
	barco_final.visible = false
	# APARECE YOU SOLVED 100%
	solved_1.add_theme_color_override("font_color", Color(0, 1, 1))
	solved_2.add_theme_color_override("font_color", Color.WHITE)
	solved_3.add_theme_color_override("font_color", Color(0, 1, 1))
	solved_1.visible = true
	solved_2.visible = true
	solved_3.visible = true
	inicio_inicial = true
func esperar_frame_texto() -> bool:
	var arbol := Engine.get_main_loop()
	if arbol == null:
		return false
	await arbol.process_frame
	# Si la escena que creó este texto ya ha sido destruida,
	# terminamos la función inmediatamente.
	if not is_instance_valid(self):
		return false
	return true
func esperar_juego_activo() -> void:
	while juego_pausado:
		await get_tree().process_frame
func esperar_cartel_anterior() -> void:
	while true:
		var cartel_activo := false
		if ribbit_label != null and is_instance_valid(ribbit_label) and ribbit_animando:
			cartel_activo = true
		if wilma_label != null and is_instance_valid(wilma_label) and wilma_animando:
			cartel_activo = true
		if entrada_tienda_label != null and is_instance_valid(entrada_tienda_label) and entrada_tienda_animando:
			cartel_activo = true
		if coche_label != null and is_instance_valid(coche_label) and coche_animando:
			cartel_activo = true
		if cocodrilo_label != null and is_instance_valid(cocodrilo_label) and cocodrilo_animando:
			cartel_activo = true
		if herbert_label != null and is_instance_valid(herbert_label) and herbert_animando:
			cartel_activo = true
		if cueva_label != null and is_instance_valid(cueva_label) and cueva_animando:
			cartel_activo = true
		if bosque_frio_label != null and is_instance_valid(bosque_frio_label) and bosque_frio_animando:
			cartel_activo = true
		if pavo_label != null and is_instance_valid(pavo_label) and pavo_animando:
			cartel_activo = true
		if cangrejo_label != null and is_instance_valid(cangrejo_label) and cangrejo_animando:
			cartel_activo = true
		if not cartel_activo:
			break
		if not await esperar_frame_texto():
			return

### INICIO TEXTOS / LETREROS INFERIORES ###
func mostrar_texto_choza() -> void:
	# Si ya existe, no crear otro
	if ribbit_label != null and is_instance_valid(ribbit_label):
		return
	await esperar_cartel_anterior()
	ribbit_label = Label.new()
	ribbit_label.name = "Ribbit"
	ribbit_label.position = Vector2(224, 160)
	ribbit_label.size = Vector2(100, 24)
	ribbit_label.text = tr("WALLY_RIBBIT")
	ribbit_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	ribbit_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var fuente_ribbit = load("res://assets/fonts/zx_spectrum-7_bold.ttf")
	if fuente_ribbit != null:
		ribbit_label.add_theme_font_override("font", fuente_ribbit)
	ribbit_label.add_theme_font_size_override("font_size", 40)
	ribbit_label.add_theme_color_override("font_color", Color.GREEN)
	ribbit_label.add_theme_constant_override("outline_size", 0)
	ribbit_label.add_theme_color_override("font_outline_color", Color.TRANSPARENT)
	ribbit_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ribbit_label.z_index = 1
	textos_layer.add_child(ribbit_label)
	ribbit_animando = true
	ribbit_saliendo = false
	while ribbit_animando and is_instance_valid(ribbit_label):
		# POSICIÓN INICIAL DE CADA CICLO
		ribbit_label.position.x = 256.0
		var tiempo := 0.0
		var duracion := 2.7
		# VELOCIDAD CONSTANTE HACIA LA IZQUIERDA
		var velocidad := 160.0
		while tiempo < duracion and ribbit_animando:
			if juego_pausado:
				if not await esperar_frame_texto():
					return
				continue
			var delta := get_process_delta_time()
			# Movimiento continuo hacia la izquierda
			ribbit_label.position.x -= velocidad * delta
			if not await esperar_frame_texto():
				return
			tiempo += delta
		# Si Wally salió de Choza, termina aquí después de los 5 segundos
		if ribbit_saliendo:
			ribbit_animando = false
			ribbit_label.queue_free()
			ribbit_label = null
			break
		# Han pasado 5 segundos:
		# vuelve a X=256 y empieza otro ciclo
		ribbit_label.position.x = 256.0
func mostrar_texto_wilma() -> void:
	# Si ya existe, no crear otro
	if wilma_label != null and is_instance_valid(wilma_label):
		return
		# Esperar a que termine cualquier cartel anterior
	await esperar_cartel_anterior()
	wilma_saliendo = false
	wilma_label = Label.new()
	wilma_label.name = "Wilma"
	wilma_label.position = Vector2(224, 160)
	wilma_label.size = Vector2(100, 24)
	wilma_label.text = tr("WALLY_WILMA")
	wilma_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	wilma_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var fuente_wilma = load("res://assets/fonts/zx_spectrum-7_bold.ttf")
	if fuente_wilma != null:
		wilma_label.add_theme_font_override("font", fuente_wilma)
	wilma_label.add_theme_font_size_override("font_size", 40)
	wilma_label.add_theme_color_override("font_color", Color.GREEN)
	wilma_label.add_theme_constant_override("outline_size", 0)
	wilma_label.add_theme_color_override("font_outline_color", Color.TRANSPARENT)
	wilma_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	wilma_label.z_index = 1
	textos_layer.add_child(wilma_label)
	wilma_animando = true
	while wilma_animando and is_instance_valid(wilma_label):
		# Posición inicial de cada ciclo
		wilma_label.position.x = 256.0
		var tiempo := 0.0
		var duracion := 4.8
		# Velocidad constante hacia la izquierda
		var velocidad := 150.0
		while tiempo < duracion and wilma_animando:
			if juego_pausado:
				if not await esperar_frame_texto():
					return
				continue
			var delta := get_process_delta_time()
			wilma_label.position.x -= velocidad * delta
			if not await esperar_frame_texto():
				return
			tiempo += delta
		if not wilma_animando:
			break
		# Si Wally salió de la habitación WILMA,
		# termina este ciclo antes de eliminar el texto
		if wilma_saliendo:
			wilma_animando = false
			wilma_label.queue_free()
			wilma_label = null
			break
		# Si seguimos en WILMA, empieza otro ciclo
		wilma_label.position.x = 256.0
func mostrar_texto_entrada_tienda() -> void:
	# Si ya existe, no crear otro
	if entrada_tienda_label != null and is_instance_valid(entrada_tienda_label):
		return
	await esperar_cartel_anterior()
	entrada_tienda_saliendo = false
	entrada_tienda_label = Label.new()
	entrada_tienda_label.name = "EntradaTienda"
	entrada_tienda_label.position = Vector2(224, 160)
	entrada_tienda_label.size = Vector2(100, 24)
	entrada_tienda_label.text = tr("WALLY_ENTRADA_TIENDA")
	entrada_tienda_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	entrada_tienda_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var fuente_entrada_tienda = load("res://assets/fonts/zx_spectrum-7_bold.ttf")
	if fuente_entrada_tienda != null:
		entrada_tienda_label.add_theme_font_override("font", fuente_entrada_tienda)
	entrada_tienda_label.add_theme_font_size_override("font_size", 40)
	entrada_tienda_label.add_theme_color_override("font_color", Color.GREEN)
	entrada_tienda_label.add_theme_constant_override("outline_size", 0)
	entrada_tienda_label.add_theme_color_override("font_outline_color", Color.TRANSPARENT)
	entrada_tienda_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	entrada_tienda_label.z_index = 1
	textos_layer.add_child(entrada_tienda_label)
	entrada_tienda_animando = true
	while entrada_tienda_animando and is_instance_valid(entrada_tienda_label):
		# Posición inicial de cada ciclo
		entrada_tienda_label.position.x = 256.0
		var tiempo := 0.0
		var duracion := 6.1 if TranslationServer.get_locale().begins_with("es") else 4.1
		# Velocidad constante hacia la izquierda
		var velocidad := 150.0
		while tiempo < duracion and entrada_tienda_animando:
			if juego_pausado:
				if not await esperar_frame_texto():
					return
				continue
			var delta := get_process_delta_time()
			entrada_tienda_label.position.x -= velocidad * delta
			if not await esperar_frame_texto():
				return
			tiempo += delta
		if not entrada_tienda_animando:
			break
		# Si Wally salió de la habitación,
		# termina este ciclo antes de eliminar el texto
		if entrada_tienda_saliendo:
			entrada_tienda_animando = false
			entrada_tienda_label.queue_free()
			entrada_tienda_label = null
			break
		# Si seguimos en la habitación, empieza otro ciclo
		entrada_tienda_label.position.x = 256.0
func mostrar_texto_coche() -> void:
	# Si ya existe, no crear otro
	if coche_label != null and is_instance_valid(coche_label):
		return
	await esperar_cartel_anterior()
	coche_saliendo = false
	coche_label = Label.new()
	coche_label.name = "Coche"
	coche_label.position = Vector2(224, 160)
	coche_label.size = Vector2(100, 24)
	coche_label.text = tr("WALLY_COCHE")
	coche_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	coche_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var fuente_coche = load("res://assets/fonts/zx_spectrum-7_bold.ttf")
	if fuente_coche != null:
		coche_label.add_theme_font_override("font", fuente_coche)
	coche_label.add_theme_font_size_override("font_size", 40)
	coche_label.add_theme_color_override("font_color", Color.GREEN)
	coche_label.add_theme_constant_override("outline_size", 0)
	coche_label.add_theme_color_override("font_outline_color", Color.TRANSPARENT)
	coche_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	coche_label.z_index = 1
	textos_layer.add_child(coche_label)
	coche_animando = true
	while coche_animando and is_instance_valid(coche_label):
		# Posición inicial de cada ciclo
		coche_label.position.x = 256.0
		var tiempo := 0.0
		var duracion := 8
		# Velocidad constante hacia la izquierda
		var velocidad := 150.0
		while tiempo < duracion and coche_animando:
			if juego_pausado:
				if not await esperar_frame_texto():
					return
				continue
			var delta := get_process_delta_time()
			coche_label.position.x -= velocidad * delta
			if not await esperar_frame_texto():
				return
			tiempo += delta
		if not coche_animando:
			break
		# Si Wally salió de la habitación,
		# termina este ciclo antes de eliminar el texto
		if coche_saliendo:
			coche_animando = false
			coche_label.queue_free()
			coche_label = null
			break
		# Si seguimos en la habitación, empieza otro ciclo
		coche_label.position.x = 256.0
func mostrar_texto_cocodrilo() -> void:
	# Si ya existe, no crear otro
	if cocodrilo_label != null and is_instance_valid(cocodrilo_label):
		return
	await esperar_cartel_anterior()
	cocodrilo_saliendo = false
	cocodrilo_label = Label.new()
	cocodrilo_label.name = "Cocodrilo"
	cocodrilo_label.position = Vector2(224, 160)
	cocodrilo_label.size = Vector2(100, 24)
	cocodrilo_label.text = tr("WALLY_COCODRILO")
	cocodrilo_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	cocodrilo_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var fuente_cocodrilo = load("res://assets/fonts/zx_spectrum-7_bold.ttf")
	if fuente_cocodrilo != null:
		cocodrilo_label.add_theme_font_override("font", fuente_cocodrilo)
	cocodrilo_label.add_theme_font_size_override("font_size", 40)
	cocodrilo_label.add_theme_color_override("font_color", Color.GREEN)
	cocodrilo_label.add_theme_constant_override("outline_size", 0)
	cocodrilo_label.add_theme_color_override("font_outline_color", Color.TRANSPARENT)
	cocodrilo_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cocodrilo_label.z_index = 1
	textos_layer.add_child(cocodrilo_label)
	cocodrilo_animando = true
	while cocodrilo_animando and is_instance_valid(cocodrilo_label):
		# Posición inicial de cada ciclo
		cocodrilo_label.position.x = 256.0
		var tiempo := 0.0
		var duracion := 7.0
		# Velocidad constante hacia la izquierda
		var velocidad := 150.0
		while tiempo < duracion and cocodrilo_animando:
			if juego_pausado:
				if not await esperar_frame_texto():
					return
				continue
			var delta := get_process_delta_time()
			cocodrilo_label.position.x -= velocidad * delta
			if not await esperar_frame_texto():
				return
			tiempo += delta
		if not cocodrilo_animando:
			break
		# Si Wally salió de la habitación,
		# termina este ciclo antes de eliminar el texto
		if cocodrilo_saliendo:
			cocodrilo_animando = false
			cocodrilo_label.queue_free()
			cocodrilo_label = null
			break
		# Si seguimos en la habitación, empieza otro ciclo
		cocodrilo_label.position.x = 256.0
func mostrar_texto_herbert() -> void:
	# Si Herbert ya ha sido derrotado, el texto no vuelve a aparecer
	if fuego_herbert_derrotado:
		return
	# Si ya existe, no crear otro
	if herbert_label != null and is_instance_valid(herbert_label):
		return
	await esperar_cartel_anterior()
	# Volver a comprobarlo después de esperar
	if fuego_herbert_derrotado:
		return
	herbert_saliendo = false
	herbert_label = Label.new()
	herbert_label.name = "Herbert"
	herbert_label.position = Vector2(224, 160)
	herbert_label.size = Vector2(100, 24)
	herbert_label.text = tr("WALLY_HERBERT")
	herbert_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	herbert_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var fuente_herbert = load("res://assets/fonts/zx_spectrum-7_bold.ttf")
	if fuente_herbert != null:
		herbert_label.add_theme_font_override("font", fuente_herbert)
	herbert_label.add_theme_font_size_override("font_size", 40)
	herbert_label.add_theme_color_override("font_color", Color.GREEN)
	herbert_label.add_theme_constant_override("outline_size", 0)
	herbert_label.add_theme_color_override("font_outline_color", Color.TRANSPARENT)
	herbert_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	herbert_label.z_index = 1
	textos_layer.add_child(herbert_label)
	herbert_animando = true
	while herbert_animando and is_instance_valid(herbert_label):
		# Posición inicial de cada ciclo
		herbert_label.position.x = 256.0
		var tiempo := 0.0
		var duracion := 2.5
		# Velocidad constante hacia la izquierda
		var velocidad := 180.0
		while tiempo < duracion and herbert_animando:
			if juego_pausado:
				if not await esperar_frame_texto():
					return
				continue
			var delta := get_process_delta_time()
			herbert_label.position.x -= velocidad * delta
			if not await esperar_frame_texto():
				return
			tiempo += delta
		if not herbert_animando:
			break
		# Si Wally salió de la habitación,
		# termina este ciclo antes de eliminar el texto
		if herbert_saliendo:
			herbert_animando = false
			herbert_label.queue_free()
			herbert_label = null
			break
		# Si seguimos en la habitación, empieza otro ciclo
		herbert_label.position.x = 256.0
func mostrar_texto_cueva() -> void:
	# Si ya existe, no crear otro
	if cueva_label != null and is_instance_valid(cueva_label):
		return
	await esperar_cartel_anterior()
	cueva_saliendo = false
	cueva_label = Label.new()
	cueva_label.name = "Cueva"
	cueva_label.position = Vector2(224, 160)
	cueva_label.size = Vector2(100, 24)
	cueva_label.text = tr("WALLY_CUEVA")
	cueva_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	cueva_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var fuente_cueva = load("res://assets/fonts/zx_spectrum-7_bold.ttf")
	if fuente_cueva != null:
		cueva_label.add_theme_font_override("font", fuente_cueva)
	cueva_label.add_theme_font_size_override("font_size", 40)
	cueva_label.add_theme_color_override("font_color", Color.GREEN)
	cueva_label.add_theme_constant_override("outline_size", 0)
	cueva_label.add_theme_color_override("font_outline_color", Color.TRANSPARENT)
	cueva_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cueva_label.z_index = 1
	textos_layer.add_child(cueva_label)
	cueva_animando = true
	while cueva_animando and is_instance_valid(cueva_label):
		# Posición inicial de cada ciclo
		cueva_label.position.x = 256.0
		var tiempo := 0.0
		var duracion := 3.4
		# Velocidad constante hacia la izquierda
		var velocidad := 150.0
		while tiempo < duracion and cueva_animando:
			if juego_pausado:
				if not await esperar_frame_texto():
					return
				continue
			var delta := get_process_delta_time()
			cueva_label.position.x -= velocidad * delta
			if not await esperar_frame_texto():
				return
			tiempo += delta
		if not cueva_animando:
			break
		# Si Wally salió de la habitación,
		# termina este ciclo antes de eliminar el texto
		if cueva_saliendo:
			cueva_animando = false
			cueva_label.queue_free()
			cueva_label = null
			break
		# Si seguimos en la habitación, empieza otro ciclo
		cueva_label.position.x = 256.0
func mostrar_texto_bosque_frio() -> void:
	# Si ya existe, no crear otro
	if bosque_frio_label != null and is_instance_valid(bosque_frio_label):
		return
	# Si ya se resolvió la menta, no volver a mostrarlo
	if bosque_frio_terminado:
		return
	await esperar_cartel_anterior()
	# Comprobar de nuevo por si se resolvió mientras estábamos esperando
	if bosque_frio_terminado:
		return
	# Si hemos salido del bosque mientras esperábamos,
	# no empezar el texto
	if current_room_id != room_ids["bosque_frio"]:
		return
	bosque_frio_saliendo = false
	bosque_frio_label = Label.new()
	bosque_frio_label.name = "BosqueFrio"
	bosque_frio_label.position = Vector2(224, 160)
	bosque_frio_label.size = Vector2(100, 24)
	bosque_frio_label.text = tr("WALLY_BOSQUE_FRIO")
	bosque_frio_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	bosque_frio_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var fuente_bosque_frio = load("res://assets/fonts/zx_spectrum-7_bold.ttf")
	if fuente_bosque_frio != null:
		bosque_frio_label.add_theme_font_override("font", fuente_bosque_frio)
	bosque_frio_label.add_theme_font_size_override("font_size", 40)
	bosque_frio_label.add_theme_color_override("font_color", Color.GREEN)
	bosque_frio_label.add_theme_constant_override("outline_size", 0)
	bosque_frio_label.add_theme_color_override("font_outline_color", Color.TRANSPARENT)
	bosque_frio_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bosque_frio_label.z_index = 1
	textos_layer.add_child(bosque_frio_label)
	bosque_frio_animando = true
	while bosque_frio_animando and is_instance_valid(bosque_frio_label):
		# Posición inicial de cada ciclo
		bosque_frio_label.position.x = 256.0
		var tiempo := 0.0
		var duracion := 4.3
		# Velocidad constante hacia la izquierda
		var velocidad := 150.0
		while tiempo < duracion and bosque_frio_animando:
			if juego_pausado:
				if not await esperar_frame_texto():
					return
				continue
			var delta := get_process_delta_time()
			bosque_frio_label.position.x -= velocidad * delta
			if not await esperar_frame_texto():
				return
			tiempo += delta
		if not bosque_frio_animando:
			break
		# Si se resolvió la menta o Wally salió de la habitación,
		# termina este ciclo y elimina el texto
		if bosque_frio_saliendo:
			bosque_frio_animando = false
			bosque_frio_label.queue_free()
			bosque_frio_label = null
			break
		# Si seguimos en el bosque, empieza otro ciclo
		bosque_frio_label.position.x = 256.0
func mostrar_texto_pavo() -> void:
	# Si ya existe, no crear otro
	if pavo_label != null and is_instance_valid(pavo_label):
		return
	# Esperar al cartel anterior
	await esperar_cartel_anterior()
	# Comprobar que seguimos en PAVO y seguimos llevando el puding
	if current_room_id != room_ids["pavo"]:
		return
	if bolsillo_1 != "puding" and bolsillo_2 != "puding":
		return
	pavo_saliendo = false
	pavo_label = Label.new()
	pavo_label.name = "Pavo"
	pavo_label.position = Vector2(224, 160)
	pavo_label.size = Vector2(100, 24)
	pavo_label.text = tr("WALLY_PAVO")
	pavo_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	pavo_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var fuente_pavo = load("res://assets/fonts/zx_spectrum-7_bold.ttf")
	if fuente_pavo != null:
		pavo_label.add_theme_font_override("font", fuente_pavo)
	pavo_label.add_theme_font_size_override("font_size", 40)
	pavo_label.add_theme_color_override("font_color", Color.GREEN)
	pavo_label.add_theme_constant_override("outline_size", 0)
	pavo_label.add_theme_color_override("font_outline_color", Color.TRANSPARENT)
	pavo_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pavo_label.z_index = 1
	textos_layer.add_child(pavo_label)
	pavo_animando = true
	while pavo_animando and is_instance_valid(pavo_label):
		# Posición inicial de cada ciclo
		pavo_label.position.x = 256.0
		var tiempo := 0.0
		var duracion := 3.3
		# Velocidad constante hacia la izquierda
		var velocidad := 150.0
		while tiempo < duracion and pavo_animando:
			if juego_pausado:
				if not await esperar_frame_texto():
					return
				continue
			var delta := get_process_delta_time()
			pavo_label.position.x -= velocidad * delta
			if not await esperar_frame_texto():
				return
			tiempo += delta
		if not pavo_animando:
			break
		# Si Wally salió de PAVO,
		# termina este ciclo antes de eliminar el texto
		if pavo_saliendo:
			pavo_animando = false
			pavo_label.queue_free()
			pavo_label = null
			break
		# Si seguimos en PAVO, empieza otro ciclo
		pavo_label.position.x = 256.0
func mostrar_texto_cangrejo() -> void:
	# Si ya existe, no crear otro
	if cangrejo_label != null and is_instance_valid(cangrejo_label):
		return
	# Esperar al cartel anterior
	await esperar_cartel_anterior()
	# Si hemos salido de la habitación mientras esperábamos,
	# no empezar el texto
	if current_room_id != room_ids["playa_cangrejo"]:
		return
	cangrejo_saliendo = false
	cangrejo_label = Label.new()
	cangrejo_label.name = "Cangrejo"
	cangrejo_label.position = Vector2(224, 160)
	cangrejo_label.size = Vector2(100, 24)
	cangrejo_label.text = tr("WALLY_CANGREJO")
	cangrejo_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	cangrejo_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var fuente_cangrejo = load("res://assets/fonts/zx_spectrum-7_bold.ttf")
	if fuente_cangrejo != null:
		cangrejo_label.add_theme_font_override("font", fuente_cangrejo)
	cangrejo_label.add_theme_font_size_override("font_size", 40)
	cangrejo_label.add_theme_color_override("font_color", Color.GREEN)
	cangrejo_label.add_theme_constant_override("outline_size", 0)
	cangrejo_label.add_theme_color_override("font_outline_color", Color.TRANSPARENT)
	cangrejo_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cangrejo_label.z_index = 1
	textos_layer.add_child(cangrejo_label)
	cangrejo_animando = true
	while cangrejo_animando and is_instance_valid(cangrejo_label):
		# Posición inicial de cada ciclo
		cangrejo_label.position.x = 256.0
		var tiempo := 0.0
		var duracion := 3.3
		# Velocidad constante hacia la izquierda
		var velocidad := 150.0
		while tiempo < duracion and cangrejo_animando:
			if juego_pausado:
				if not await esperar_frame_texto():
					return
				continue
			var delta := get_process_delta_time()
			cangrejo_label.position.x -= velocidad * delta
			if not await esperar_frame_texto():
				return
			tiempo += delta
		if not cangrejo_animando:
			break
		# Si Wally salió de la habitación,
		# termina este ciclo antes de eliminar el texto
		if cangrejo_saliendo:
			cangrejo_animando = false
			cangrejo_label.queue_free()
			cangrejo_label = null
			break
		# Si seguimos en PLAYA CANGREJO, empieza otro ciclo
		cangrejo_label.position.x = 256.0
### FIN TEXTOS / LETREROS INFERIORES ###

func mover_burbuja_player(delta: float) -> void:
	if current_room_id != room_ids["peces"] and current_room_id != room_ids["caballitos"]:
		if burbuja_player != null and is_instance_valid(burbuja_player):
			burbuja_player.queue_free()
			burbuja_player = null
		return
	if tapon_resuelto == true:
		return
	if burbuja_player == null or not is_instance_valid(burbuja_player):
		crear_burbuja_player()
		return
	burbuja_player.position.y -= BURBUJA_PLAYER_SPEED * delta
	if burbuja_player.position.y <= 4.0:
		burbuja_player.position = objects_layer.to_local(player.global_position) + Vector2(0, -BURBUJA_PLAYER_OFFSET_Y)
func iniciar_transicion_menta_background() -> void:
	var background_viejo := background_layer.get_child(0) as Sprite2D
	if background_viejo == null:
		return
	var nuevo_background := Sprite2D.new()
	nuevo_background.name = "BackgroundTransicionMenta"
	nuevo_background.texture = load("res://assets/backgrounds/bosque.png")
	# Exactamente la misma posición que el fondo actual.
	nuevo_background.position = background_viejo.position
	# IMPORTANTE:
	# Mismo z_index que el fondo original para que Wally
	# siga estando por encima del background.
	nuevo_background.z_index = background_viejo.z_index
	# Empieza completamente transparente.
	nuevo_background.modulate.a = 0.0
	background_layer.add_child(nuevo_background)
	transicion_menta_background_viejo = background_viejo
	transicion_menta_background = nuevo_background
	transicion_menta_background_timer = 0.0
func actualizar_transicion_menta_background(delta: float) -> void:
	if transicion_menta_background == null:
		return
	if not is_instance_valid(transicion_menta_background):
		transicion_menta_background = null
		transicion_menta_background_viejo = null
		return
	if transicion_menta_background_viejo == null:
		transicion_menta_background = null
		return
	if not is_instance_valid(transicion_menta_background_viejo):
		transicion_menta_background = null
		transicion_menta_background_viejo = null
		return
	transicion_menta_background_timer += delta
	var progresom := (
		transicion_menta_background_timer /
		TRANSICION_MENTA_DURACION
	)
	progresom = clamp(progresom, 0.0, 1.0)
	# FONDO VIEJO: 100% -> 0%
	transicion_menta_background_viejo.modulate.a = 1.0 - progresom
	# FONDO NUEVO: 0% -> 100%
	transicion_menta_background.modulate.a = progresom
	# Terminó la transición.
	if progresom >= 1.0:
		transicion_menta_background_viejo.queue_free()
		transicion_menta_background.modulate.a = 1.0
		transicion_menta_background = null
		transicion_menta_background_viejo = null
func comprobar_tapon_area() -> void:
	if not tapon_area_activa:
		return
	if not player.muerte_activa:
		resolver_tapon()
func iniciar_transicion_agua_background() -> void:
	var background_viejo := background_layer.get_child(0) as Sprite2D
	if background_viejo == null:
		return
	var nuevo_background := Sprite2D.new()
	nuevo_background.name = "BackgroundTransicionagua"
	nuevo_background.texture = load("res://assets/backgrounds/caballitos2.png")
	# Exactamente la misma posición que el fondo actual.
	nuevo_background.position = background_viejo.position
	# IMPORTANTE:
	# Mismo z_index que el fondo original para que Wally
	# siga estando por encima del background.
	nuevo_background.z_index = background_viejo.z_index
	# Empieza completamente transparente.
	nuevo_background.modulate.a = 0.0
	background_layer.add_child(nuevo_background)
	transicion_agua_background_viejo = background_viejo
	transicion_agua_background = nuevo_background
	transicion_agua_background_timer = 0.0
func actualizar_transicion_agua_background(delta: float) -> void:
	if transicion_agua_background == null:
		return
	if not is_instance_valid(transicion_agua_background):
		transicion_agua_background = null
		transicion_agua_background_viejo = null
		return
	if transicion_agua_background_viejo == null:
		transicion_agua_background = null
		return
	if not is_instance_valid(transicion_agua_background_viejo):
		transicion_agua_background = null
		transicion_agua_background_viejo = null
		return
	transicion_agua_background_timer += delta
	var progresom := (
		transicion_agua_background_timer /
		TRANSICION_AGUA_DURACION
	)
	progresom = clamp(progresom, 0.0, 1.0)
	# FONDO VIEJO: 100% -> 0%
	transicion_agua_background_viejo.modulate.a = 1.0 - progresom
	# FONDO NUEVO: 0% -> 100%
	transicion_agua_background.modulate.a = progresom
	# Terminó la transición.
	if progresom >= 1.0:
		transicion_agua_background_viejo.queue_free()
		transicion_agua_background.modulate.a = 1.0
		transicion_agua_background = null
		transicion_agua_background_viejo = null
func resolver_tapon() -> void:
	if tapon_area:
		tapon_area.queue_free()
	tapon_resuelto = true
	player.swimming = false
	objects_layer.remove_child(burbuja_player)
	if burbuja_player:
		burbuja_player.visible = false
		burbuja_player = null
	if player.facing_direction == 1:
		player.animated_sprite.animation = "caminar_derecha"
	else:
		player.animated_sprite.animation = "caminar_izquierda"
	player.animated_sprite.frame = 0
	player.animated_sprite.pause()
	iniciar_transicion_agua_background()
	if cab1:
		cab1.queue_free()
	if cab2:
		cab2.queue_free()
	if cab3:
		cab3.queue_free()
	await get_tree().create_timer(1.0).timeout
	create_exit(Vector2(124, 120),Vector2(1, 1),room_ids["cueva"],"from_caballitos")
func cambiar_musica_efecto() -> void:
	if musica_juego_pausada:
		if not musica_juego_iniciada:
			musica_juego.play()
			musica_juego_iniciada = true
		musica_juego.stream_paused = false
		musica_juego_pausada = false
		efecto_paso_activo = false
		efecto_paso.stop()
	else:
		musica_juego.stream_paused = true
		musica_juego_pausada = true
		efecto_paso_activo = true
func _movil_menu_down() -> void:
	if not player.muerte_activa and not muerte_iniciada and not pantalla_final_activa:
		simular_tecla_menu(KEY_ESCAPE)
func comprobar_rayo_choza() -> void:
	if rayo_totem_room != room_ids["choza"]:
		return
	if not rayo_totem.visible:
		return
	if rayo_totem_area == null:
		return
	if not is_instance_valid(rayo_totem_area):
		return
	if choza_sola_area == null:
		return
	if not is_instance_valid(choza_sola_area):
		return
	var areas := choza_sola_area.get_overlapping_areas()
	if rayo_totem_area in areas:
		resolver_choza()
func aplicar_nivel_crt() -> void:
	if is_instance_valid(crt_rect):
		var crt_shader_mat := crt_rect.material as ShaderMaterial
		if crt_shader_mat:
			crt_shader_mat.set_shader_parameter("effect_strength",crt_levels[crt_level_index])
func crear_texto_crt() -> void:
	crt_level_label = Label.new()
	crt_level_label.name = "CRTLevelLabel"
	var fuente = load("res://assets/fonts/zx_spectrum-7_bold.ttf") as Font
	crt_level_label.add_theme_font_override("font", fuente)
	crt_level_label.position = Vector2(172, -2)
	crt_level_label.add_theme_font_size_override("font_size", 10)
	crt_level_label.add_theme_color_override("font_color",Color(0.2, 1.0, 1.0, 1.0))
	crt_level_label.text = ""
	crt_level_label.modulate.a = 0.0
	crt_level_label.mouse_filter = Control.MOUSE_FILTER_IGNORE

	var canvas := CanvasLayer.new()
	canvas.name = "CRTLevelCanvas"
	canvas.layer = 100
	add_child(canvas)
	canvas.add_child(crt_level_label)
func mostrar_nivel_crt() -> void:
	if not is_instance_valid(crt_level_label):
		return

	crt_level_label.text = "CRT EFFECT: %d%%" % int(crt_levels[crt_level_index] * 100.0)

	crt_level_label.modulate.a = 1.0

	if crt_level_tween and crt_level_tween.is_running():
		crt_level_tween.kill()

	crt_level_tween = create_tween()
	crt_level_tween.tween_interval(2.0)
	crt_level_tween.tween_property(crt_level_label,"modulate:a",0.0,0.8)
func crear_pies_overlay() -> void:
	var pie1_original := capa2_layer.get_node_or_null("pie1") as AnimatedSprite2D
	var pie2_original := capa2_layer.get_node_or_null("pie2") as AnimatedSprite2D

	if pie1_original == null or pie2_original == null:
			return

	pie1_original.visible = false
	pie2_original.visible = false

	pie1_overlay = pie1_original.duplicate() as AnimatedSprite2D
	pie2_overlay = pie2_original.duplicate() as AnimatedSprite2D

	pie1_overlay.position = Vector2(255, 166.5)
	pie2_overlay.position = Vector2(231, 166.5)

	if not fuego_herbert_derrotado:
		pie1_overlay.visible = true
		pie1_overlay.stop()
		pie1_overlay.animation = "default"
		pie1_overlay.frame = 0
		pie1_overlay.sprite_frames.set_animation_loop("default", true)
		overlay_layer.add_child(pie1_overlay)
	if not wilma_resuelta:
		pie2_overlay.visible = true
		pie2_overlay.stop()
		pie2_overlay.animation = "default"
		pie2_overlay.frame = 0
		pie2_overlay.sprite_frames.set_animation_loop("default", true)
		overlay_layer.add_child(pie2_overlay)

	tiempo_inactividad_pies = 0.0
func reiniciar_inactividad_pies() -> void:
	tiempo_inactividad_pies = 0.0

	for pie in [pie1_overlay, pie2_overlay]:
		if is_instance_valid(pie):
			pie.stop()
			pie.frame = 0
			pie.frame_progress = 0.0
func actualizar_inactividad_pies(delta: float) -> void:
	if not juego_iniciado or menu_activo or juego_pausado or game_over or muerte_iniciada:
		return

	if player.muerte_activa:
		return

	tiempo_inactividad_pies += delta

	if tiempo_inactividad_pies >= TIEMPO_INACTIVIDAD_PIES:
		for pie in [pie1_overlay, pie2_overlay]:
			if is_instance_valid(pie) and not pie.is_playing():
				pie.play("default")
func _movil_1_down() -> void:
	movil_tecla_1_pressed = true
func _movil_1_up() -> void:
	movil_tecla_1_pressed = false
func _movil_2_down() -> void:
	movil_tecla_2_pressed = true
func _movil_2_up() -> void:
	movil_tecla_2_pressed = false
func _movil_f10_down() -> void:
	alternar_nivel_crt()
func alternar_nivel_crt() -> void:
	crt_level_index = (crt_level_index + 1) % crt_levels.size()
	CRTConfig.crt_level_index = crt_level_index

	if is_instance_valid(crt_rect):
		var crt_shader_mat := crt_rect.material as ShaderMaterial
		if crt_shader_mat:
			aplicar_nivel_crt()
			mostrar_nivel_crt()

		print("Intensidad CRT: ", int(crt_levels[crt_level_index] * 100), "%")
