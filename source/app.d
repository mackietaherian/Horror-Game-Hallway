import graphics_app;
import bindbc.sdl;
import std.stdio;

/// Program entry point 
/// NOTE: When debugging, this is '_Dmain'
void main(string[] args)
{
    // Initialize SDL first
    if (SDL_Init(SDL_INIT_VIDEO) < 0) {
        writeln("Failed to initialize SDL: ", SDL_GetError());
        return;
    }
    scope(exit) SDL_Quit();
    
    GraphicsApp app = GraphicsApp("Normal Map Demo",4,1);
    app.Loop();
}
