//
// Created by low on 7/20/26.
//

#pragma once
#include <functional>
//#include <string_view>

#include "Color.hpp"
#include "Commands.hpp"
#include "../../internal/Envy/ENGINE/Core.hpp"

namespace Envy 
{
    class AppBuilder
    {
    public:
        AppBuilder() = default;
        ~AppBuilder() = default;

        AppBuilder set_window(const std::string &name, int width, int height, const Color &color);
        AppBuilder add_startup_system(std::function<void (Commands&)> func);
        AppBuilder add_system(std::function<void (Commands&)> func);

        void run();
    private:
        Core core;
        Envy::World world;
        Commands commands;
    };

}

