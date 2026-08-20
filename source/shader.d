
module shader;

import std.stdio;

import bindbc.opengl;

import vec;
import mat;


class Shader
{
    private GLuint ID;

    this(const string vertexPath, const string fragmentPath) {
        auto vertexFile = File(vertexPath, "r");
        auto fragmentFile = File(fragmentPath, "r");
    }

    void use() {

    }


}
