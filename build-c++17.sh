#!/bin/bash
##############################################################################
# build-c++17.sh - Decryptix Game Engine C++17 Build Script
#
# This script builds the project using the C++17 standard.
#
# C++17 Standard: ISO/IEC 14882:2017 (Major revision to C++14)
#
# New C++17 Features Available:
#   ✓ Structured bindings (auto [x, y] = pair)
#   ✓ if constexpr (compile-time if statements)
#   ✓ Fold expressions (variadic templates)
#   ✓ Nested namespaces (namespace a::b::c)
#   ✓ std::string_view (non-owning string references)
#   ✓ std::optional (nullable types)
#   ✓ std::variant (type-safe unions)
#   ✓ std::any (type-safe void*)
#   ✓ Filesystem library (std::filesystem)
#   ✓ Parallel algorithms (std::execution policies)
#   ✓ std::byte (proper byte type)
#   ✓ std::from_chars/to_chars (safer number conversion)
#
# Compiler Requirements:
#   - GCC 7.0+ (2017)
#   - Clang 5.0+ (2017)
#   - MSVC 2017+ (Visual Studio 2017)
#   - Apple Clang 10.0+ (Xcode 10.0)
#
# Usage:
#   ./build-c++17.sh          # Build in debug mode
#   ./build-c++17.sh release  # Build in release mode
#   ./build-c++17.sh verbose  # Build with verbose output
#   ./build-c++17.sh clean    # Clean build directory
#
# Migration Notes from C++14:
#   1. Use structured bindings for multiple return values
#   2. Use std::optional instead of bool status codes
#   3. Use std::variant for type-safe unions
#   4. Use std::string_view for string parameters
#   5. Use if constexpr for template compile-time decisions
#   6. Use std::filesystem for file operations
#   7. Use nested namespace declaration (namespace a::b::c)
#
##############################################################################

set -e  # Exit on any error

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m'

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUILD_DIR="${SCRIPT_DIR}/build-c++17"
SOURCE_DIR="${SCRIPT_DIR}/src"
BUILD_TYPE="${1:-Debug}"
VERBOSE_FLAG=""

# Normalize build type
case "${BUILD_TYPE,,}" in
    debug)
        BUILD_TYPE="Debug"
        ;;
    release)
        BUILD_TYPE="Release"
        ;;
    verbose)
        BUILD_TYPE="Debug"
        VERBOSE_FLAG="VERBOSE=1"
        ;;
    clean)
        echo -e "${BLUE}Cleaning C++17 build directory...${NC}"
        rm -rf "${BUILD_DIR}"
        echo -e "${GREEN}Clean complete.${NC}"
        exit 0
        ;;
    *)
        echo -e "${YELLOW}Unknown build type: ${BUILD_TYPE}${NC}"
        echo "Usage: $0 [debug|release|verbose|clean]"
        exit 1
        ;;
esac

##############################################################################
# Step 1: Detect compiler
##############################################################################
echo -e "${BLUE}Step 1/6: Detecting compiler...${NC}"

COMPILER=""
if command -v clang++ &> /dev/null; then
    COMPILER="clang++"
elif command -v g++ &> /dev/null; then
    COMPILER="g++"
else
    echo -e "${RED}Error: No C++ compiler found (g++ or clang++ required)${NC}"
    exit 1
fi

echo -e "${YELLOW}Detected compiler: ${COMPILER}${NC}"

# Check compiler version
COMPILER_VERSION=$(${COMPILER} -dumpversion 2>/dev/null || ${COMPILER} --version | head -1)
echo -e "${YELLOW}Compiler version: ${COMPILER_VERSION}${NC}"

##############################################################################
# Step 2: Create build directory
##############################################################################
echo -e "${BLUE}Step 2/6: Creating C++17 build directory...${NC}"
mkdir -p "${BUILD_DIR}"
cd "${BUILD_DIR}"

##############################################################################
# Step 3: Create CMakeLists.txt for C++17
##############################################################################
echo -e "${BLUE}Step 3/6: Creating C++17-specific CMakeLists.txt...${NC}"

cat > "${BUILD_DIR}/CMakeLists.txt" << 'EOFCMAKE'
cmake_minimum_required(VERSION 3.10)
project(Chap5-CXX17 CXX)

# Force C++17 standard with latest features
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# C++17 specific compiler flags with aggressive optimization
if(MSVC)
    add_compile_options(/W4)
    add_compile_options(/permissive-)  # Strictest standards compliance
    add_compile_options(/std:c++latest)  # Use latest C++ standard
    add_compile_options(/O2)  # Optimization flag for MSVC
else()
    add_compile_options(-Wall -Wextra -pedantic)
    add_compile_options(-Wdeprecated-declarations)
    add_compile_options(-Wshadow)
    add_compile_options(-Wold-style-cast)
    add_compile_options(-Wconversion)
    add_compile_options(-Wsign-conversion)
    add_compile_options(-Wlogical-op)
    add_compile_options(-Wnull-dereference)
    add_compile_options(-O3)  # Aggressive optimization
endif()

# Include directories
include_directories(${CMAKE_CURRENT_SOURCE_DIR}/../src/Chap5)

# Source files
set(SOURCES
    ../src/Chap5/Zebdef0514.h
    ../src/Chap5/Zebgame0514.h
    ../src/Chap5/Zebgame0514.cpp
    ../src/Chap5/ZebDRIVER.cpp
)

# Create executable
add_executable(Chap5-cxx17 ${SOURCES})

# Set output directory
set_target_properties(Chap5-cxx17 PROPERTIES
    RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}"
)

# Link against standard libraries including filesystem
target_link_libraries(Chap5-cxx17 PRIVATE m)  # Link math library
if(NOT MSVC)
    target_link_libraries(Chap5-cxx17 PRIVATE stdc++fs)  # Filesystem library for older GCC
endif()
EOFCMAKE

echo -e "${GREEN}C++17 CMakeLists.txt created.${NC}"

##############################################################################
# Step 4: Configure with CMake
##############################################################################
echo -e "${BLUE}Step 4/6: Configuring CMake for C++17...${NC}"

cmake -DCMAKE_BUILD_TYPE="${BUILD_TYPE}" \
      -DCMAKE_CXX_COMPILER="${COMPILER}" \
      -DCMAKE_CXX_STANDARD=17 \
      -DCMAKE_CXX_STANDARD_REQUIRED=ON \
      . 2>&1

if [ $? -ne 0 ]; then
    echo -e "${RED}CMake configuration failed!${NC}"
    exit 1
fi

echo -e "${GREEN}CMake configuration successful.${NC}"

##############################################################################
# Step 5: Build the project
##############################################################################
echo -e "${BLUE}Step 5/6: Building project (C++17)...${NC}"

if [ -n "${VERBOSE_FLAG}" ]; then
    make ${VERBOSE_FLAG} 2>&1 | tee build-c++17.log
else
    make 2>&1 | tee build-c++17.log
fi

if [ $? -ne 0 ]; then
    echo -e "${RED}Build failed! Check build-c++17.log for details.${NC}"
    exit 1
fi

echo -e "${GREEN}Build successful!${NC}"

##############################################################################
# Step 6: Verify executable
##############################################################################
echo -e "${BLUE}Step 6/6: Verifying executable...${NC}"

if [ ! -f "${BUILD_DIR}/Chap5-cxx17" ]; then
    echo -e "${RED}Error: Executable not found at ${BUILD_DIR}/Chap5-cxx17${NC}"
    exit 1
fi

EXEC_SIZE=$(stat -f%z "${BUILD_DIR}/Chap5-cxx17" 2>/dev/null || stat -c%s "${BUILD_DIR}/Chap5-cxx17" 2>/dev/null)

echo -e "${GREEN}Executable verified:${NC}"
echo -e "  Path: ${BUILD_DIR}/Chap5-cxx17"
echo -e "  Size: ${EXEC_SIZE} bytes"

##############################################################################
# Display summary
##############################################################################
echo ""
echo -e "${MAGENTA}═══════════════════════════════════════════════════════════${NC}"
echo -e "${MAGENTA}C++17 Build Complete! (Modern C++)${NC}"
echo -e "${MAGENTA}═══════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "C++ Standard:        ${YELLOW}C++17 (ISO/IEC 14882:2017)${NC}"
echo -e "Build Type:          ${YELLOW}${BUILD_TYPE}${NC}"
echo -e "Compiler:            ${YELLOW}${COMPILER}${NC}"
echo -e "Build Directory:     ${YELLOW}${BUILD_DIR}${NC}"
echo -e "Executable:          ${YELLOW}${BUILD_DIR}/Chap5-cxx17${NC}"
echo ""

echo -e "${CYAN}New C++17 Features (in addition to C++11/C++14):${NC}"
echo -e "  ✓ Structured bindings (auto [x, y] = pair)"
echo -e "  ✓ if constexpr (compile-time if statements)"
echo -e "  ✓ Fold expressions (variadic templates)"
echo -e "  ✓ Nested namespaces (namespace a::b::c)"
echo -e "  ✓ std::string_view (non-owning string references)"
echo -e "  ✓ std::optional (nullable types)"
echo -e "  ✓ std::variant (type-safe unions)"
echo -e "  ✓ std::any (type-safe void*)"
echo -e "  ✓ Filesystem library (std::filesystem)"
echo -e "  ✓ Parallel algorithms (std::execution policies)"
echo -e "  ✓ std::byte (proper byte type)"
echo -e "  ✓ std::from_chars/to_chars (safer number conversion)"
echo ""

echo -e "${BLUE}To run the game (C++17 - Modern C++):${NC}"
echo -e "  ${YELLOW}${BUILD_DIR}/Chap5-cxx17${NC}"
echo ""
echo -e "${BLUE}To build in other standards:${NC}"
echo -e "  ${YELLOW}./build.sh${NC}"               "(C++98 - maximum compatibility)"
echo -e "  ${YELLOW}./build-c++11.sh${NC}"         "(C++11 - modern features)"
echo -e "  ${YELLOW}./build-c++14.sh${NC}"         "(C++14 - enhanced features)"
echo ""

echo -e "${MAGENTA}⭐ This is the LATEST standard with modern C++ best practices!${NC}"
echo -e "${MAGENTA}   Consider using C++17 for new development.${NC}"
echo ""

echo -e "${GREEN}C++17 build script completed successfully!${NC}"
