#version 450

layout(location = 0) in vec2 vUV;
layout(location = 1) in vec4 vColor;

layout(location = 0) out vec4 outColor;

void main() {
    vec3 base = vColor.rgb;
    float mode = vColor.a;

    if (mode > 0.5 && mode < 1.5) {
        // Mode 1: 3D bevelled glossy Tetris tile
        float b = 0.13;
        float outer = 0.04;
        vec3 col = base;

        // Subtle vertical specular gradient across inner face
        col *= mix(1.12, 0.88, vUV.y);

        // Top & left bright bevel
        if (vUV.y < b || vUV.x < b) {
            col = mix(base, vec3(1.0), 0.42);
        }
        // Bottom & right deep shadow bevel
        if (vUV.y > 1.0 - b || vUV.x > 1.0 - b) {
            col = base * 0.45;
        }
        // Subtle glossy corner highlight
        if (vUV.x > b && vUV.x < 0.45 && vUV.y > b && vUV.y < 0.30) {
            col = mix(col, vec3(1.0), 0.14);
        }
        // Crisp dark outer gap
        if (vUV.x < outer || vUV.x > 1.0 - outer || vUV.y < outer || vUV.y > 1.0 - outer) {
            col = vec3(0.05, 0.06, 0.09);
        }
        outColor = vec4(col, 1.0);
        return;
    }

    if (mode > 1.5 && mode < 2.5) {
        // Mode 2: Ghost piece glowing outline
        float t = 0.12;
        bool border = (vUV.x < t || vUV.x > 1.0 - t || vUV.y < t || vUV.y > 1.0 - t);
        if (border) {
            outColor = vec4(base * 0.85, 1.0);
        } else {
            outColor = vec4(mix(vec3(0.07, 0.08, 0.12), base, 0.18), 1.0);
        }
        return;
    }

    if (mode > 2.5) {
        // Mode 3: Board/HUD cell with subtle inner border
        float e = 0.03;
        if (vUV.x < e || vUV.x > 1.0 - e || vUV.y < e || vUV.y > 1.0 - e) {
            outColor = vec4(base * 1.35, 1.0);
        } else {
            outColor = vec4(base, 1.0);
        }
        return;
    }

    // Mode 0: Flat color (HUD panels, borders, pixel font)
    outColor = vec4(base, 1.0);
}
