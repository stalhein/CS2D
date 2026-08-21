
module camera;

import maths;
import std.math : sin, cos;

enum MOVE
{
    FORWARD,
    BACKWARD,
    RIGHT,
    LEFT,
    UP,
    DOWN
};

struct Camera
{
    Vec3f position, front, frontXZ, up, right, worldUp;
    float yaw, pitch, speed, sensitivity;

    this(Vec3f position, float pitch, float yaw)
    {
        this.position = position;
        this.worldUp = Vec3f(0.0f, 1.0f, 0.0f);
        this.up = this.worldUp;
        this.speed = 20;
        this.sensitivity = 0.1f;

        this.pitch = pitch;
        this.yaw = yaw;
        this.front = Vec3f(0.0f, 1.0f, 0.0f);
        this.frontXZ = Vec3f(0.0f);

        updateCameraVectors();
    }

    Mat4f getViewMatrix()
    {
        return lookAt(position, position + front, up);
    }

    void move(MOVE direction, float deltaTime)
    {
        float s = speed * deltaTime;

        switch (direction)
        {
            case MOVE.FORWARD:
                position += frontXZ * s;
                break;
            case MOVE.BACKWARD:
                position -= frontXZ * s;
                break;
            case MOVE.UP:
                position.y += s;
                break;
            case MOVE.DOWN:
                position.y -= s;
                break;
            case MOVE.RIGHT:
                position += right * s;
                break;
            case MOVE.LEFT:
                position -= right * s;
                break;
            default:
                break;
        }
    }

    void rotate(float xoffset, float yoffset)
    {
        yaw += xoffset * sensitivity;
        pitch += yoffset * sensitivity;

        if (pitch > 89.0f)  pitch = 89.0f;
        else if (pitch < -89.0f) pitch = -89.0f;

        updateCameraVectors();
    }

    private void updateCameraVectors()
    {
        float yaw_r = radians(yaw);
        float pitch_r = radians(pitch);

        front.x = cos(yaw_r) * cos(pitch_r);
        front.y = 0.0f;
        front.z = sin(yaw_r) * cos(pitch_r);

        frontXZ = normalise(front);

        front.y = sin(pitch_r);

        front = normalise(front);

        right = normalise(cross(front, worldUp));
        up = normalise(cross(right, front));
    }
}
