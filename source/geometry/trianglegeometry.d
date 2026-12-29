/// Triangle Creation
module trianglegeometry;

import bindbc.opengl;
import std.stdio;
import geometry;
import error;
import linear;


/// Geometry stores all of the vertices and/or indices for a 3D object.
/// Geometry also has the responsibility of setting up the 'attributes'
class SurfaceTriangle: ISurface{
    GLuint mVBO;
    size_t mTriangles;

    /// Geometry data
    this(GLfloat[] vbo){
        MakeTriangleFactory(vbo);
    }

    /// Render our geometry
    override void Render(){
        // Bind to our geometry that we want to draw
        glBindVertexArray(mVAO);
        // Call our draw call
        glDrawArrays(GL_TRIANGLES,0,cast(int) mTriangles);
    }

    /// Setup MeshNode as a Triangle
    void MakeTriangleFactory(GLfloat[] vbo){
        // Compute the number of traingles.
        // Note: 6 floats per vertex, is why we are dividing by 6
        mTriangles = vbo.length / 6;

        // Vertex Arrays Object (VAO) Setup
        glGenVertexArrays(1, &mVAO);
        // We bind (i.e. select) to the Vertex Array Object (VAO) that we want to work withn.
        glBindVertexArray(mVAO);

        // Vertex Buffer Object (VBO) creation
        glGenBuffers(1, &mVBO);
        glBindBuffer(GL_ARRAY_BUFFER, mVBO);
        glBufferData(GL_ARRAY_BUFFER, vbo.length* GLfloat.sizeof, vbo.ptr, GL_STATIC_DRAW);

        // Function call to setup attributes
        SetVertexAttributes!VertexFormat3F3F();

        // Unbind our currently bound Vertex Array Object
        glBindVertexArray(0);

        // Turn off attributes
        DisableVertexAttributes!VertexFormat3F3F();
    }
}

/// Stores triangles that also have texture coordinates
class SurfaceTexturedTriangle: ISurface{
    GLuint mVBO;
    size_t mTriangles;

    /// Geometry data
    this(GLfloat[] vbo){
        MakeTriangleFactory(vbo);
    }

    /// Render our geometry
    override void Render(){
        // Bind to our geometry that we want to draw
        glBindVertexArray(mVAO);
        // Call our draw call
        glDrawArrays(GL_TRIANGLES,0,cast(int) mTriangles);
    }

    /// Setup MeshNode as a Triangle
    void MakeTriangleFactory(GLfloat[] vbo){

        // Compute the number of traingles.
        // Note: 5 floats per vertex, is why we are dividing by 5
        mTriangles = vbo.length / 5;

        // Vertex Arrays Object (VAO) Setup
        glGenVertexArrays(1, &mVAO);
        // We bind (i.e. select) to the Vertex Array Object (VAO) that we want to work withn.
        glBindVertexArray(mVAO);

        // Vertex Buffer Object (VBO) creation
        glGenBuffers(1, &mVBO);
        glBindBuffer(GL_ARRAY_BUFFER, mVBO);
        glBufferData(GL_ARRAY_BUFFER, vbo.length* GLfloat.sizeof, vbo.ptr, GL_STATIC_DRAW);

        // Function call to setup attributes
        SetVertexAttributes!VertexFormat3F2F();

        // Unbind our currently bound Vertex Array Object
        glBindVertexArray(0);

        // Turn off attributes
        DisableVertexAttributes!VertexFormat3F2F();
    }
}

/// Stores triangles that also have texture coordinates, normals, bitangents, and tangents
class SurfaceNormalMappedTriangle: ISurface{
    GLuint mVBO;
    size_t mTriangles;

    /// Geometry data
    this(GLfloat[] vbo){
        MakeTriangleFactory(vbo);
    }

    /// Render our geometry
    override void Render(){
        // Bind to our geometry that we want to draw
        glBindVertexArray(mVAO);
        // Call our draw call
        glDrawArrays(GL_TRIANGLES,0,cast(int) mTriangles);
    }

    /// Setup MeshNode as a Triangle
    void MakeTriangleFactory(GLfloat[] vbo){

        // Compute the number of traingles.
        // Note: 14 floats per vertex, is why we are dividing by 14
        mTriangles = vbo.length / 14;

        // Vertex Arrays Object (VAO) Setup
        glGenVertexArrays(1, &mVAO);
        // We bind (i.e. select) to the Vertex Array Object (VAO) that we want to work withn.
        glBindVertexArray(mVAO);

        // Vertex Buffer Object (VBO) creation
        glGenBuffers(1, &mVBO);
        glBindBuffer(GL_ARRAY_BUFFER, mVBO);
        glBufferData(GL_ARRAY_BUFFER, vbo.length* GLfloat.sizeof, vbo.ptr, GL_STATIC_DRAW);

        // Function call to setup attributes
        SetVertexAttributes!VertexFormat3F2F3F3F3F();

        // Unbind our currently bound Vertex Array Object
        glBindVertexArray(0);

        // Turn off attributes
        DisableVertexAttributes!VertexFormat3F2F();
    }
}


/// Helper function to return a textured quad
SurfaceTexturedTriangle MakeTexturedQuad(){
	return new SurfaceTexturedTriangle([
																				-1.0,1.0,0.0,  0.0,1.0,
																				-1.0,-1.0,0.0, 0.0,0.0,
																				1.0,-1.0,0.0,  1.0,0.0,
																				1.0,1.0,0.0, 1.0,1.0,
																				-1.0,1.0,0.0, 0.0,1.0,
																				1.0,-1.0,0.0, 1.0,0.0,
																		 ]
																		);
}

struct VertexVUVTBN // 
{   
    vec3 vertex;
    vec2 uv;
    vec3 Normal;
    vec3 tangent;
    vec3 biTangent;
}

/// Helper function to return a textured quad with normals, binormals, and bitangents
SurfaceNormalMappedTriangle MakeTexturedNormalMappedQuad(){
  //TODO: For students to compute binormal and bitangents (either here, or by writing a helper function -- your choice!)

  			// -1.0,1.0,0.0,  0.0,1.0,     0,0,-1.0, 0,0,0, 0,0,0,
			// -1.0,-1.0,0.0, 0.0,0.0,     0,0,-1.0, 0,0,0, 0,0,0,
			// 1.0,-1.0,0.0,  1.0,0.0,     0,0,-1.0, 0,0,0, 0,0,0,
			// 1.0,1.0,0.0,   1.0,1.0,     0,0,-1.0, 0,0,0, 0,0,0,
			// -1.0,1.0,0.0,  0.0,1.0,     0,0,-1.0, 0,0,0, 0,0,0,
			// 1.0,-1.0,0.0,  1.0,0.0,     0,0,-1.0, 0,0,0, 0,0,0

    VertexVUVTBN[] vertexData = [
        VertexVUVTBN(vec3(-1.0,1.0,0.0),  vec2(0.0,1.0),     vec3(0,0,1.0), vec3(0,0,0), vec3(0,0,0)),
        VertexVUVTBN(vec3(-1.0,-1.0,0.0),  vec2(0.0,0.0),     vec3(0,0,1.0), vec3(0,0,0), vec3(0,0,0)),
        VertexVUVTBN(vec3(1.0,-1.0,0.0),  vec2(1.0,0.0),     vec3(0,0,1.0), vec3(0,0,0), vec3(0,0,0)),
        VertexVUVTBN(vec3(1.0,1.0,0.0),  vec2(1.0,1.0),     vec3(0,0,1.0), vec3(0,0,0), vec3(0,0,0)),
        VertexVUVTBN(vec3(-1.0,1.0,0.0,),  vec2(0.0,1.0),     vec3(0,0,1.0), vec3(0,0,0), vec3(0,0,0)),
        VertexVUVTBN(vec3(1.0,-1.0,0.0),  vec2(1.0,0.0),     vec3(0,0,1.0), vec3(0,0,0), vec3(0,0,0)),
        ];
        
    
    GLfloat[] vboData = (cast(GLfloat*)vertexData.ptr)[0 .. 14*6];

    for(size_t i=0; i < vertexData.length/3; i+=1){
        writefln("triangle number ",i);
        VertexVUVTBN vertexData1 = vertexData[3*i];
        VertexVUVTBN vertexData2 = vertexData[3*i+1];
        VertexVUVTBN vertexData3 = vertexData[3*i+2];

        vec3 edge1 = vertexData2.vertex - vertexData1.vertex;
        vec3 edge2 = vertexData3.vertex - vertexData1.vertex;
        vec2 deltaUV1 = vertexData2.uv - vertexData1.uv;
        vec2 deltaUV2 = vertexData3.uv - vertexData1.uv;

        float f = 1.0f / (deltaUV1.x * deltaUV2.y - deltaUV2.x * deltaUV1.y);

        vec3 tangent1,bitangent1;

        tangent1.x = f * (deltaUV2.y * edge1.x - deltaUV1.y * edge2.x);
        tangent1.y = f * (deltaUV2.y * edge1.y - deltaUV1.y * edge2.y);
        tangent1.z = f * (deltaUV2.y * edge1.z - deltaUV1.y * edge2.z);

        bitangent1.x = f * (-deltaUV2.x * edge1.x + deltaUV1.x * edge2.x);
        bitangent1.y = f * (-deltaUV2.x * edge1.y + deltaUV1.x * edge2.y);
        bitangent1.z = f * (-deltaUV2.x * edge1.z + deltaUV1.x * edge2.z);

        vertexData[3*i].tangent = tangent1; 
        vertexData[3*i+1].tangent = tangent1; 
        vertexData[3*i+2].tangent = tangent1; 

        vertexData[3*i].biTangent = bitangent1; 
        vertexData[3*i+1].biTangent = bitangent1; 
        vertexData[3*i+2].biTangent = bitangent1; 

        }
    
    SurfaceNormalMappedTriangle surfacenormalmappedtriangle = new SurfaceNormalMappedTriangle(vboData);

	return surfacenormalmappedtriangle;
}
