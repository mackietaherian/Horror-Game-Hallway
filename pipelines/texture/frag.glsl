#version 410 core

in  vec2 vTexCoords;
in  vec3 vFragPos;
out vec4 fragColor;
uniform mat4 uView;

uniform uint u_time;

uniform sampler2D sampler1;

void main()
{
	vec3 viewPos = vec3(uView[0][3],uView[1][3],uView[2][3]);
	vec3 lightPos = vec3(0.0,0.0,0.0);
	vec3 coneLightPos = vec3(1.0,0.8,0.0);
	vec3 coneLightDirection = vec3(1.0,1.0,1.0);
	vec3 viewDir = normalize(viewPos - vFragPos);
    //vec3 reflectDir = reflect(-lightDir, normal);

	vec3 color = texture(sampler1,vTexCoords).rgb;

	vec3 lightDir = normalize(lightPos - vFragPos);

	float diff = 0.2;//max(dot(normal, lightDir), 0.0);

	float lightStrength = 1.0 / ( length(lightDir)*length(lightDir)) ; 

	vec3 ambient = 0.3 * color;

	vec3 diffuse = diff * color * lightStrength * vec3(1.0,0.6,0.1);

	//vec3 halfwayDir = normalize(lightDir + viewDir);
    //float spec = pow(max(dot(normal, halfwayDir), 0.0), 32.0);
    //vec3 specular = spec * vec3(1.0,0.6,0.1) * lightStrength; // white specular
 
	vec3 specular = vec3(0.0);

	vec3 finalColor = ambient  + 0.4*diffuse + 0.1* specular;

	fragColor = vec4(finalColor, 1.0);
}
