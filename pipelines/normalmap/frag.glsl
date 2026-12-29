#version 410 core

in vec2 vTexCoords;
in vec3 vFragPos;
in mat3 TBN;

out vec4 fragColor;
in vec3 vglPos;

uniform mat4 uView;

uniform int u_time;


uniform sampler2D albedomap; // colors from texture
uniform sampler2D normalmap; // The normal map

struct Light {
    vec3 position;
    vec3 color;
    float intensity;
};

struct ConeLight {
    vec3 position;
    vec3 direction;   // normalized
    vec3 color;
    float intensity;
    float cutoff;      // cos(innerAngle)
    float outerCutoff; // cos(outerAngle)
    float doBlink;
};
float random(float t) {
    return fract(sin(t) * 43758.5453123);
}

float mapRange(float x, float a, float b, float c, float d) {
    return c + (d - c) * (x - a) / (b - a);
}
void main()
{
	vec3 lightPos = vec3(1.0,0.0,0.0);
  float blink = u_time;

  const ConeLight conelights[4] = ConeLight[4](
    ConeLight(vec3(1.0, 0.7, 0.0),normalize(vec3(-0.2,-1.0,1.0)), vec3(1.0, 1.0, 1.0),12.5,cos(radians(12.5)), cos(radians(25)),1.0),
    ConeLight(vec3(2.0, 0.7, 0.0),normalize(vec3(1.0,-1.0,-1.0)), vec3(1.0, 0.8, 0.6),12.5,cos(radians(12.5)), cos(radians(25)),0.0),
    ConeLight(vec3(3.0, 0.7, 0.0),normalize(vec3(1.0,-1.0,1.0)), vec3(1.0, 1.0, 1.0),12.5,cos(radians(12.5)), cos(radians(25)),0.0),
    ConeLight(vec3(4.0, 0.7, 0.0),normalize(vec3(1.0,-1.0,-1.0)), vec3(1.0, 0.8, 0.6),12.5,cos(radians(12.5)), cos(radians(25)),1.0)
  );

  vec3 light_color = vec3(1.0,0.8,0.6);

	vec3 viewPos = vec3(uView[0][3],uView[1][3],uView[2][3]);

	vec3 colors = texture(albedomap,vTexCoords).rgb;
	vec3 normal = texture(normalmap,vTexCoords).rgb;

  //colors = normal;

	//normals = normalize(normal * 2.0 - 1.0);  
	normal = normal * 2.0 - 1.0;   
	normal = normalize(TBN * normal); 
  
    vec3 totalLight = vec3(0.0);
    vec3 totalLightSpecular = vec3(0.0);
    vec3 viewDir = normalize(viewPos - vFragPos);
    
    
    for (int i = 0; i < 4; ++i) {
        vec3 toLight = normalize(conelights[i].position - vFragPos);
        //vec3 toLight = normalize(vec3(1.0,0.0,0.0) - vFragPos);


        float d = length(toLight); // Just example usage
        float diff = max(dot(normal, toLight), 0.0);

        // Check spotlight angle
        float theta = dot(toLight, normalize(-conelights[i].direction));  // match light direction
        float epsilon =0.97 - 0.90;
        float spotlightFactor = clamp((theta - 0.90f) / epsilon, 0.0, 1.0);

        if(i==1){
          blink = 1.0;
        }
        if(i==2){
          blink = 1.0;
        }

        float blink_multiplier = (1.0-conelights[i].doBlink) + (conelights[i].doBlink*blink);
        // Combine lighting
        //vec3 lightContribution = conelights[i].color * conelights[i].intensity * diff * spotlightFactor * blink_multiplier;
        vec3 lightContribution = light_color* 12.5* diff *spotlightFactor*blink;


        vec3 halfwayDir = normalize(toLight + viewDir);
        float spec = pow(max(dot(normal, halfwayDir), 0.0), 32.0);
        totalLightSpecular += ((spec*light_color * 12.5* spotlightFactor*blink / (d * d)));
        //totalLightSpecular += ((conelights[i].color / (d * d)));

        totalLight += lightContribution;
    }
    // Diffuse
    
    vec3 diffuse = colors *totalLight;

	  // Ambient this value will change ambient intensity (0.15) for now less will be dark more will be bright
    vec3 ambient = 0.07 * colors;

    vec3 finalColor = ambient  + 0.15*diffuse + 0.1* totalLightSpecular;

    float hazFactor = mapRange(vglPos.z/4,0,12,0.00,3);

    vec3 hazyColor = mix(finalColor, vec3(1.0,0.6,0.4), hazFactor);
    //vec3 hazyColor = mix(finalColor, vec3(1.0,1.0,1.0), hazFactor);


  fragColor = vec4(hazyColor, 1.0);
  
}
