#pragma once

#include <glad/glad.h>

#include <cglm/struct.h>

#include "settings.h"
#include "shader.h"

typedef struct
{
  uint8_t tiles[WORLD_SIZE*WORLD_SIZE];

  GLuint vbo;
  GLuint vao;

  Shader shader;
} Floor;

Floor *floor_new(void);

void floor_destroy(Floor *floor);

void floor_render(Floor *floor, mat4s pv);
