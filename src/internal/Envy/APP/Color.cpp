//
// Created by low on 7/21/26.
//

#include "../public/Envy//Color.hpp"


std::array<float, 4> Envy::Color::rgba() const
{
    return std::array<float, 4>{r, g, b, a};
}
