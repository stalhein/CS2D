#include <glad/glad.h>
#include "window.h"

#include <stdlib.h>


#include "log.h"

void framebuffer_size_callback(GLFWwindow *window, int width, int height)
{
    Window *self = (Window*)(glfwGetWindowUserPointer(window));

    self->width = width;
    self->height = height;
    
    glViewport(0, 0, width, height);
}

Window *window_new(int width, int height, const char *title)
{
    Window *instance = malloc(sizeof(Window));
    instance->width = width;
    instance->height = height;

    instance->window = glfwCreateWindow(width, height, title, NULL, NULL);

    if (!instance->window)
    {
        return NULL;
    }

    glfwMakeContextCurrent(instance->window);
    glfwSetWindowUserPointer(instance->window, instance);
    glfwSetFramebufferSizeCallback(instance->window, framebuffer_size_callback);

    if (!gladLoadGLLoader((GLADloadproc)glfwGetProcAddress))
    {
        LOG_ERROR("Failed to load OpenGL.");
    }

    return instance;
}

void window_destroy(Window *instance)
{
    glfwDestroyWindow(instance->window);

    free(instance);
}

bool window_should_close(Window *instance)
{
    return (bool)glfwWindowShouldClose(instance->window);
}

void window_swap_buffers(Window *instance)
{
    glfwSwapBuffers(instance->window);
}

void window_close(Window *instance)
{
    glfwSetWindowShouldClose(instance->window, true);
}

void window_clear(GLbitfield buffers, float r, float g, float b)
{
    glClearColor(r, g, b, 1.0f);
    glClear(buffers);
}
