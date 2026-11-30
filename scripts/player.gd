extends CharacterBody2D
# ==========================================
# MOVIMIENTO NORMAL
# ==========================================
const STEP_PIXELS := 2.0
const STEP_INTERVAL := 0.07
# const STEP_INTERVAL := 0.02 # CAMINAR RAPIDO # 0.10 caminar despacio
const SWIM_VERTICAL_SPEED := 2.0
const FEET_OFFSET := 17.0
# ==========================================
# SALTO
# ==========================================
const JUMP_DISTANCE := 24.0
const JUMP_HEIGHT := 24.0
const JUMP_DURATION := 0.56
# const JUMP_DURATION := 0.26 # SALTAR RAPIDO 0.66 # SALTAR NORMAL
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
var step_timer := 0.0
var current_direction := 1
var main = null
# -1 = izquierda
#  1 = derecha
var facing_direction := 1
var swimming := false
# ==========================================
# ESCALERA
# ==========================================
var is_climbing := false
const LADDER_DISTANCE := 2.0
const LADDER_STEP_INTERVAL := 0.04
# ==========================================
# ESTADO DEL SALTO
# ==========================================
var is_jumping := false
var jump_timer := 0.0
var jump_start_position := Vector2.ZERO
var jump_direction := 1
var jump_horizontal_blocked := false
var jump_started_on_ground := false
var ground_y := 104.0
var current_floor: Node2D = null
var standing_on_floor := true
# ==========================================
# WALLY PEGADO AL ASCENSOR
# ==========================================
var pegado_al_ascensor := false
# ==========================================
# CAÍDA
# ==========================================
var is_falling := false
var fall_speed := 0.0
# ==========================================
# MUERTE
# ==========================================
var muerte_activa := false
const GRAVITY := 180.0
const MAX_FALL_SPEED := 60.0
func _ready() -> void:
	main = get_tree().current_scene
	# Control manual de los frames.
	animated_sprite.pause()
	animated_sprite.animation = "caminar_derecha"
	animated_sprite.frame = 0
func _physics_process(delta: float) -> void:
	if main != null and main.juego_pausado:
		return
	# ==========================================
	# MUERTE POR CARACOL
	# ==========================================
	if muerte_activa:
		velocity = Vector2.ZERO
		return
	# ==========================================
	# EL SUELO SOBRE EL QUE ESTABA WALLY
	# HA SIDO ELIMINADO
	# ==========================================
	if standing_on_floor:
		if not is_instance_valid(current_floor):
			start_fall()
			return
	# ==========================================
	# PEGADO AL ASCENSOR
	# ==========================================
	if pegado_al_ascensor:
		# El movimiento del ascensor ya se encarga
		# de mover a Wally.
		# Aquí impedimos que Wally pueda caminar
		# o saltar mientras está subiendo.
		velocity = Vector2.ZERO
		current_direction = 0
		return
	# ==========================================
	# MODO NATACIÓN
	# ==========================================
	if swimming:
		update_swimming(delta)
		return
	# ==========================================
	# MODO ESCALERA
	# ==========================================
	if is_climbing:
		update_climbing(delta)
		return
	# ==========================================
	# SALTO -> COMPROBAR ESCALERA
	if Input.is_key_pressed(KEY_SPACE) or Input.is_key_pressed(KEY_CTRL) or main.movil_jump_pressed:
		if is_near_ladder():
			start_climbing()
			return
	# ==========================================
	# SI ESTÁ SALTANDO
	# ==========================================
	if is_jumping:
		update_jump(delta)
		return
	# ==========================================
	# SI ESTÁ CAYENDO
	# ==========================================
	if is_falling:
		update_fall(delta)
		return
	# ==========================================
	# SI WALLY ESTÁ EN EL AIRE Y NO ESTÁ
	# SALTANDO, DEBE CAER
	# ==========================================
	if not standing_on_floor:
		start_fall()
		return
# ==========================================
# SALTO CON ESPACIO
# ==========================================
	if Input.is_key_pressed(KEY_SPACE) or Input.is_key_pressed(KEY_CTRL) or main.movil_jump_pressed:
		main.efecto_paso.stop()
		start_jump()
		return
	# ==========================================
	# MOVIMIENTO NORMAL
	# Q = IZQUIERDA
	# W = DERECHA
	# ==========================================
	var new_direction := 0
	if Input.is_key_pressed(KEY_Q) or Input.is_key_pressed(KEY_LEFT) or main.movil_left_pressed:
		new_direction = -1
	elif Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_RIGHT) or main.movil_right_pressed:
		new_direction = 1
	# ==========================================
	# NINGUNA TECLA
	# ==========================================
	if new_direction == 0:
		current_direction = 0
		step_timer = 0.0
		main.efecto_paso.stop()
		return
	# ==========================================
	# CAMBIO DE DIRECCIÓN
	# ==========================================
	if new_direction != current_direction:
		current_direction = new_direction
		facing_direction = new_direction
		step_timer = 0.0
		# Sonido de pasos.
		if main.efecto_paso_activo:
			if not main.efecto_paso.playing:
				main.efecto_paso.play()
		# Primer paso inmediatamente.
		do_step(current_direction)
	# ==========================================
	# TECLA MANTENIDA
	# ==========================================
	else:
		if main.efecto_paso_activo:
			if not main.efecto_paso.playing:
				main.efecto_paso.play()
		step_timer += delta
		if step_timer >= STEP_INTERVAL:
			step_timer -= STEP_INTERVAL
			do_step(current_direction)
# ==========================================
# MOVIMIENTO DE NATACIÓN
# Q = IZQUIERDA
# W = DERECHA
# ENTER = SUBIR
# ==========================================
func update_swimming(delta: float) -> void:
	main.efecto_paso.stop()
	var direction := Vector2.ZERO
	var swimming_key_pressed := false
	# ==========================================
	# IZQUIERDA / DERECHA
	# ==========================================
	if Input.is_key_pressed(KEY_Q) or Input.is_key_pressed(KEY_LEFT) or main.movil_left_pressed:
		direction.x = -1
		facing_direction = -1
		swimming_key_pressed = true
	elif Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_RIGHT) or main.movil_right_pressed:
		direction.x = 1
		facing_direction = 1
		swimming_key_pressed = true
	# SUBIR CON EL MISMO CONTROL QUE SALTAR
	if Input.is_key_pressed(KEY_SPACE) or Input.is_key_pressed(KEY_CTRL) or main.movil_jump_pressed:
		direction.y = -1
		# Al subir dejamos de estar apoyados
		# en el suelo.
		standing_on_floor = false
		current_floor = null
		swimming_key_pressed = true
	# ==========================================
	# SI NO PULSA EL CONTROL DE SALTO
	# ==========================================
	else:
		# Si estamos sobre el suelo, no seguimos
		# intentando atravesarlo hacia abajo.
		if standing_on_floor:
			direction.y = 0
		else:
			direction.y = 1
	# ==========================================
	# NINGUNA TECLA HORIZONTAL
	# ==========================================
	if direction.x == 0:
		current_direction = 0
	# ==========================================
	# CAMBIO DE DIRECCIÓN HORIZONTAL
	# ==========================================
	else:
		var new_direction := int(direction.x)
		if new_direction != current_direction:
			current_direction = new_direction
			step_timer = 0.0
			do_swim_step(direction, swimming_key_pressed)
			return
	# ==========================================
	# TECLA MANTENIDA
	# ==========================================
	step_timer += delta
	if step_timer >= STEP_INTERVAL:
		step_timer -= STEP_INTERVAL
		do_swim_step(direction, swimming_key_pressed)
func do_swim_step(
	direction: Vector2,
	animate: bool
) -> void:
	# ==========================================
	# ANIMACIÓN
	# ==========================================
	var animation_name := ""
	if facing_direction == -1:
		animation_name = "nadar_izquierda"
	else:
		animation_name = "nadar_derecha"
	if animated_sprite.animation != animation_name:
		animated_sprite.animation = animation_name
		animated_sprite.frame = 0
	# ==========================================
	# AVANZAR FRAME SOLO SI WALLY SE MUEVE
	# ==========================================
	if animate:
		var total_frames := animated_sprite.sprite_frames.get_frame_count(
			animation_name
		)
		animated_sprite.frame = (
			animated_sprite.frame + 1
		) % total_frames
	# ==========================================
	# MOVER WALLY
	# ==========================================
	var movement := direction * STEP_PIXELS
	var collision := move_and_collide(movement)
	if collision:
		var collider := collision.get_collider()
		# ==========================================
		# HEMOS LLEGADO AL SUELO
		# ==========================================
		if collider is Node2D and collider.has_meta("ground"):
			# Seguimos en modo natación.
			swimming = true
			standing_on_floor = true
			current_floor = collider
			# Seguimos mostrando la animación de nadar.
			if facing_direction == 1:
				animated_sprite.animation = "nadar_derecha"
			else:
				animated_sprite.animation = "nadar_izquierda"
# ==========================================
# COMPROBAR SI WALLY ESTÁ JUNTO A LA ESCALERA
# ==========================================
func is_near_ladder() -> bool:
	var ladder := get_tree().get_first_node_in_group("ladder")
	if ladder == null:
		return false
	# La escalera de pozo5 está a la derecha
	# de Wally.
	var ladder_x: float = ladder.global_position.x
	# La barrera tiene 8 píxeles de ancho,
	# por lo que su borde izquierdo está 4 px
	# a la izquierda de su posición central.
	var ladder_left := ladder_x - 14.0
	# Distancia horizontal desde Wally
	# hasta el borde de la escalera.
	var distance := ladder_left - global_position.x
	# Wally debe estar delante de la escalera,
	# no al otro lado de ella.
	return distance <= LADDER_DISTANCE
# ==========================================
# PASO NORMAL
# ==========================================
func do_step(direction: int) -> void:
	facing_direction = direction
	var animation_name := ""
	if direction == -1:
		animation_name = "caminar_izquierda"
	else:
		animation_name = "caminar_derecha"
	# ==========================================
	# CAMBIAR ANIMACIÓN
	# ==========================================
	if animated_sprite.animation != animation_name:
		animated_sprite.animation = animation_name
		animated_sprite.frame = 0
	# ==========================================
	# AVANZAR UN FRAME
	# ==========================================
	var total_frames := animated_sprite.sprite_frames.get_frame_count(
		animation_name
	)
	animated_sprite.frame = (
		animated_sprite.frame + 1
	) % total_frames
	# ==========================================
	# MOVER 2 PÍXELES
	var movement := Vector2(
		direction * STEP_PIXELS,
		0
	)
	move_and_collide(movement)
	# Si estaba encima de una plataforma,
	# comprobamos si después de caminar sigue
	# teniendo suelo debajo.
	if current_floor != null:
		check_if_should_fall()

# ==========================================
# COMPROBAR SI WALLY HA SALIDO DE UNA PLATAFORMA
# ==========================================
func check_if_should_fall() -> void:
	if current_floor == null:
		return

	# El suelo normal no tiene límites de plataforma.
	if current_floor.has_meta("ground"):
		return

	# Mitad del ancho de la plataforma + margen de seguridad.
	var half_width: float = current_floor.get_meta("platform_width") / 2.0 + 8.0

	# Iniciar caída cuando Wally supera el límite.
	if abs(global_position.x - current_floor.global_position.x) > half_width:
		start_fall()

# ==========================================
# INICIAR CAÍDA
# ==========================================
func start_fall() -> void:
	main.efecto_paso.stop()
	if main.efecto_escalar.playing:
		main.efecto_escalar.stop()
	is_falling = true
	is_jumping = false
	fall_speed = 0.0
	current_floor = null
	standing_on_floor = false
# ==========================================
# ACTUALIZAR CAÍDA
# ==========================================
func update_fall(delta: float) -> void:
	# Aceleración progresiva hacia abajo.
	fall_speed += GRAVITY * delta
	if fall_speed > MAX_FALL_SPEED:
		fall_speed = MAX_FALL_SPEED
	# Movimiento vertical de este frame.
	var fall_movement := Vector2(
		0,
		fall_speed * delta
	)
	# Movemos a Wally hacia abajo.
	var collision := move_and_collide(
		fall_movement
	)
	# ==========================================
	# COMPROBAR SI HA ATERRIZADO
	# ==========================================
	if collision == null:
		return

	var collider = collision.get_collider()
	var normal = collision.get_normal()

	# Solo aceptamos colisiones desde arriba.
	if normal.y >= -0.5:
		return

	# Aceptamos tanto plataformas como suelo normal.
	if collider is Node2D:
		if collider.has_meta("floor") or collider.has_meta("ground"):
			land_after_fall(collider)
# ==========================================
# ATERRIZAR DESPUÉS DE UNA CAÍDA
# ==========================================

# ==========================================
# ATERRIZAR DESPUÉS DE UNA CAÍDA
# ==========================================
func land_after_fall(floor_body: Node2D) -> void:
	finish_landing(floor_body, false)

# ==========================================
# ESTADO COMÚN DE ATERRIZAJE
# ==========================================
func finish_landing(floor_body: Node2D, snap_to_floor: bool) -> void:
	# Estado del personaje.
	is_jumping = false
	is_falling = false
	fall_speed = 0.0
	jump_timer = 0.0
	current_floor = floor_body
	standing_on_floor = true

	# Ajustar la posición solo cuando sea necesario.
	if snap_to_floor:
		var floor_y: float = floor_body.global_position.y
		ground_y = floor_y - FEET_OFFSET
		position.y = ground_y

	# Sonido de los pasos si hay movimiento.
	if main.efecto_paso_activo:
		if Input.is_key_pressed(KEY_Q) \
		or Input.is_key_pressed(KEY_LEFT) \
		or Input.is_key_pressed(KEY_W) \
		or Input.is_key_pressed(KEY_RIGHT) \
		or main.movil_left_pressed \
		or main.movil_right_pressed:
			if not main.efecto_paso.playing:
				main.efecto_paso.play()

	# Restaurar la animación de caminar.
	if facing_direction == 1:
		animated_sprite.animation = "caminar_derecha"
	else:
		animated_sprite.animation = "caminar_izquierda"

# ==========================================
# INICIAR SALTO
# ==========================================
func start_jump() -> void:
	is_jumping = true
	standing_on_floor = false
	current_floor = null
	jump_timer = 0.0
	jump_horizontal_blocked = false
	# Guardamos la posición exacta desde la que salta.
	jump_start_position = position
	# Guardamos el suelo actual.
	ground_y = position.y
	jump_direction = facing_direction
	if jump_direction == 1:
		animated_sprite.animation = "saltar_derecha"
	else:
		animated_sprite.animation = "saltar_izquierda"
	

# ==========================================
# ACTUALIZAR SALTO
# ==========================================
func update_jump(delta: float) -> void:
	jump_timer += delta
	var progress := jump_timer / JUMP_DURATION
	progress = min(progress, 1.0)
	var horizontal_offset := (
		JUMP_DISTANCE
		* jump_direction
		* progress
	)
	var parabola := 4.0 * progress * (1.0 - progress)
	var vertical_offset := -JUMP_HEIGHT * parabola
	var target_position := jump_start_position + Vector2(
		horizontal_offset,
		vertical_offset
	)
	# Si Wally ha chocado lateralmente durante
	# este salto, ya no puede seguir avanzando
	# horizontalmente.
	if jump_horizontal_blocked:
		target_position.x = position.x
	# ==========================================
	# MOVIMIENTO REAL
	# Usamos el desplazamiento desde la posición
	# actual para que pueda chocar con barreras.
	# ==========================================
	var jump_movement := target_position - position
# ==========================================
# ATERRIZAJE SOBRE PLATAFORMAS
# ==========================================
	var collision := move_and_collide(jump_movement)
# ==========================================
# SI CHOCA DURANTE EL SALTO
# ==========================================
	if collision:
		var normal := collision.get_normal()
		var collider := collision.get_collider()
		# ==========================================
		# ATERRIZA SOBRE UNA PLATAFORMA
		# ==========================================
		if collider is Node2D:
			if collider.has_meta("floor"):
				# Solo aterrizamos mientras Wally
				# está bajando.
				if progress >= 0.5:
					land_on_floor(collider)
					return
		# ==========================================
		# CHOQUE LATERAL
		# ==========================================
		if abs(normal.x) > 0.5:
	# Seguimos saltando, pero ya no avanzamos
	# horizontalmente durante este salto.
			jump_horizontal_blocked = true
			# No cancelamos el salto.
			#
			# Wally sigue haciendo toda la parábola
			# y toda la animación, pero la barrera
			# impide el avance horizontal.
			pass
	# ==========================================
	# FRAMES DEL SALTO
	# ==========================================
	var total_frames := animated_sprite.sprite_frames.get_frame_count(
		animated_sprite.animation
	)
	var new_frame := int(progress * total_frames)
	new_frame = min(
		new_frame,
		total_frames - 1
	)
	animated_sprite.frame = new_frame
# ==========================================
# TERMINAR SALTO
# ==========================================
	if progress >= 1.0:
		is_jumping = false
		# ==========================================
		# EL SALTO EMPEZÓ EN EL SUELO NORMAL
		#
		# Volvemos exactamente a la Y desde la que
		# comenzó, sin dejar que el último frame
		# baje un píxel por debajo del suelo.
		# ==========================================
		if jump_started_on_ground:
			position.y = jump_start_position.y
			ground_y = jump_start_position.y
			is_falling = false
			fall_speed = 0.0
			standing_on_floor = true
		if main.efecto_paso_activo:
			if Input.is_key_pressed(KEY_Q) or Input.is_key_pressed(KEY_LEFT) or Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_RIGHT) or main.movil_left_pressed or main.movil_right_pressed:
				if not main.efecto_paso.playing:
					main.efecto_paso.play()
			if jump_direction == 1:
				animated_sprite.animation = "caminar_derecha"
			else:
				animated_sprite.animation = "caminar_izquierda"
			animated_sprite.frame = 0
			return
		# ==========================================
		# SI EL SALTO TERMINA EN EL SUELO NORMAL
		# ==========================================
		if current_floor != null:
			if current_floor.name == "Ground":
				position.y = ground_y
				standing_on_floor = true
				if jump_direction == 1:
					animated_sprite.animation = "caminar_derecha"
				else:
					animated_sprite.animation = "caminar_izquierda"
				animated_sprite.frame = 0
				return
		# ==========================================
		# NO HAY PLATAFORMA
		# Debe empezar a caer.
		# ==========================================
		start_fall()
# ==========================================
# BUSCAR PLATAFORMA JUSTO DEBAJO DE WALLY
# ==========================================
# ==========================================
# ATERRIZAR SOBRE UNA PLATAFORMA
# ==========================================
func land_on_floor(floor_body: Node2D) -> void:
	finish_landing(floor_body, true)
# ==========================================
# CANCELAR SALTO
#
# Main puede llamarlo al cambiar de habitación.
# ==========================================
func cancel_jump() -> void:
	is_climbing = false
	is_jumping = false
	jump_timer = 0.0
	jump_horizontal_blocked = false
	# Si venía de un salto, volvemos
	# inmediatamente a la animación normal.
	if facing_direction == 1:
		animated_sprite.animation = "caminar_derecha"
	else:
		animated_sprite.animation = "caminar_izquierda"
	# Siempre empezamos en el frame 0
	# después de cancelar un salto.
	animated_sprite.frame = 0
# ==========================================
# REINICIAR ESTADO AL CAMBIAR DE HABITACIÓN
# ==========================================
func reset_floor_state() -> void:
	if main.efecto_paso.playing:
		main.efecto_paso.stop()
	is_climbing = false
	is_jumping = false
	is_falling = false
	jump_timer = 0.0
	fall_speed = 0.0
	jump_horizontal_blocked = false
	current_floor = null
	standing_on_floor = false
	ground_y = position.y
func start_swimming() -> void:
	main.efecto_paso.stop()
	swimming = true
	is_jumping = false
	is_falling = false
	jump_timer = 0.0
	fall_speed = 0.0
	current_floor = null
	standing_on_floor = false
	if facing_direction == 1:
		animated_sprite.animation = "nadar_derecha"
	else:
		animated_sprite.animation = "nadar_izquierda"
	animated_sprite.frame = 0
# ==========================================
# INICIAR ESCALADA
# ==========================================
func start_climbing() -> void:
	main.efecto_paso.stop()
	is_climbing = true
	is_jumping = false
	is_falling = false
	jump_timer = 0.0
	fall_speed = 0.0
	current_floor = null
	standing_on_floor = false
	step_timer = 0.0
	# La animación de escalada empieza
	# desde el primer frame.
	if animated_sprite.animation != "escalar":
		animated_sprite.animation = "escalar"
		animated_sprite.frame = 0
# ==========================================
# ACTUALIZAR ESCALADA
# ==========================================
func update_climbing(delta: float) -> void:
	main.efecto_paso.stop()
	# ==========================================
	# SALTO/ESCALAR SIGUE PULSADO
	# ==========================================
	if Input.is_key_pressed(KEY_SPACE) or Input.is_key_pressed(KEY_CTRL) or main.movil_jump_pressed:
		if not main.efecto_escalar.playing:
			main.efecto_escalar.play()
		# Aseguramos la animación.
		if animated_sprite.animation != "escalar":
			animated_sprite.animation = "escalar"
			animated_sprite.frame = 0
		# ======================================
		# VELOCIDAD DE ESCALADA
		# ======================================
		step_timer += delta
		if step_timer >= LADDER_STEP_INTERVAL:
			step_timer -= LADDER_STEP_INTERVAL
			# Subimos exactamente 2 píxeles.
			var movement := Vector2(
				0,
				-STEP_PIXELS
			)
			move_and_collide(movement)
			# ==================================
			# AVANZAR ANIMACIÓN
			# ==================================
			var total_frames := animated_sprite.sprite_frames.get_frame_count(
				"escalar"
			)
			if total_frames > 0:
				animated_sprite.frame = (
					animated_sprite.frame + 1
				) % total_frames
		return
	# ==========================================
	# ENTER SE HA SOLTADO
	# ==========================================
	main.efecto_escalar.stop()
	stop_climbing()
# ==========================================
# TERMINAR ESCALADA
# ==========================================
func stop_climbing() -> void:
	main.efecto_escalar.stop()
	is_climbing = false
	step_timer = 0.0
	# ==========================================
	# IMAGEN DE WALLY CAYENDO
	# ==========================================
	set_falling_sprite()
	# ==========================================
	# COMIENZA LA CAÍDA NORMAL
	# ==========================================
	start_fall()
# ==========================================
# IMAGEN DE WALLY CAYENDO
# ==========================================
func set_falling_sprite() -> void:
	var animation_name := "cayendo"
	# Si todavía no existe la animación,
	# la creamos automáticamente.
	if not animated_sprite.sprite_frames.has_animation(
		animation_name
	):
		animated_sprite.sprite_frames.add_animation(
			animation_name
	)
		var texture := load(
			"res://assets/cayendo.png"
		)
		if texture != null:
			animated_sprite.sprite_frames.add_frame(
				animation_name,
				texture
			)
	# Usamos la imagen fija.
	animated_sprite.animation = animation_name
	animated_sprite.frame = 0
	animated_sprite.pause()
# ==========================================
# BAJAR AL SUELO ANTES DE MORIR
# ==========================================
func bajar_al_suelo_antes_de_morir() -> void:
	main.efecto_paso.stop()
	if main.efecto_escalar.playing:
		main.efecto_escalar.stop()
	# Guardamos exactamente la animación y el frame
	# que Wally tenía al iniciar la muerte.
	var animacion_original := animated_sprite.animation
	var frame_original := animated_sprite.frame
	# Congelamos completamente la imagen.
	animated_sprite.pause()
	velocity = Vector2.ZERO
	# Dejamos de considerar que está saltando.
	is_jumping = false
	is_falling = false
	current_floor = null
	standing_on_floor = false
	fall_speed = 0.0
	# ==========================================
	# SI YA ESTÁ EN EL SUELO
	# ==========================================
	if position.y >= ground_y:
		position.y = ground_y
		animated_sprite.animation = animacion_original
		animated_sprite.frame = frame_original
		animated_sprite.pause()
		return
	# ==========================================
	# CAER MANTENIENDO EL MISMO FRAME
	# ==========================================
	while true:
		var delta := get_process_delta_time()
		fall_speed += GRAVITY * delta
		if fall_speed > MAX_FALL_SPEED:
			fall_speed = MAX_FALL_SPEED
		var movimiento := Vector2(
			0,
			fall_speed * delta
		)
		var collision := move_and_collide(movimiento)
		# ==========================================
		# HA LLEGADO AL SUELO
		# ==========================================
		if collision:
			var collider := collision.get_collider()
			var normal := collision.get_normal()
			if normal.y < -0.5:
				if collider is Node2D:
					if collider.has_meta("floor") \
					or collider.has_meta("ground"):
						# Colocamos a Wally exactamente
						# sobre la superficie.
						position.y = collider.global_position.y - FEET_OFFSET
						current_floor = collider
						standing_on_floor = true
						is_falling = false
						fall_speed = 0.0
						# Recuperamos EXACTAMENTE
						# la imagen que tenía al morir.
						animated_sprite.animation = animacion_original
						animated_sprite.frame = frame_original
						animated_sprite.pause()
						return
		# Dejamos pasar un frame de física
		# antes de continuar bajando.
		await get_tree().process_frame
# ==========================================
# MUERTE DE WALLY
# ==========================================
func morir() -> void:
	if muerte_activa or main.loading:
		return
	main.efecto_paso.stop()
	if main.efecto_escalar.playing:
		main.efecto_escalar.stop()
	muerte_activa = true
	velocity = Vector2.ZERO
	# ==========================================
	# GUARDAR ANIMACIÓN Y FRAME ACTUALES
	# ==========================================
	var animacion_actual := animated_sprite.animation
	var frame_actual := animated_sprite.frame
	var direccion_muerte := facing_direction
	# ==========================================
	# WALLY QUEDA CONGELADO EXACTAMENTE
	# EN EL FRAME EN EL QUE ESTABA
	# ==========================================
	animated_sprite.pause()
	animated_sprite.animation = animacion_actual
	animated_sprite.frame = frame_actual
	# ==========================================
	# CANCELAR SALTO / ESCALADA / CAÍDA
	# ==========================================
	is_jumping = false
	is_falling = false
	is_climbing = false
	jump_timer = 0.0
	fall_speed = 0.0
	current_floor = null
	standing_on_floor = false
	# ==========================================
	# BAJAR AL SUELO CONSERVANDO EL FRAME
	# ==========================================
	var velocidad_caida := 0.0
	while true:
		await get_tree().physics_frame
		velocidad_caida += GRAVITY * get_physics_process_delta_time()
		if velocidad_caida > MAX_FALL_SPEED:
			velocidad_caida = MAX_FALL_SPEED
		var movimiento := Vector2(
			0,
			velocidad_caida *
			get_physics_process_delta_time()
		)
		var collision := move_and_collide(movimiento)
		if collision:
			var collider := collision.get_collider()
			var normal := collision.get_normal()
			# ======================================
			# HEMOS LLEGADO AL SUELO
			# ======================================
			if normal.y < -0.5:
				if collider is Node2D:
					if collider.has_meta("floor") or collider.has_meta("ground"):
						# Dejamos a Wally exactamente
						# donde lo ha colocado la colisión.
						velocity = Vector2.ZERO
						standing_on_floor = true
						current_floor = collider
						break
	# ==========================================
	# YA ESTÁ EN EL SUELO
	#
	# A PARTIR DE AQUÍ COMIENZA LA MUERTE
	# ==========================================
	# ==========================================
	# PRIMERA ANIMACIÓN
	# ==========================================
	main.estrellas.sprite_frames.set_animation_loop("estrellas",true)
	main.ouch.sprite_frames.set_animation_loop("ouch",true)
	if direccion_muerte == -1:
		animated_sprite.animation = "muerte_izquierda1"
		main.estrellas.visible = true
		main.estrellas.position = position + Vector2(0, -20)
		main.estrellas.play("estrellas")
		main.efecto_morir.play()
	else:
		animated_sprite.animation = "muerte_derecha1"
		main.estrellas.visible = true
		main.estrellas.position = position + Vector2(0, -20)
		main.estrellas.play("estrellas")
		main.efecto_morir.play()
	animated_sprite.sprite_frames.set_animation_loop(
		animated_sprite.animation,
		false
	)
	animated_sprite.frame = 0
	animated_sprite.play()
	await animated_sprite.animation_finished
	# ==========================================
	# MUERTE 1 - FRAMES 1, 2 Y 3
	# DURANTE 3 SEGUNDOS
	# ==========================================
	animated_sprite.pause()
	var fps := animated_sprite.sprite_frames.get_animation_speed(
		animated_sprite.animation
	)
	var tiempo := 0.0
	while tiempo < 3.5:
		var frame := 1 + int(tiempo * fps) % 3
		animated_sprite.frame = frame
		await get_tree().process_frame
		tiempo += get_process_delta_time()
	# ==========================================
	# MUERTE 2 - ANIMACIÓN COMPLETA
	# DURANTE 5 SEGUNDOS
	# ==========================================
	main.estrellas.visible = false
	main.estrellas.stop()
	main.estrellas.frame = 0
	if direccion_muerte == -1:
		animated_sprite.animation = "muerte_izquierda2"
	else:
		animated_sprite.animation = "muerte_derecha2"
	animated_sprite.sprite_frames.set_animation_loop(
		animated_sprite.animation,
		true
	)
	animated_sprite.play()
	main.ouch.visible = true
	main.ouch.position = position + Vector2(0, -32)
	main.ouch.play("ouch")
	await get_tree().create_timer(3.0).timeout
	animated_sprite.frame = 0
	main.ouch.visible = false
	main.ouch.stop()
	main.ouch.frame = 0
	if main != null:
		main.perder_vida()
	# ==========================================
	# VOLVER A CAMINAR
	# ==========================================
	muerte_activa = false
	if direccion_muerte == -1:
		animated_sprite.animation = "caminar_izquierda"
	else:
		animated_sprite.animation = "caminar_derecha"
	animated_sprite.frame = 0
	animated_sprite.pause()
