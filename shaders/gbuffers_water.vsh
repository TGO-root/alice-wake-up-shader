#version 330 compatibility
#include "/lib/settings.glsl"
uniform mat4 gbufferModelViewInverse;
uniform vec3 cameraPosition;
out vec2 texcoord;
out vec2 lmcoord;
out vec4 glcolor;
out vec3 vNormal;
out vec3 vViewPos;
out vec3 vWorld;
void main() {
    gl_Position = ftransform();
    gl_Position.xy *= FOCAL_SCALE;
    texcoord = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
    lmcoord  = (gl_TextureMatrix[1] * gl_MultiTexCoord1).xy;
    glcolor  = gl_Color;
    vNormal  = normalize(gl_NormalMatrix * gl_Normal);
    vec4 vp  = gl_ModelViewMatrix * gl_Vertex;
    vViewPos = vp.xyz;
    vWorld   = (gbufferModelViewInverse * vp).xyz + cameraPosition;
}
