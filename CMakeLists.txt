cmake_minimum_required(VERSION 3.21)

project(Malevolence_and_Benevolence LANGUAGES C)


#Compiler Configuration
set(CMAKE_C_STANDARD 17)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)


#External Dependencies
find_package(SDL3 CONFIG REQUIRED)
find_package(Vulkan REQUIRED)
find_program(GLSLC_EXECUTABLE NAMES glslc REQUIRED)


#Executable
add_executable(Malevolence_and_Benevolence WIN32
        main.c
        rendering.c
        helpers.c
        physics.c
)
target_compile_options(Malevolence_and_Benevolence PRIVATE
        -Wall       
)
target_compile_definitions(Malevolence_and_Benevolence PRIVATE
    $<$<CONFIG:Debug>:ENGINE_ENABLE_VULKAN_VALIDATION=1>
)
target_link_libraries(Malevolence_and_Benevolence PRIVATE
        SDL3::SDL3
        Vulkan::Vulkan
        m        
) 


#Shader Compilation
set(SHADER_FILES
    shader.vert
    shader.frag    
)
set(SPIRV_FILES)

foreach(SHADER IN LISTS SHADER_FILES)
    set(SHADER_SOURCE "${CMAKE_CURRENT_SOURCE_DIR}/${SHADER}")
    set(SHADER_OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/${SHADER}.spv")
    add_custom_command(
        OUTPUT "${SHADER_OUTPUT}"
        COMMAND "${GLSLC_EXECUTABLE}"
                "${SHADER_SOURCE}"
                -o "${SHADER_OUTPUT}"
        DEPENDS "${SHADER_SOURCE}"
        COMMENT "Compiling shader: ${SHADER}"
        VERBATIM
    )
    list(APPEND SPIRV_FILES "${SHADER_OUTPUT}")
endforeach()

add_custom_target(compile_shaders
    DEPENDS ${SPIRV_FILES}
)
add_dependencies(Malevolence_and_Benevolence compile_shaders)
