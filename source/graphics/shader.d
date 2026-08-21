
module graphics.shader;

import bindbc.opengl;
import std.file : readText;
import std.exception : enforce;
import std.string : toStringz, fromStringz;

import maths.vec;
import maths.mat;

class Shader
{
    GLuint id;

    this(string vertexPath, string fragmentPath)
    {
        auto vertexSource = readText(vertexPath);
        auto fragmentSource = readText(fragmentPath);
        
        GLuint vertex = compile(GL_VERTEX_SHADER, vertexSource);
        GLuint fragment = compile(GL_FRAGMENT_SHADER, fragmentSource);

        id = glCreateProgram();

        glAttachShader(id, vertex);
        glAttachShader(id, fragment);

        glLinkProgram(id);
        checkProgramme(id);

        glDeleteShader(vertex);
        glDeleteShader(fragment);
    }

    ~this()
    {
        if(id) glDeleteProgram(id);
    }

    void use() const
    {
        glUseProgram(id);
    }

    private GLuint compile(GLenum type, string source)
    {
        GLuint shader = glCreateShader(type);

        auto ptr = source.toStringz();
        glShaderSource(shader, 1, &ptr, null);
        glCompileShader(shader);

        checkShader(shader);

        return shader;
    }

    private void checkShader(GLuint shader)
    {
        GLint success;
        glGetShaderiv(shader, GL_COMPILE_STATUS, &success);
        if (!success)
        {
            char[1024] buffer;
            glGetShaderInfoLog(shader, buffer.length, null, buffer.ptr);
            throw new Exception(buffer.ptr.fromStringz.idup);
        }
    }

    private void checkProgramme(GLuint programme)
    {
        GLint success;
        glGetProgramiv(programme, GL_LINK_STATUS, &success);
        if(!success)
        {
            char[1024] buffer;
            glGetProgramInfoLog(programme, buffer.length, null, buffer.ptr);
            throw new Exception(buffer.ptr.fromStringz.idup);
        }
    }

    GLint uniform(string name) const
    {
        return glGetUniformLocation(id, name.toStringz());
    }

    void set(string name, int value)
    {
        glUniform1i(uniform(name), value);
    }

    void set(string name, float value)
    {
        glUniform1f(uniform(name), value);
    }

    void set(string name, Vec3f value)
    {
        glUniform3fv(uniform(name), 1, value.data.ptr);
    }

    void set(string name, Mat4f value)
    {
        glUniformMatrix4fv(uniform(name), 1, GL_FALSE, value.data.ptr);
    }
}
