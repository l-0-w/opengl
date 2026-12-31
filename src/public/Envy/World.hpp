#pragma once


#include <any>
#include <stdexcept>
#include <typeindex>
#include <unordered_map>

namespace Envy 
{
    class World {
    private:
        std::unordered_map<std::type_index, std::any> resources;

    public:
        World() = default;

        template<typename T>
        void insert_resource(T resource)
        {
            resources[std::type_index(typeid(T))] = std::move(resource);
        }

        template<typename T>
        T& get_resource()
        {
            auto idx = std::type_index(typeid(T));
            auto it = resources.find(idx);

            if (it == resources.end())
                throw std::logic_error("Erro ao buscar resource");

            return std::any_cast<T&>(it->second);
        }

        template<typename T>
        bool has_resource() const
        {
            const auto idx = std::type_index(typeid(T));
            return resources.contains(idx);
        }

    };


}