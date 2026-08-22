
#include <glad/glad.h>
#include <GLFW/glfw3.h>

#include <stdbool.h>

#include "glfw_instance.h"
#include "window.h"
#include "shader.h"
#include "floor.h"

int main(int argc, char *argv[])
{
    if (!glfw_initialise())
    {
        return -1;
    }

    Window *window = window_new(800, 600, "Hello, world!");
    if (!window)
    {
        return -1;
    }

    Floor *floor = floor_new();


    while (!window_should_close(window))
    {
        window_clear(GL_COLOR_BUFFER_BIT, 0.2f, 0.3f, 0.3f);

        floor_render(floor);

        window_swap_buffers(window);
        glfw_poll_events();
    }

    floor_destroy(floor);

    window_destroy(window);

    glfw_terminate();

    return 0;
}
