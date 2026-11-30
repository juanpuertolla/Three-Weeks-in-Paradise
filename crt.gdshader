shader_type canvas_item;
// Ruido de televisión
uniform float noise_strength : hint_range(0.0, 0.2) = 0.025;
uniform float noise_speed : hint_range(0.0, 30.0) = 12.0;
uniform float effect_strength : hint_range(0.0, 1.0) = 1.0;
uniform sampler2D screen_texture : hint_screen_texture, filter_linear;
uniform float pixel_blend : hint_range(0.0, 1.0) = 0.25;

// Efectos CRT que ya tenías
uniform float scanline_strength : hint_range(0.0, 1.0) = 0.22;
uniform float vignette_strength : hint_range(0.0, 1.0) = 0.25;
uniform float curvature : hint_range(0.0, 0.1) = 0.025;
uniform float brightness : hint_range(0.5, 1.5) = 1.0;

// Bloom
uniform float bloom_strength : hint_range(0.0, 2.0) = 0.65;
uniform float bloom_threshold : hint_range(0.0, 1.0) = 0.65;
uniform float bloom_radius : hint_range(1.0, 8.0) = 3.0;

// Distorsión de señal UHF
uniform float uhf_strength : hint_range(0.0, 4.0) = 0.7;
uniform float uhf_speed : hint_range(0.0, 10.0) = 2.0;
uniform float uhf_frequency : hint_range(0.0, 100.0) = 35.0;

float luminance(vec3 color) {
    return dot(color, vec3(0.299, 0.587, 0.114));
}

vec3 bright_part(vec2 uv) {
    vec3 color = texture(screen_texture, uv).rgb;
    float lum = luminance(color);
    return color * smoothstep(bloom_threshold, bloom_threshold + 0.2, lum);
}
float random_noise(vec2 p, float frame) {
    return fract(sin(dot(p, vec2(12.9898, 78.233)) + frame * 37.719)
                 * 43758.5453);
}

void fragment() {
    vec2 uv = SCREEN_UV;

    // Pequeño desplazamiento horizontal variable por línea
float uhf = sin(uv.y * uhf_frequency + TIME * uhf_speed)
          * SCREEN_PIXEL_SIZE.x * uhf_strength * effect_strength;
    uv.x += uhf;

    // Curvatura de la pantalla
    vec2 centered = uv * 2.0 - 1.0;
    uv += centered * dot(centered, centered) * curvature * effect_strength;

vec4 base_sharp = texture(screen_texture, uv);

// Tamaño aproximado de un píxel del juego
vec2 offset = vec2(1.0 / 256.0, 1.0 / 192.0);

vec4 base_soft = (
    texture(screen_texture, uv + vec2(offset.x, 0.0)) +
    texture(screen_texture, uv - vec2(offset.x, 0.0)) +
    texture(screen_texture, uv + vec2(0.0, offset.y)) +
    texture(screen_texture, uv - vec2(0.0, offset.y))
) * 0.25;

vec4 base = mix(base_sharp, base_soft, pixel_blend * effect_strength);

    // Bloom: suma luz de los píxeles brillantes cercanos
    vec2 r = SCREEN_PIXEL_SIZE * bloom_radius;
    vec3 glow = vec3(0.0);
    glow += bright_part(uv + vec2( r.x, 0.0));
    glow += bright_part(uv + vec2(-r.x, 0.0));
    glow += bright_part(uv + vec2(0.0,  r.y));
    glow += bright_part(uv + vec2(0.0, -r.y));
    glow += bright_part(uv + vec2( r.x,  r.y));
    glow += bright_part(uv + vec2(-r.x,  r.y));
    glow += bright_part(uv + vec2( r.x, -r.y));
    glow += bright_part(uv + vec2(-r.x, -r.y));
    glow /= 8.0;

    vec3 color = base.rgb + glow * bloom_strength * effect_strength;

// Ruido animado que cambia en el sitio
vec2 noise_pos = floor(SCREEN_UV * vec2(256.0, 192.0));
float frame = floor(TIME * noise_speed);
float noise = random_noise(noise_pos, frame);

color += (noise - 0.5) * noise_strength * effect_strength;

    // Scanlines
    float scanline = sin(SCREEN_UV.y * 192.0 * 3.14159);
    color *= 1.0 - scanline_strength * effect_strength * (0.5 + 0.5 * scanline);

    // Viñeteado
    vec2 vignette_uv = SCREEN_UV * (1.0 - SCREEN_UV.yx);
    float vignette = pow(vignette_uv.x * vignette_uv.y * 16.0, 0.25);
    color *= mix(1.0, vignette, vignette_strength * effect_strength);

    color *= mix(1.0, brightness, effect_strength);

    // Fuera de la pantalla curva: negro
    if (uv.x < 0.0 || uv.x > 1.0 || uv.y < 0.0 || uv.y > 1.0) {
        color = vec3(0.0);
    }

COLOR = vec4(color, 1.0);
}