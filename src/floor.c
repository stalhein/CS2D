#include "floor.h"

#include <stdlib.h>

Floor *floor_new(void)
{
  Floor *floor = malloc(sizeof(Floor));
  
  for (size_t i = 0; i < WORLD_SIZE*WORLD_SIZE; ++i)
    {
      floor->tiles[i] = i % 2;
    }

  float size = TILE_SIZE * WORLD_SIZE;
  float vertices[6*3] = {
    0.0f, size, 0.0f,
    0.0f, 0.0f, 0.0f,
    size, 0.0f, 0.0f,

    size, size, 0.0f,
    0.0f, size, 0.0f,
    size, 0.0f, 0.0f
  };

  glGenVertexArrays(1, &floor->vao);
  glGenBuffers(1, &floor->vbo);

  glBindVertexArray(floor->vao);
  glBindBuffer(GL_ARRAY_BUFFER, floor->vbo);

  glBufferData(GL_ARRAY_BUFFER, 6 * 3 * sizeof(float), vertices, GL_STATIC_DRAW);

  glEnableVertexAttribArray(0);
  glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, 3 * sizeof(float), (void*)0);

  glBindVertexArray(0);

  floor->shader = shader_new("shaders/floor_v.glsl", "shaders/floor_f.glsl");

  return floor;
}

void floor_destroy(Floor *floor)
{
  glDeleteBuffers(1, &floor->vbo);
  glDeleteBuffers(1, &floor->vao);

  shader_destroy(floor->shader);

  free(floor);
}

void floor_render(Floor *floor, mat4s pv)
{
  shader_use(floor->shader);
  shader_set_mat4(floor->shader, "uPV", pv);
  glBindVertexArray(floor->vao);
  glDrawArrays(GL_TRIANGLES, 0, 6);
  glBindVertexArray(0);
}
