#version 410 core

in vs{
	vec3 normal;
//	vec2 texCoord;
} fs_in;

out vec4 fragColor;

uniform uint u_time;

void main()
{
	fragColor = vec4(0.1,0.1,0.1, 1.0f);
}
