#pragma once

#include <GLFW/glfw3.h>

#include <stdbool.h>

typedef struct {
    GLFWwindow *window;
    int width;
    int height;
} Window;

Window *window_new(int width, int height, const char *title);
void window_destroy(Window *instance);

bool window_should_close(Window *instance);
void window_swap_buffers(Window *instance);
void window_close(Window *instance);
void window_clear(GLbitfield buffers, float r, float g, float b);
