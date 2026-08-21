
module setup.glfw_instance;

import bindbc.glfw;
import bindbc.opengl;


class GLFWInstance
{
    this()
    {
        if (glfwInit() == GLFW_FALSE) return;

        glfwWindowHint(GLFW_CONTEXT_VERSION_MAJOR, 3);
        glfwWindowHint(GLFW_CONTEXT_VERSION_MINOR, 3);
        glfwWindowHint(GLFW_OPENGL_PROFILE, GLFW_OPENGL_CORE_PROFILE);
    }

    ~this()
    {
        glfwTerminate();
    }
}
