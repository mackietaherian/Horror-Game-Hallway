#version 410 core

in vs 
{
    vec3 normal;
    vec3 fragPos;
} fs_in;

out vec4 fragColor;

// =============================================
// Hardcoded Phong Parameters (All in World Space)
// =============================================
uniform vec3 uLightPos;
const vec3 LIGHT_COLOR = vec3(1.0, 0.0, 0.0);   // red light
const vec3 VIEW_POS    = vec3(0.0, 0.0, 0.0);   // camera at world origin

// Material properties
const vec3  MAT_AMBIENT  = vec3(0.1, 0.1, 0.1); // base material color
const vec3  MAT_DIFFUSE  = vec3(1.0, 1.0, 1.0); // main material color
const vec3  MAT_SPECULAR = vec3(0.8, 0.8, 0.8); // specular reflectivity
const float MAT_SHININESS = 64.0;               // specular exponent

//const vec3  MAT_AMBIENT  = vec3(0.2, 0.2, 0.2);
//const vec3  MAT_DIFFUSE  = vec3(1.0, 1.0, 1.0);
//const vec3  MAT_SPECULAR = vec3(0.9, 0.9, 0.9);
//const float MAT_SHININESS = 64.0;


// =============================================
// Phong Lighting Calculations
// =============================================
void main() 
{
    // Normalize vectors
    vec3 norm = normalize(fs_in.normal);
    vec3 lightDir = normalize(uLightPos - fs_in.fragPos);
    vec3 viewDir = normalize(VIEW_POS - fs_in.fragPos);
    vec3 reflectDir = reflect(-lightDir, norm);

    // =============================================
    // Attenuation Calculation for Point Light
    // =============================================
    float distance = length(uLightPos - fs_in.fragPos);
    float constant = 1.0;
    float linear = 0.02;
    float quadratic = 0.004;
    float attenuation = 1.0 / (constant + linear * distance + quadratic * (distance * distance));

    // Ambient component
    vec3 ambient = LIGHT_COLOR * MAT_AMBIENT;

    // Diffuse component
    float diff = max(dot(norm, lightDir), 0.0);
    vec3 diffuse = LIGHT_COLOR * (diff * MAT_DIFFUSE) * attenuation;

    // Specular component
    float spec = pow(max(dot(viewDir, reflectDir), 0.0), MAT_SHININESS);
    vec3 specular = LIGHT_COLOR * (spec * MAT_SPECULAR) * attenuation;

    // Combine results
    vec3 result = ambient + diffuse + specular;
    fragColor = vec4(result, 1.0);
}
