// Hyper Phosphor: a very dim, slow background for Ghostty (custom-shader).
//
// A faint lattice of phosphor dots, lit unevenly by a slow wave that rolls out
// from the lower left, and one broad scan band that drifts down the window every
// twenty seconds. Drawn only where the terminal is black, so text, selections,
// the cursor and panels keep their own colors and contrast.
//
// Uniforms used: iChannel0 (the terminal), iResolution, iTime. Nothing else.
// Cost per pixel: 1 texture fetch, 2 sin, 2 sqrt, 1 exp, about 55 ALU ops. No
// loops, no derivatives, no dynamic indexing, so it translates to Metal as is.
// Peak added light is about 6% of full scale (about 15/255), usually 1 to 3%.
//
// Time: every motion has a period of 600 s; `fract(iTime / 600.0)` keeps the
// phase exact however long the terminal has been open.
// Add to config:   custom-shader = /path/to/hyper-phosphor.glsl
// Make it still:   custom-shader-animation = false

const float TAU = 6.28318530718;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 term = texture(iChannel0, uv);
    float t = fract(iTime / 600.0);
    vec2 p = (fragCoord - 0.5 * iResolution.xy) / iResolution.y;

    vec3 green = vec3(0.169, 1.000, 0.431);    // #2BFF6E
    vec3 lime = vec3(0.714, 1.000, 0.231);     // #B6FF3B

    // dot lattice, resolution independent: 64 rows
    vec2 cell = fract(fragCoord / (iResolution.y / 64.0)) - 0.5;
    float dots = 1.0 - smoothstep(0.12, 0.30, length(cell));

    // a wave rolling out from the lower left (30 crests per period = one per 20 s)
    float r = length(p - vec2(-0.8, -0.5));
    float wave = 0.5 + 0.5 * sin(r * 5.0 - TAU * 30.0 * t);
    wave *= wave;
    float lattice = dots * (0.15 + 0.85 * wave) * exp(-r * 0.55);

    // one broad scan band drifting down, one pass per 20 s
    float by = 1.0 - fract(30.0 * t);
    float band = exp(-pow((uv.y - by) / 0.10, 2.0));

    vec3 glow = green * (0.040 * lattice + 0.012 * band) + lime * 0.020 * lattice * wave;

    float m = max(term.r, max(term.g, term.b));
    float free_ = 1.0 - smoothstep(0.02, 0.12, m);
    float n = fract(sin(dot(fragCoord, vec2(12.9898, 78.233))) * 43758.5453) - 0.5;
    glow += (n / 255.0) * smoothstep(0.0, 0.01, band);

    fragColor = vec4(term.rgb + glow * free_ * term.a, term.a);   // premultiplied: glow follows the background opacity
}
