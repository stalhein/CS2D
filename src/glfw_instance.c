#include "glfw_instance.h"

#include <glad/glad.h>
#include <GLFW/glfw3.h>


#include "log.h"

bool glfw_initialise(void)
{
    if (!glfwInit())
    {
        LOG_ERROR("Failed to initialise GLFW.");
        return false;
    }

    glfwWindowHint(GLFW_CONTEXT_VERSION_MAJOR, 3);
    glfwWindowHint(GLFW_CONTEXT_VERSION_MINOR, 3);
    glfwWindowHint(GLFW_OPENGL_PROFILE, GLFW_OPENGL_CORE_PROFILE);
    
    return true;
}

void glfw_terminate(void)
{
    glfwTerminate();
}

void glfw_poll_events(void)
{
    glfwPollEvents();
}
