
module mat;

import std.math : tan;
import std.traits : isFloatingPoint;

struct Mat4(T)
{
    T[16] data;

    ref T opIndex(size_t row, size_t col)
    {
        return data[row * 4 + col];
    }

    T opIndex(size_t row, size_t col)
    {
        return data[row * 4 + col];
    }

    Mat!T opBinary(string op)(Mat4!T rhs) if (op == "*")
    {
        Mat4!T result;

        foreach(row; 0 .. 4)
        {
            foreach(col; 0 .. 4) 
            {
                foreach (k; 0 .. 4) {
                    result[row, col] += this[row, k] * rhs[k, col];
                }
            }
        }
    }
}

alias Mat4f = Mat4!float;
alias Mat4d = Mat4!double;

Mat4!T identity(T)() {
    Mat4!T mat;
    foreach (i; 0 .. 4) mat[i, i] = T(1);
    return mat;
}

Mat4!T perspective(T)(T fov, T aspect, T near, T far) if (isFloatingPoint!T)
{
    T f = T(1) / tan(fov / T(2));

    Mat4!T result;

    result[0, 0] = f / aspect;
    result[1, 1] = f;
    result[2, 2] = (far + near) / (near - far);
    result[2, 3] = T(-1);
    result[3, 2] = (T(2) * far * near) / (near - far);

    return result;
}

Mat4!T lookAt(T)(Vec3!T eye, Vec3!T target, Vec3!T up) if (isFloatingPoint!T)
{
    auto f = normalise(target - eye);
    auto r = normalise(cross(f, up));
    auto u = cross(r, f);

    auto m = identity!T();

    m[0, 0] = r.x;
    m[0, 1] = r.y;
    m[0, 2] = r.z;
    m[0, 3] = -dot(r, eye);

    m[1, 0] = u.x;
    m[1, 1] = u.y;
    m[1, 2] = u.z;
    m[1, 3] = -dot(u, eye);

    m[2, 0] = -f.x;
    m[2, 1] = -f.y;
    m[2, 2] = -f.z;
    m[2, 3] = dot(f, eye);

    return m;
}
