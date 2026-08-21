
module setup.window;

import bindbc.glfw;
import bindbc.opengl;

import std.string : toStringz;
import std.format : format;

class Window
{
    GLFWwindow* handle;

    int width;
    int height;

    double lastX = 0.0;
    double lastY = 0.0;
    double xOffset = 0.0;
    double yOffset = 0.0;

    bool firstMouse = true;

    @property bool shouldClose()
    {
        return glfwWindowShouldClose(handle) != 0;
    }
    
    @property float aspect()
    {
        return float(width)/float(height);
    }


    void pollEvents()
    {
        glfwPollEvents();
    }

    void swapBuffers()
    {
        glfwSwapBuffers(handle);
    }

    this(int width, int height, string title) {
        this.width = width;
        this.height = height;

        handle = glfwCreateWindow(
            width,
            height,
            toStringz(title),
            null,
            null
        );

        if (handle is null) throw new Exception("Failed to create window.");

        glfwMakeContextCurrent(handle);
        glfwSetWindowUserPointer(handle, cast(void*) this);

        glfwSetFramebufferSizeCallback(handle, &framebufferSizeCallback);
        glfwSetCursorPosCallback(handle, &mouseCallback);

        glfwSetInputMode(handle, GLFW_CURSOR, GLFW_CURSOR_DISABLED);

        GLSupport retVal = loadOpenGL();
        if (retVal < GLSupport.gl33)
        {
            if (retVal == GLSupport.noLibrary)
            {
                throw new Exception("No OpenGL library found.");
            }
            else if (retVal == GLSupport.badLibrary)
            {
                throw new Exception("Failed to load core OpenGL symbols.");
            }
            else
            {
                throw new Exception(format("OpenGL 3.3 required but target system only supports %s", retVal));
            }

            return;
        }

        glEnable(GL_DEPTH_TEST);
        glEnable(GL_MULTISAMPLE);
        //glEnable(GL_CULL_FACE);
    }

    ~this()
    {
        if (handle !is null) glfwDestroyWindow(handle);
    }

    static extern(C) void mouseCallback(GLFWwindow* window, double xpos, double ypos) nothrow
    {
        auto self = cast(Window) glfwGetWindowUserPointer(window);

        if (self is null) return;

        if (self.firstMouse)
        {
            self.lastX = xpos;
            self.lastY = ypos;
            self.firstMouse = false;
        }

        self.xOffset = xpos - self.lastX;
        self.yOffset = self.lastY - ypos;

        self.lastX = xpos;
        self.lastY = ypos;
    }

    static extern(C) void framebufferSizeCallback(GLFWwindow* window, int width, int height) nothrow
    {
        auto self = cast(Window) glfwGetWindowUserPointer(window);

        if (self is null) return;


        self.width = width;
        self.height = height;

        glViewport(0, 0, width, height);
    }
}
