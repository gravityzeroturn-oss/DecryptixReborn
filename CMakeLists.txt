cmake_minimum_required(VERSION 3.10)
project(Chap5)

set(CMAKE_CXX_STANDARD 98)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Include source files from src/Chap5
add_executable(Chap5
    src/Chap5/ZebDRIVER.cpp
    src/Chap5/Zebgame0514.cpp
)

target_include_directories(Chap5 PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/src/Chap5)

# Function to add a chapter executable
function(add_chapter_executable chapter_name)
    add_executable(${chapter_name}
        src/${chapter_name}/ZebDRIVER.cpp
        src/${chapter_name}/Zebgame0514.cpp
    )
    target_include_directories(${chapter_name} PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/src/${chapter_name})
endfunction()

# Example usage for future chapters (uncomment as needed)
# add_chapter_executable(Chap6)
# add_chapter_executable(Chap7)
# ... up to Chap14