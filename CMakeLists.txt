cmake_minimum_required(VERSION 3.25)

project(Envy
    VERSION 1.0
    LANGUAGES C CXX
)

# 1. Standard & Export Commands
set(CMAKE_CXX_STANDARD 26)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Dependências estáticas: o executável não precisa levar DLLs junto
set(BUILD_SHARED_LIBS OFF)

# 2. Find/Download Dependencies
# OpenGL vem direto do Sistema Operacional
find_package(OpenGL REQUIRED)

include(FetchContent)

# Baixa o GLFW automaticamente, sem precisar ter ele instalado no PC
FetchContent_Declare(
    glfw
    GIT_REPOSITORY https://github.com/glfw/glfw.git
    GIT_TAG 3.3.8
)
set(GLFW_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
set(GLFW_BUILD_TESTS OFF CACHE BOOL "" FORCE)
set(GLFW_BUILD_DOCS OFF CACHE BOOL "" FORCE)
FetchContent_MakeAvailable(glfw)

# Baixa o GLM automaticamente
FetchContent_Declare(
    glm
    GIT_REPOSITORY https://github.com/g-truc/glm.git
    GIT_TAG 1.0.3
)
set(GLM_BUILD_TESTS OFF CACHE BOOL "" FORCE)
set(GLM_BUILD_DOCS OFF CACHE BOOL "" FORCE)
set(GLM_BUILD_INSTALL OFF CACHE BOOL "" FORCE)
FetchContent_MakeAvailable(glm)

# 3. Automatic File Discovery (Pegar APENAS os arquivos da ENGINE)
file(GLOB_RECURSE ENGINE_SOURCES
    CONFIGURE_DEPENDS
    "src/internal/Envy/ENGINE/*.cpp"
    "src/internal/Envy/ENGINE/*.hpp"
    "src/internal/Envy/ENGINE/*.h"
)


file(GLOB_RECURSE APP_SOURCES
    CONFIGURE_DEPENDS
    "src/public/Envy/*.cpp"
    "src/public/Envy/*.hpp"
    "src/public/Envy/*.h"
    "src/internal/Envy/APP/*.cpp"
    "src/internal/Envy/APP/*.hpp"
    "src/internal/Envy/APP/*.h"
)

FetchContent_Declare(
  assimp
  GIT_REPOSITORY https://github.com/assimp/assimp.git
  GIT_TAG        v6.0.6
  GIT_SHALLOW    TRUE
)

set(ASSIMP_BUILD_TESTS OFF CACHE BOOL "" FORCE)
set(ASSIMP_WARNINGS_AS_ERRORS OFF CACHE BOOL "" FORCE)
set(ASSIMP_INSTALL OFF CACHE BOOL "" FORCE)
set(ASSIMP_BUILD_ZLIB ON CACHE BOOL "Build zlib from source" FORCE)
set(ASSIMP_BUILD_MINIZIP ON CACHE BOOL "Build minizip from source" FORCE)

FetchContent_MakeAvailable(assimp)

# =======================================================
# 4. CRIAR A BIBLIOTECA ESTÁTICA
# =======================================================
add_library(EnvyEngine STATIC
    ${ENGINE_SOURCES}
    ${APP_SOURCES}
    lib/GLAD/glad.c
)

# PUBLIC: Torna os diretórios de include disponíveis para outros projetos
target_include_directories(EnvyEngine PUBLIC
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/src/public>
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/lib/GLAD>
)

target_compile_definitions(EnvyEngine PUBLIC GLFW_INCLUDE_NONE)

# PUBLIC: Todos que usarem 'opengl_engine' também herdarão glfw, OpenGL e glm automaticamente!
target_link_libraries(EnvyEngine PUBLIC
    glfw
    OpenGL::GL
    glm::glm
)
target_link_libraries(EnvyEngine PRIVATE assimp)


if(NOT WIN32)
    find_package(Threads REQUIRED)
    target_link_libraries(EnvyEngine PUBLIC Threads::Threads ${CMAKE_DL_LIBS})
endif()


if(MINGW)
    target_link_libraries(EnvyEngine PUBLIC stdc++exp)
endif()

target_compile_definitions(EnvyEngine PUBLIC
    RESOURCE_DIR="res/"
)
# =======================================================
# 5. TESTES
# =======================================================

option(ENVY_BUILD_TESTS "Compila os testes da engine" ${PROJECT_IS_TOP_LEVEL})

if(ENVY_BUILD_TESTS)
    enable_testing()
    add_subdirectory(tests)
endif()