#version 330

// Input
in vec2 texcoord;

// Uniform properties
uniform sampler2D texture_1;
uniform sampler2D texture_2;

uniform int mix_textures;   // 1 = a second texture was sent, mix it with the first
uniform int is_earth;       // 1 = the earth sphere, its texture scrolls in time
uniform float time;         // Engine::GetElapsedTime()

// Output
layout(location = 0) out vec4 out_color;


void main()
{
    vec2 uv = texcoord;

    // Bonus: move along OX in texture space. With GL_REPEAT, u > 1 wraps around,
    // so the image cycles forever around the sphere.
    if (is_earth == 1)
    {
        uv.x += time * 0.05;
    }

    vec4 color = texture2D(texture_1, uv);

    if (mix_textures == 1)
    {
        vec4 color2 = texture2D(texture_2, uv);
        color = mix(color, color2, 0.5f);
    }

    // Alpha discard: transparent texels (e.g. around the grass blades) are not drawn
    if (color.a < 0.5f)
    {
        discard;
    }

    out_color = color;
}
