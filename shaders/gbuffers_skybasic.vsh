#version 330 compatibility
#include "/lib/settings.glsl"
void main() {
    gl_Position = ftransform();
    gl_Position.xy *= FOCAL_SCALE;
}
