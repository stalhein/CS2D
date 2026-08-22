cmake_minimum_required(VERSION 3.10)

project(CS2D)

set(CMAKE_C_STANDARD 99)
set(CMAKE_C_STANDARD_REQUIRED true)
set(CMAKE_EXPORT_COMPILE_COMMANDS true)

# Get dependencies
include(FetchContent)

message(STATUS "Fetching GLFW...")
FetchContent_Declare(
    glfw 
    GIT_REPOSITORY https://github.com/glfw/glfw.git
    GIT_TAG 3.5.1
)
FetchContent_MakeAvailable(glfw)

message(STATUS "Fetching CGLM...")
FetchContent_Declare(
    cglm
    GIT_REPOSITORY https://github.com/recp/cglm.git
    GIT_TAG v0.9.6
)
option(CGLM_USE_C99 "" ON)
FetchContent_MakeAvailable(cglm)


add_executable(CS2D
    src/camera.c
    src/main.c 
    src/glfw_instance.c
    src/floor.c
    src/log.c
    src/shader.c
    src/window.c
    external/glad/src/glad.c
)

target_include_directories(CS2D PRIVATE
    include 
    external/glad/include 
)

target_link_libraries(CS2D PRIVATE
  glfw
  cglm
)

add_custom_target(run
    COMMAND CS2D
    DEPENDS CS2D
    WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
)
