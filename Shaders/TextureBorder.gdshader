shader_type canvas_item;

uniform vec2 rect_size = vec2(300.0, 150.0);
uniform float corner_radius = 20.0;
uniform float edge_smoothness = 1.0;

void fragment() {
    vec2 pixel_pos = UV * rect_size;
    vec2 half_size = rect_size * 0.5;

    float radius = min(
        corner_radius,
        min(half_size.x, half_size.y)
    );

    vec2 q = abs(pixel_pos - half_size)
        - (half_size - vec2(radius));

    float distance = length(max(q, vec2(0.0)))
        + min(max(q.x, q.y), 0.0) - radius;

    float mask = 1.0 - smoothstep(
        -edge_smoothness,
        edge_smoothness,
        distance
    );

    COLOR = texture(TEXTURE, UV);
    COLOR.a *= mask;
}