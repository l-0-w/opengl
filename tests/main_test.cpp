// #include <Envy/Core.hpp>
#include <Envy/Core.hpp>

void start_system(Envy::Commands &cmd)
{
    cmd.send_event(Envy::EVENTS::ChangeColorEvent{Envy::Color::GREEN()});
}

void loop_system(Envy::Commands &cmd)
{
    cmd.send_event(Envy::EVENTS::ChangeColorEvent{Envy::Color{0.25, 0.15, 0.92, 1.0}});
}

int main()
{
    Envy::AppBuilder app1{};

    app1
        .set_window("Teste", 900, 900, Envy::Color::RED())
        .add_startup_system(start_system)
        .add_system(loop_system)
        .run();

    return 0;
}