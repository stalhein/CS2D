
module maths.trigonometric;

import std.math : PI;
import std.traits : isFloatingPoint;

T radians(T)(T degrees) if (isFloatingPoint!T)
{
    return degrees / 180 * PI;
}

T degrees(T)(T radians) if (isFloatingPoint!T)
{
    return radians / PI * 180;
}
