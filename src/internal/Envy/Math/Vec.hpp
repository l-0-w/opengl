#pragma once


#include <cstddef>
namespace Envy 
{
    namespace Math 
    {

        template<typename T, std::size_t N>
        struct Vec;

        template<typename T>
        struct Vec<T, 2> 
        {
            T x{}, y{}; 
            
            Vec operator/(const float other) { return { x / other, y / other}; }        
        };

        template<typename T>
        struct Vec<T, 3> 
        {
            T x{}, y{}, z{}; 

            Vec operator/(const float other) { return { x / other, y / other, z / other }; }        
        };

        template<typename T>
        struct Vec<T, 4> 
        {
            T x{}, y{}, z{}, w{} ;

            Vec operator/(const float other) { return { x / other, y / other, z / other, w / other }; }        
        };


        using Vec2 = Vec<float, 2>;
        using Vec3 = Vec<float, 3>;
        using Vec4 = Vec<float, 4>;
    }
    
}