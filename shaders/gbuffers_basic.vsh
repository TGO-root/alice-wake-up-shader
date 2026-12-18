#version 330 compatibility
#include "/lib/settings.glsl"
out vec4 glcolor;
void main() {
    gl_Position = ftransform();
    gl_Position.xy *= FOCAL_SCALE;
    glcolor = gl_Color;
}
