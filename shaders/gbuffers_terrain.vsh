#version 330 compatibility
#include "/lib/settings.glsl"
out vec2 texcoord;
out vec2 lmcoord;
out vec4 glcolor;
out vec3 vNormal;
out vec3 vViewPos;
out float vGrass;
in vec2 mc_Entity;
void main() {
    gl_Position = ftransform();
    gl_Position.xy *= FOCAL_SCALE;
    texcoord = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
    lmcoord  = (gl_TextureMatrix[1] * gl_MultiTexCoord1).xy;
    glcolor  = gl_Color;
    vNormal  = normalize(gl_NormalMatrix * gl_Normal);
    vViewPos = (gl_ModelViewMatrix * gl_Vertex).xyz;
    vGrass = (mc_Entity.x == 10001.0) ? 1.0 : 0.0;
}
