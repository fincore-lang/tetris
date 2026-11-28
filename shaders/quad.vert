#version 450

layout(push_constant) uniform Push {
    vec4 rect;  // x, y, w, h in normalized [0..1] screen coords (top-left origin)
    vec4 color; // r, g, b, mode (0=flat, 1=bevelled block, 2=ghost outline, 3=panel)
} pc;

layout(location = 0) out vec2 vUV;
layout(location = 1) out vec4 vColor;

void main() {
    const vec2 corners[6] = vec2[6](
        vec2(0.0, 0.0),
        vec2(1.0, 0.0),
        vec2(0.0, 1.0),
        vec2(0.0, 1.0),
        vec2(1.0, 0.0),
        vec2(1.0, 1.0)
    );
    vec2 uv = corners[gl_VertexIndex];
    vec2 pos = pc.rect.xy + uv * pc.rect.zw;
    // Map [0..1] top-left to Vulkan NDC [-1..1] (Y down!)
    vec2 ndc = pos * 2.0 - 1.0;
    gl_Position = vec4(ndc, 0.0, 1.0);
    vUV = uv;
    vColor = pc.color;
}
