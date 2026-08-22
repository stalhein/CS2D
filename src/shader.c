#include "shader.h"

#include <glad/glad.h>

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "log.h"

char *open_file(const char *path)
{
    FILE *file = fopen(path, "rb");
    if (!file)
    {
        LOG_ERROR("Failed to open file.");
        return NULL;
    }

    fseek(file, 0, SEEK_END);
    long size = ftell(file);
    rewind(file);

    if (size < 0)
    {
        LOG_ERROR("File empty.");
        fclose(file);
        return NULL;
    }

    char *buffer = malloc((size_t)size + 1);
    if (!buffer)
    {
        LOG_ERROR("Malloc failed.");
        fclose(file);
        return NULL;
    }

    size_t bytesRead = fread(buffer, 1, (size_t)size, file);
    fclose(file);

    if (bytesRead != (size_t)size)
    {
        free(buffer);
        return NULL;
    }

    buffer[size] = '\0';

    return buffer;
}

void check_errors(Shader ID, char *type)
{
    GLint success;
    GLchar infoLog[512];

    if (strcmp(type, "PROGRAMME") != 0)
    {
        glGetShaderiv(ID, GL_COMPILE_STATUS, &success);
        if (!success)
        {
            glGetShaderInfoLog(ID, 512, NULL, infoLog);
            printf("ERROR::SHADER_COMPILATION_ERROR of type: %s\n%s\n", type, infoLog);
        }
    }
    else
    {
        glGetProgramiv(ID, GL_LINK_STATUS, &success);
        if (!success)
        {
            glGetProgramInfoLog(ID, 512, NULL, infoLog);
            printf("ERROR::PROGRAMME_LINKING_ERROR\n%s\n", infoLog);
        }
    }
}

Shader shader_new(char *vertexPath, char *fragmentPath)
{
    char *vertexString = open_file(vertexPath);
    if (!vertexString)
    {
        return 0;
    }
    char *fragmentString = open_file(fragmentPath);
    if (!fragmentString)
    {
        return 0;
    }

    GLuint vertex;
    GLuint fragment;

    vertex = glCreateShader(GL_VERTEX_SHADER);
    glShaderSource(vertex, 1, (const GLchar * const *)&vertexString, NULL);
    glCompileShader(vertex);
    check_errors(vertex, "VERTEX");

    fragment = glCreateShader(GL_FRAGMENT_SHADER);
    glShaderSource(fragment, 1, (const GLchar * const *)&fragmentString, NULL);
    glCompileShader(fragment);
    check_errors(fragment, "FRAGMENT");
    
    GLuint ID = glCreateProgram();
    glAttachShader(ID, vertex);
    glAttachShader(ID, fragment);
    glLinkProgram(ID);
    check_errors(ID, "PROGRAMME");

    free(vertexString);
    free(fragmentString);
    glDeleteShader(vertex);
    glDeleteShader(fragment);

    return ID;
}

void shader_destroy(Shader instance)
{
    glDeleteProgram(instance);
}

GLint uniform_location(Shader instance, const char *name)
{
    return glGetUniformLocation(instance, name);
}

void shader_use(Shader instance)
{
    glUseProgram(instance);
}

void shader_set_int(Shader instance, const char *name, int value)
{
    glUniform1i(uniform_location(instance, name), value);
}

void shader_set_float(Shader instance, const char *name, float value)
{
    glUniform1f(uniform_location(instance, name), value);
}

void shader_set_vec3(Shader instance, const char *name, vec3s value)
{
    glUniform3fv(uniform_location(instance, name), 1, value.raw);
}

void shader_set_mat4(Shader instance, const char *name, mat4s value)
{
    glUniformMatrix4fv(uniform_location(instance, name), 1, GL_FALSE, (float *)&value);
}
