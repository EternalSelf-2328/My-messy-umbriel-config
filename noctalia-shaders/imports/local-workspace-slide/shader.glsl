// Deslizamiento vertical suave: apertura desde abajo y cierre hacia arriba.
// La curva spring la controla el evento. Una sola muestra de textura.
// Recorrido en píxeles lógicos, limitado también por la altura de la ventana.
// El shader permanece recortado al rectángulo original de la superficie.
const float OPEN_TRAVEL_PX = 96.0;
const float CLOSE_TRAVEL_PX = 72.0;

vec4 animation(vec2 uv) {
    float p = umbriel_clamped_progress;
    float height = max(umbriel_size.y, 1.0);
    float offset;
    float alpha;
    if (umbriel_direction < 0.0) {
        offset = -min(0.18, CLOSE_TRAVEL_PX / height) * p;
        alpha = 1.0 - smoothstep(0.0, 1.0, p);
    } else {
        offset = min(0.24, OPEN_TRAVEL_PX / height) * (1.0 - p);
        alpha = smoothstep(0.0, 0.65, p);
    }
    return umbriel_sample(uv - vec2(0.0, offset)) * alpha;
}
