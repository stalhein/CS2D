#version 330 core

layout (location = 0) in vec3 aPos;

uniform mat4 uPV;

void main() {
    gl_Position = uPV * vec4(aPos, 1.0f);
}
