shader_type spatial;

render_mode blend_mix, depth_draw_opaque, cull_back;

uniform sampler2D wood_texture : source_color;

uniform float fade : hint_range(0.0, 1.0) = 1.0;
uniform float radius : hint_range(0.0, 1.0) = 0.35;
uniform float softness : hint_range(0.001, 1.0) = 0.15;

varying vec2 local_pos;

void vertex() {
    // Coordenadas locais do topo do cilindro (XZ)
    local_pos = VERTEX.xz;
}

void fragment() {
    vec4 tex = texture(wood_texture, UV);

    // Distância ao centro do cilindro
    float dist = length(local_pos);

    // Fade radial
    float mask = 1.0 - smoothstep(radius, radius + softness, dist);

    ALBEDO = tex.rgb;
    ALPHA = tex.a * mask * fade;
}