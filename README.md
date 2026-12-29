# Horror Game Hallway

A real-time 3D scene written in D with OpenGL: a dark, tiled hallway lit by flickering spotlights and filled with colored haze.

Made by Mackie Taherian for Real-Time 3D Graphics (CPSC 409) at Yale University, spring 2025.

![A blood-stained tiled hallway lit by spotlights](docs/screenshot.jpg)

> **Note:** the lights flicker quickly.

## Features

- **Normal mapping**, so flat walls look like they have raised tiles and grout
- **Spotlights** with soft edges, specular highlights and random flicker
- **Colored haze** that gets thicker with distance
- **Movable camera** controlled with the keyboard and mouse
- **Wireframe view** to see the geometry underneath

The lighting and haze are in [`pipelines/normalmap/frag.glsl`](pipelines/normalmap/frag.glsl), and the scene is set up in [`source/graphics_app.d`](source/graphics_app.d).

## Controls

| Action | Key |
| --- | --- |
| Move forward / back | Up / Down arrows |
| Move sideways | Left / Right arrows |
| Move up / down | A / Z |
| Look left or right | Mouse |
| Wireframe on or off | Tab |
| Quit | Escape |

## Running it

You need a D compiler, SDL2 and a graphics driver that supports OpenGL 4.1. Then, from the project folder:

```
dub run
```

The textures in the screenshot are purchased stock art, so they are not included. The files in `assets/` are plain placeholders with the same names, so the hallway will look simpler than the picture above. To use your own textures, replace them with plain-text (P3) PPM images.

## Credits

- **Project:** Mackie Taherian
- **Graphics framework and lessons:** Professor Michael Shah. This project is built on the framework he provided for the course, and some of the shader code may build on class examples or online tutorials.
- **Normal mapping reference:** the tangent and bitangent calculation in `trianglegeometry.d` follows the [LearnOpenGL normal mapping tutorial](https://learnopengl.com/Advanced-Lighting/Normal-Mapping) by Joey de Vries.
- **Textures in the screenshot:** purchased stock art

No open-source license is included, because part of this code belongs to the course.
