
#include <glad/glad.h>
#include <GLFW/glfw3.h>

#include <cglm/struct.h>

#include <stdbool.h>

#include "glfw_instance.h"
#include "window.h"
#include "shader.h"
#include "floor.h"
#include "camera.h"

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

    Camera *camera = camera_new((vec3s){0.0f, 1050.0f, -1000.0f}, (vec3s){5.0f, -3.0f, 3.0f});


    while (!window_should_close(window))
    {
        window_clear(GL_COLOR_BUFFER_BIT, 0.2f, 0.3f, 0.3f);

        mat4s perspective = glms_perspective(glm_rad(60.0f), 800.0f/600.0f, 0.1f, 10000.0f);
        mat4s view = camera_view_matrix(camera);
        floor_render(floor, glms_mat4_mul(perspective, view));

        window_swap_buffers(window);
        glfw_poll_events();
    }

    floor_destroy(floor);

    camera_destroy(camera);

    window_destroy(window);

    glfw_terminate();

    return 0;
}
