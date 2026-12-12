extends Control

var iniciando := false

func _ready() -> void:
	get_window().content_scale_aspect = Window.CONTENT_SCALE_ASPECT_KEEP
	var fondo := ColorRect.new()
	fondo.color = Color.BLACK
	fondo.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(fondo)
	fondo.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var panel := Control.new()
	add_child(panel)
	panel.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	panel.position -= Vector2(128, 96)
	panel.size = Vector2(256, 192)
	var fuente := load("res://assets/fonts/zx_spectrum-7_bold.ttf") as Font
	_etiqueta(panel, fuente, "THREE WEEKS", Rect2(0, 17, 256, 16), 12, Color.YELLOW)
	_etiqueta(panel, fuente, "IN PARADISE", Rect2(0, 33, 256, 16), 12, Color.YELLOW)
	_etiqueta(panel, fuente, "SELECT LANGUAGE", Rect2(0, 61, 256, 16), 9, Color.WHITE)
	_bandera(panel, fuente, "en", "ENGLISH", 34)
	_bandera(panel, fuente, "es", "CASTELLANO", 150)

func _etiqueta(panel: Control, fuente: Font, texto: String, zona: Rect2, tam: int, color: Color) -> void:
	var etiqueta := Label.new()
	etiqueta.text = texto
	etiqueta.auto_translate_mode = Node.AUTO_TRANSLATE_MODE_DISABLED
	etiqueta.add_theme_font_override("font", fuente)
	etiqueta.add_theme_font_size_override("font_size", tam)
	etiqueta.add_theme_color_override("font_color", color)
	etiqueta.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	etiqueta.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	etiqueta.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.add_child(etiqueta)
	etiqueta.position = zona.position
	etiqueta.size = zona.size

func _bandera(panel: Control, fuente: Font, idioma: String, texto: String, x: int) -> void:
	var boton := TextureButton.new()
	boton.texture_normal = _textura_bandera(idioma)
	boton.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	boton.position = Vector2(x, 87)
	boton.focus_mode = Control.FOCUS_NONE
	panel.add_child(boton)
	boton.pressed.connect(_iniciar.bind(idioma))
	_etiqueta(panel, fuente, texto, Rect2(x - 20, 138, 112, 16), 9, Color.WHITE)
	_etiqueta(panel, fuente, "1" if idioma == "en" else "2", Rect2(x, 155, 72, 16), 10, Color.CYAN)

func _textura_bandera(idioma: String) -> ImageTexture:
	var imagen := Image.create_empty(72, 44, false, Image.FORMAT_RGBA8)
	var rojo := Color("d70000")
	if idioma == "es":
		imagen.fill(rojo)
		imagen.fill_rect(Rect2i(0, 11, 72, 22), Color.YELLOW)
	else:
		imagen.fill(Color("0000d7"))
		for y in range(44):
			for x in range(72):
				var d := minf(absf(float(y) - float(x) * 43.0 / 71.0), absf(float(y) - (43.0 - float(x) * 43.0 / 71.0)))
				if d < 4.0:
					imagen.set_pixel(x, y, Color.WHITE)
				if d < 1.5:
					imagen.set_pixel(x, y, rojo)
		imagen.fill_rect(Rect2i(29, 0, 14, 44), Color.WHITE)
		imagen.fill_rect(Rect2i(0, 15, 72, 14), Color.WHITE)
		imagen.fill_rect(Rect2i(32, 0, 8, 44), rojo)
		imagen.fill_rect(Rect2i(0, 18, 72, 8), rojo)
	return ImageTexture.create_from_image(imagen)

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_1 or event.keycode == KEY_KP_1:
			get_viewport().set_input_as_handled()
			_iniciar("en")
		elif event.keycode == KEY_2 or event.keycode == KEY_KP_2:
			get_viewport().set_input_as_handled()
			_iniciar("es")

func _iniciar(idioma: String) -> void:
	if iniciando:
		return
	iniciando = true
	TranslationServer.set_locale(idioma)
	var resultado := get_tree().change_scene_to_file("res://main.tscn")
	if resultado != OK:
		iniciando = false
		push_error("No se pudo cargar main.tscn: " + str(resultado))
