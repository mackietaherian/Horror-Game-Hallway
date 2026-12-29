// An example of a normal map material
module normalmapmaterial;

// import std.random : uniform;  // Import the uniform function from std.random

// Alias the uniform function to 'randomUniform'
// alias randomUniform = uniform;

import pipeline, materials, texture, uniform;
import bindbc.opengl;
import std.math;
import std.datetime : Clock, Duration, SysTime;
import std.stdio : writeln;
import linear;

float fract(float num){
    return num - cast(int)num;
}

float random(float t) {
    return fract(sin(t) * 43758.5453123);
}

/// Represents a normal mapped material 
/// Some notes on 'albedo' vs 'diffuse map' for naming: https://www.a23d.co/blog/difference-between-albedo-and-diffuse-map
class NormalMapMaterial: IMaterial{
    Texture mTexture1;
    Texture mTexture2;

    /// Construct a new material for a pipeline, and load a texture for that pipeline
    this(string pipelineName, string textureFileName, string normalmapFileName){
        /// delegate to the base constructor to do initialization
        super(pipelineName);

        mTexture1 = new Texture(textureFileName);
        mTexture2 = new Texture(normalmapFileName);
        int time = 1;

        /// Any additional code for setup after
                // AddUniform(new Uniform("u_time", time));
                AddUniform(new Uniform("u_time",0));
				AddUniform(new Uniform("albedomap",  0));
				AddUniform(new Uniform("normalmap",  0));
                // AddUniform(new Uniform("u_time",  0));
                // AddUniform(new Uniform("u_time", "mat4", null));
                
    }

    /// TextureMaterial.Update()
    override void Update(){
        // Set our active Shader graphics pipeline 
        PipelineUse(mPipelineName);

        // Set any uniforms for our mesh if they exist in the shader
        if("albedomap" in mUniformMap){
            glActiveTexture(GL_TEXTURE0);
            glBindTexture(GL_TEXTURE_2D,mTexture1.mTextureID);
            mUniformMap["albedomap"].Set(0);
        }
        // Set any uniforms for our mesh if they exist in the shader
        if("normalmap" in mUniformMap){
            glActiveTexture(GL_TEXTURE1);
            glBindTexture(GL_TEXTURE_2D,mTexture2.mTextureID);
            mUniformMap["normalmap"].Set(1);
        }

                // Set any uniforms for our mesh if they exist in the shader
        if("u_time" in mUniformMap){
            // glActiveTexture(GL_TEXTURE1);
            // glBindTexture(GL_TEXTURE_2D,mTexture2.mTextureID);
            SysTime current = Clock.currTime();
            int time = 1;
            time  = cast(int)(current.stdTime / 10000) ;

            float randomFloat = random(time);

            int blink = randomFloat  > 0.5;
            // writeln("writing uniform time" , time);
            mUniformMap["u_time"].Set(blink);
        }

    }
}



