#include "./Geometria.hpp"
#include "Vec.hpp"
#include <cmath>



Envy::Math::Vec3 
    Envy::Math::normalize(Vec3 value)
    {
        float vec_len = Envy::Math::length(value);
        return (value / vec_len);
    }

float Envy::Math::length(Vec3 value)
{
    float result = (value.x * value.x) + (value.y * value.y) + (value.z * value.z);
    return std::sqrt(result);
}