/// OBJ File Creation
module objgeometry;

import bindbc.opengl;
import std.stdio;
import geometry;
import error;

import std.string;  // Add for chomp
import std.algorithm; // Add for startsWith
import std.array; // Add for split
import std.conv; // For string conversion

/// Geometry stores all of the vertices and/or indices for a 3D object.
/// Geometry also has the responsibility of setting up the 'attributes'
class SurfaceOBJ : ISurface{
    GLuint mVBO;
    GLuint mIBO;
    GLfloat[] mVertexData;
	GLfloat[] mNormalData;
	GLfloat[] mTextureData;
    GLuint[] mIndexData;
    GLuint[] mttIndexData;
    

    size_t mTriangles;

    /// Geometry data
    this(string filename){
        MakeOBJ(filename);
    }

    /// Render our geometry
    override void Render(){
        // Bind to our geometry that we want to draw
        glBindVertexArray(mVAO);
        // Call our draw call
        glDrawElements(GL_TRIANGLES,cast(GLuint)mIndexData.length,GL_UNSIGNED_INT,null);
    }

    void MakeOBJ(string filepath){

		// TODO 
		// You can erase all of this code, or otherwise add the parsing of your OBJ
		// file here.
        File file = File(filepath, "r");

         // Clear any existing data.
        mVertexData.length = 0;
        mNormalData.length = 0;
        mIndexData.length = 0;
        
        /// ### array for texture vertexes data reading from obj file
        mTextureData.length = 0;

         // Parse the file line by line.
    foreach (line; file.byLine) {
        line = line.chomp().strip();
        if (line.length == 0 || line.startsWith("#"))
            continue;
        auto parts = line.split();
        if (parts.length < 1)
            continue;
        
         switch (parts[0]) {
            case "v": // Vertex position: expects three floats.
                foreach(component; parts[1 .. 4])
                    mVertexData ~= component.to!float;
                break;

            /// ### read lines which with vt for texture cordinates
            case "vt": // Vertex normal: expects three floats.
                foreach(component; parts[1 .. 3])
                    mTextureData ~= component.to!float;
                break;
            
            case "vn": // Vertex normal: expects three floats.
                foreach(component; parts[1 .. 4])
                    mNormalData ~= component.to!float;
                break;
            
            case "f": {
                // For each face, collect vertex indices.
                // OBJ files are 1-indexed so we subtract 1.
                int[] faceIndices;
                int[] facevtIndices;
                foreach (token; parts[1 .. $]) {
                    // Face tokens can be in the form "v", "v//vn" or "v/vt/vn".
                    auto subparts = token.split("/");
                    int vIndex = subparts[0].to!int - 1;
                    if (subparts.length>1)
                    { 
                        // writeln(subparts);
                        int vtIndex = subparts[1].to!int - 1;
                        facevtIndices ~=vtIndex;
                    }
                    // int vnIndex = subparts[0].to!int - 1;
                    faceIndices ~= vIndex;
                    
                    // If you need to use normal indices separately, you can extract them here.
                }
                // If the face is a polygon (more than 3 vertices), triangulate using a fan.
                for (int i = 1; i < faceIndices.length - 1; i++) {
                    mIndexData ~= faceIndices[0];
                    mIndexData ~= faceIndices[i];
                    mIndexData ~= faceIndices[i + 1];

                    if (facevtIndices.length>1)
                    {
                        mttIndexData ~= facevtIndices[0];
                        mttIndexData ~= facevtIndices[i];
                        mttIndexData ~= facevtIndices[i + 1];
                    }
                }
                break;
            }
            
            // Optionally, add a case for "vt" if you wish to process texture coordinates.
            default:
                // Ignore any other commands.
                break;
        }
    }
		
        // Vertex Arrays Object (VAO) Setup
        glGenVertexArrays(1, &mVAO);
        // We bind (i.e. select) to the Vertex Array Object (VAO) 
        // that we want to work withn.
        glBindVertexArray(mVAO);



        /// ### check lengths of v vt vn in the obj file
        writeln("############ LENGTHS");
        writeln(mVertexData.length);
        writeln(mNormalData.length);
        writeln(mIndexData.length);
        writeln(mTextureData.length);


        // ### making duplicate copies of each vertex and texture cordinates such that indexing and number of v , vt matches

        // Vertex Buffer Object (VBO) creation
        GLfloat[] allData;
        for(size_t i=0; i < (mIndexData.length/3); i+=1){
            
            size_t index1 = mIndexData[3*i];
            size_t index2 = mIndexData[3*i+1];
            size_t index3 = mIndexData[3*i+2];

            size_t indexvt1;
            size_t indexvt2;
            size_t indexvt3;

            if(mttIndexData.length>0)
            {

            indexvt1=mttIndexData[3*i];
            indexvt2=mttIndexData[3*i+1];
            indexvt3=mttIndexData[3*i+2];

            }

            allData ~= mVertexData[3*index1];
            allData ~= mVertexData[3*index1+1];
            allData ~= mVertexData[3*index1+2];

            if(mTextureData.length>0)
            {

            allData ~= mTextureData[2*indexvt1];
            allData ~= mTextureData[2*indexvt1+1];

            }
            else
            {
                allData~=0.0;
                allData~=0.0;

            }

            allData ~= mVertexData[3*index2];
            allData ~= mVertexData[3*index2+1];
            allData ~= mVertexData[3*index2+2];

            if(mTextureData.length>0)
            {
            allData ~= mTextureData[2*indexvt2];
            allData ~= mTextureData[2*indexvt2+1];
}
            else
            {
                allData~=0.0;
                allData~=0.0;

            }

            allData ~= mVertexData[3*index3];
            allData ~= mVertexData[3*index3+1];
            allData ~= mVertexData[3*index3+2];

            if(mTextureData.length>0)
            {
            allData ~= mTextureData[2*indexvt3];
            allData ~= mTextureData[2*indexvt3+1];
}
            else
            {
                allData~=0.0;
                allData~=0.0;

            }

                        
            mIndexData[3*i]= cast(uint)(3*i);
            mIndexData[3*i+1]= cast(uint)(3*i+1);
            mIndexData[3*i+2]= cast(uint)(3*i+2);

            
        }

                // Index Buffer Object (IBO)
        glGenBuffers(1, &mIBO);
        glBindBuffer(GL_ELEMENT_ARRAY_BUFFER, mIBO);
        glBufferData(GL_ELEMENT_ARRAY_BUFFER, mIndexData.length* GLuint.sizeof, mIndexData.ptr, GL_STATIC_DRAW);

        glGenBuffers(1, &mVBO);
        glBindBuffer(GL_ARRAY_BUFFER, mVBO);
        glBufferData(GL_ARRAY_BUFFER, allData.length* VertexFormat3F3F.sizeof, allData.ptr, GL_STATIC_DRAW);

        // Function call to setup attributes
        /// ### attribute size will be changed from 3+3 to 3+2 for vertex and 2 texture cords 
        SetVertexAttributes!VertexFormat3F2F();

        // Unbind our currently bound Vertex Array Object
        glBindVertexArray(0);
        // Turn off attributes
        DisableVertexAttributes!VertexFormat3F2F();
    }
}

