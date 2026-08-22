#pragma once

#include <glad/glad.h>

#include <cglm/struct.h>

typedef GLuint Shader;

Shader shader_new(char *vertexPath, char *fragmentPath);

void shader_destroy(Shader instance);

void shader_use(Shader instance);

void shader_set_int(Shader instance, const char *name, int value);

void shader_set_float(Shader instance, const char *name, float value);

void shader_set_vec3(Shader instance, const char *name, vec3s value);

void shader_set_mat4(Shader instance, const char *name, mat4s value);
