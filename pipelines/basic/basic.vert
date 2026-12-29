#version 410 core

layout(location = 0) in vec3 aPosition;
layout(location = 1) in vec3 aNormal;

out vs 
{
    vec3 normal;
    vec3 fragPos;
} vs_out;

uniform mat4 uModel;
uniform mat4 uView;
uniform mat4 uProjection;

void main() 
{
    mat3 normalMatrix = transpose(inverse(mat3(uModel)));
    vs_out.normal = normalize(normalMatrix * aNormal);
    
    vec4 worldPos = uModel * vec4(aPosition, 1.0);
    vs_out.fragPos = worldPos.xyz;
    
    gl_Position = uProjection * uView * worldPos;
}