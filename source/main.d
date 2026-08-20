
import std.stdio;
import std.string : toStringz;

import bindbc.glfw;
import bindbc.opengl;

import vec;

immutable string vertexShaderSource = `
#version 330 core
layout (location = 0) in vec3 aPos;
void main() {
    gl_Position = vec4(aPos.x, aPos.y, aPos.z, 1.0);
}
`;

immutable string fragmentShaderSource = `
#version 330 core
out vec4 FragColor;
void main() {
    FragColor = vec4(1.0f, 0.5f, 0.2f, 1.0f);
}
`;

void main()
{
    // Init GLFW
    if (glfwInit() == GLFW_FALSE) return;

    scope(exit) glfwTerminate();

    glfwWindowHint(GLFW_CONTEXT_VERSION_MAJOR, 3);
    glfwWindowHint(GLFW_CONTEXT_VERSION_MINOR, 3);
    glfwWindowHint(GLFW_OPENGL_PROFILE, GLFW_OPENGL_CORE_PROFILE);

    auto window = glfwCreateWindow(
        800,
        600,
        "DDDDDDD!!!!!",
        null,
        null
    );

    if (window is null) return;

    scope(exit) glfwDestroyWindow(window);

    glfwMakeContextCurrent(window);

    GLSupport retVal = loadOpenGL();
    if (retVal < GLSupport.gl33)
    {
        if (retVal == GLSupport.noLibrary)
        {
            writeln("No OpenGL library found.");
        }
        else if (retVal == GLSupport.badLibrary)
        {
            writeln("Failed to load core OpenGL symbols.");
        }
        else
        {
            writefln("OpenGL 3.3 required but target system only supports %s", retVal);
        }

        return;
    }

    float[] vertices = [
        -0.5f, -0.5f, 0.0f,
        0.5f, -0.5f, 0.0f,
        0.0f, 0.5f, 0.0f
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
    int success;
    char[512] infoLog;

    const(char)* v = vertexShaderSource.toStringz();
    GLuint vertexShader;
    vertexShader = glCreateShader(GL_VERTEX_SHADER);
    glShaderSource(vertexShader, 1, &v, null);
    glCompileShader(vertexShader);

    glGetShaderiv(vertexShader, GL_COMPILE_STATUS, &success);
    if (!success) {
        glGetShaderInfoLog(vertexShader, 512, null, infoLog.ptr);
        writefln("ERROR::SHADER::VERTEX::COMPILATION_FAILED\n%s", infoLog);
        return;
    }

    const(char)* f = fragmentShaderSource.toStringz();
    GLuint fragmentShader;
    fragmentShader = glCreateShader(GL_FRAGMENT_SHADER);
    glShaderSource(fragmentShader, 1, &f, null);
    glCompileShader(fragmentShader);

    glGetShaderiv(fragmentShader, GL_COMPILE_STATUS, &success);
    if (!success) {
        glGetShaderInfoLog(fragmentShader, 512, null, infoLog.ptr);
        writefln("ERROR::SHADER::FRAGMENT::COMPILATION_FAILED\n%s", infoLog);
        return;
    }

    GLuint shader;
    shader = glCreateProgram();
    glAttachShader(shader, vertexShader);
    glAttachShader(shader, fragmentShader);
    glLinkProgram(shader);

    glGetProgramiv(shader, GL_LINK_STATUS, &success);
    if (!success) {
        glGetProgramInfoLog(shader, 512, null, infoLog.ptr);
        writefln("ERROR::SHADER::PROGRAMME::LINKING_FAILED\n%s", infoLog);
        return;
    }

    glDeleteShader(vertexShader);
    glDeleteShader(fragmentShader);

    while (glfwWindowShouldClose(window) == GLFW_FALSE) {
        glfwPollEvents();

        glClearColor(0.2f, 0.3f, 0.8f, 1.0f);
        glClear(GL_COLOR_BUFFER_BIT);

        glBindVertexArray(vao);
        glUseProgram(shader);
        glDrawArrays(GL_TRIANGLES, 0, 3);

        glfwSwapBuffers(window);
    }
}
