
import std.stdio;
import std.string : toStringz;

import bindbc.glfw;
import bindbc.opengl;

import setup;
import maths;
import graphics.shader;

import camera;

void main()
{
    // Init GLFW
    auto instance = new GLFWInstance;
    if (instance is null) return;


    auto window = new Window(800, 600, "CS2D");
    if (window is null) return;

    auto camera = new Camera(Vec3f(0.0f, 0.0f, 2.0f), 0.0f, -90.0f);


    float[] vertices = [
        -0.5f, -0.5f, -2.0f,
        0.5f, -0.5f, -2.0f,
        0.0f, 0.5f, -2.0f
    ];

    GLuint vbo, vao;
    glGenBuffers(1, &vbo);
    glGenVertexArrays(1, &vao);

    glBindVertexArray(vao);
    glBindBuffer(GL_ARRAY_BUFFER, vbo);
    glBufferData(GL_ARRAY_BUFFER, vertices.length * float.sizeof, vertices.ptr, GL_STATIC_DRAW);

    glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, 3 * float.sizeof, null);
    glEnableVertexAttribArray(0);

    // Shaders 
    auto shader = new Shader("shaders/vertex.glsl", "shaders/fragment.glsl");

    float deltaTime = 0.0f;
    float lastTime = glfwGetTime();
    while (!window.shouldClose) {
        float current = glfwGetTime();
        deltaTime = current - lastTime;
        lastTime = current;

        window.pollEvents();

        camera.rotate(window.xOffset, window.yOffset);
        window.xOffset = 0.0f;
        window.yOffset = 0.0f;

        if (glfwGetKey(window.handle, GLFW_KEY_W) == GLFW_PRESS) camera.move(MOVE.FORWARD, deltaTime);
        if (glfwGetKey(window.handle, GLFW_KEY_S) == GLFW_PRESS) camera.move(MOVE.BACKWARD, deltaTime);
        if (glfwGetKey(window.handle, GLFW_KEY_SPACE) == GLFW_PRESS) camera.move(MOVE.UP, deltaTime);
        if (glfwGetKey(window.handle, GLFW_KEY_LEFT_SHIFT) == GLFW_PRESS) camera.move(MOVE.DOWN, deltaTime);
        if (glfwGetKey(window.handle, GLFW_KEY_D) == GLFW_PRESS) camera.move(MOVE.RIGHT, deltaTime);
        if (glfwGetKey(window.handle, GLFW_KEY_A) == GLFW_PRESS) camera.move(MOVE.LEFT, deltaTime);

        glClearColor(0.2f, 0.3f, 0.8f, 1.0f);
        glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);

        shader.use();
        shader.set("uProjection", perspective(radians(60.0f), window.aspect, 0.1f, 100.0f));
        shader.set("uView", camera.getViewMatrix());
        glBindVertexArray(vao);
        glDrawArrays(GL_TRIANGLES, 0, 3);

        window.swapBuffers();
    }
}
