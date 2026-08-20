
module vec;

import std.math : sqrt;
import std.traits : isFloatingPoint;

struct Vec3(T)
{
    T x, y, z;

    this(T x, T y, T z)
    {
        this.x = x;
        this.y = y;
        this.z = z;
    }

    Vec3 opUnary(string op)() const if (op == "-")
    {
        return Vec3(-x, -y, -z);
    }

    Vec3 opBinary(string op)(Vec3 rhs) const if (op == "+" || op == "-")
    {
        static if (op == "+") return Vec3(x + rhs.x, y + rhs.y, z + rhs.z);
        else return Vec3(x - rhs.x, y - rhs.y, z - rhs.z);
    }

    Vec3 opBinary(string op)(T scalar) const if (op == "*" || op == "/")
    {
        static if (op == "*") return Vec3(x * scalar, y * scalar, z * scalar);
        else return Vec3(x / scalar, y / scalar, z / scalar);
    }

    void opOpAssign(string op)(Vec3 rhs) if (op == "+" || op == "-" || op == "*" || op == "/")
    {
        mixin("x "~op~"= rhs.x;");
        mixin("y "~op~"= rhs.y;");
        mixin("z "~op~"= rhs.z;");
    }
}

alias Vec3f = Vec3!float;
alias Vec3i = Vec3!int;

T dot(T)(Vec3!T a, Vec3!T b)
{
    return a.x*b.x + a.y*b.y + a.z*b.z;
}

alias lengthSquared = dot;

T length(T)(Vec3!T a)
{
    return sqrt(dot(a));
}

Vec3!T cross(T)(Vec3!T a, Vec3!T b)
{
    return Vec3!T(
        a.y*b.z - a.z*b.y,
        a.z*b.x - a.x*b.z,
        a.x*b.y - a.y*b.x
    );
}

Vec3!T normalise(T)(Vec3!T a) if (isFloatingPoint!T)
{
    T lengthSquared = ;
    if (T == cast(T) 0.0) return a;

    T length = sqrt(lengthSquared);

    return a / length;
}
