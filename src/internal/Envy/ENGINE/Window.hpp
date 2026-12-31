#pragma once

#include <string>
#include <GLFW/glfw3.h>

#include "../../../public/Envy/Color.hpp"


class Window
    {
        public:
            Window();
            Window(int width, int height, std::string title, const Envy::Color color);
            ~Window() = default;

            void swapBuffers() const;
            [[nodiscard]] GLFWwindow* getRawWindow() const;

            void set_name(const std::string &name);
            void set_dimensions(int width, int height);
            void set_color(const Envy::Color &color);

            [[nodiscard]] std::string_view get_name() const noexcept;
            [[nodiscard]] Envy::Color get_color() const noexcept;
        private:
            GLFWwindow* rawWindow;

            static void framebuffer_size_callback(GLFWwindow* window, int width, int height);
            static bool initGLFW();

            int WIDTH = 800;
            int HEIGHT = 600;

            Envy::Color COLOR = Envy::Color::BLACK();

            std::string TITLE = "opengl";
    };
