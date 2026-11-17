// Deslizamiento vertical inspirado en los cambios de workspace de Umbriel.
// Apertura desde abajo; cierre hacia arriba. La curva la controla el evento.
// El recorrido queda recortado al rectángulo original: un shader de ventana
// no puede mover la superficie completa fuera de sus límites.
// Una muestra de textura; sin ruido, bucles, reloj ni historial de frames.
vec4 animation(vec2 uv) {
    float p = umbriel_clamped_progress;
    float offset = umbriel_direction < 0.0 ? -p : 1.0 - p;
    return umbriel_sample(uv - vec2(0.0, offset));
}
