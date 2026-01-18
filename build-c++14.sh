#!/bin/bash
##############################################################################
# build-c++14.sh - Decryptix Game Engine C++14 Build Script
#
# This script builds the project using the C++14 standard.
#
# C++14 Standard: ISO/IEC 14882:2014 (Minor update to C++11)
#
# New C++14 Features Available:
#   ✓ auto return types (function return type deduction)
#   ✓ Generic lambdas (auto parameters in lambdas)
#   ✓ Variable templates
#   ✓ Relaxed constexpr restrictions
#   ✓ Aggregate initialization improvements
#   ✓ std::make_unique
#   ✓ Improved template support
#   ✓ Binary literals (0b1010)
#   ✓ Digit separators (1'000'000)
#   ✓ [[deprecated]] attribute
#
# Compiler Requirements:
#   - GCC 5.0+ (2015)
#   - Clang 3.4+ (2013)
#   - MSVC 2015+ (Visual Studio 2015)
#   - Apple Clang 6.1+ (Xcode 6.1)
#
# Usage:
#   ./build-c++14.sh          # Build in debug mode
#   ./build-c++14.sh release  # Build in release mode
#   ./build-c++14.sh verbose  # Build with verbose output
#   ./build-c++14.sh clean    # Clean build directory
#
# Migration Notes from C++11:
#   1. Use auto for function return types
#   2. Use generic lambdas for more flexible code
#   3. Use std::make_unique instead of std::make_shared
#   4. Utilize constexpr more extensively
#   5. Use relaxed constexpr rules for better optimization
#   6. Use [[deprecated]] for deprecation warnings
#   7. Use binary literals for bitwise operations (0b1010)
#
##############################################################################

set -e  # Exit on any error

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUILD_DIR="${SCRIPT_DIR}/build-c++14"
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
        echo -e "${BLUE}Cleaning C++14 build directory...${NC}"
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
echo -e "${BLUE}Step 2/6: Creating C++14 build directory...${NC}"
mkdir -p "${BUILD_DIR}"
cd "${BUILD_DIR}"

##############################################################################
# Step 3: Create CMakeLists.txt for C++14
##############################################################################
echo -e "${BLUE}Step 3/6: Creating C++14-specific CMakeLists.txt...${NC}"

cat > "${BUILD_DIR}/CMakeLists.txt" << 'EOFCMAKE'
cmake_minimum_required(VERSION 3.10)
project(Chap5-CXX14 CXX)

# Force C++14 standard
set(CMAKE_CXX_STANDARD 14)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# C++14 specific compiler flags
if(MSVC)
    add_compile_options(/W4)
    add_compile_options(/permissive-)  # Stricter standards compliance
    add_compile_options(/std:c++14)
else()
    add_compile_options(-Wall -Wextra -pedantic)
    add_compile_options(-Wdeprecated-declarations)  # Warn about deprecated features
    add_compile_options(-Wshadow)  # Warn about variable shadowing
    add_compile_options(-Wold-style-cast)  # Warn about C-style casts
    add_compile_options(-Wconversion)  # Warn about type conversions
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
add_executable(Chap5-cxx14 ${SOURCES})

# Set output directory
set_target_properties(Chap5-cxx14 PROPERTIES
    RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}"
)

# Link against standard libraries
target_link_libraries(Chap5-cxx14 PRIVATE m)  # Link math library
EOFCMAKE

echo -e "${GREEN}C++14 CMakeLists.txt created.${NC}"

##############################################################################
# Step 4: Configure with CMake
##############################################################################
echo -e "${BLUE}Step 4/6: Configuring CMake for C++14...${NC}"

cmake -DCMAKE_BUILD_TYPE="${BUILD_TYPE}" \
      -DCMAKE_CXX_COMPILER="${COMPILER}" \
      -DCMAKE_CXX_STANDARD=14 \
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
echo -e "${BLUE}Step 5/6: Building project (C++14)...${NC}"

if [ -n "${VERBOSE_FLAG}" ]; then
    make ${VERBOSE_FLAG} 2>&1 | tee build-c++14.log
else
    make 2>&1 | tee build-c++14.log
fi

if [ $? -ne 0 ]; then
    echo -e "${RED}Build failed! Check build-c++14.log for details.${NC}"
    exit 1
fi

echo -e "${GREEN}Build successful!${NC}"

##############################################################################
# Step 6: Verify executable
##############################################################################
echo -e "${BLUE}Step 6/6: Verifying executable...${NC}"

if [ ! -f "${BUILD_DIR}/Chap5-cxx14" ]; then
    echo -e "${RED}Error: Executable not found at ${BUILD_DIR}/Chap5-cxx14${NC}"
    exit 1
fi

EXEC_SIZE=$(stat -f%z "${BUILD_DIR}/Chap5-cxx14" 2>/dev/null || stat -c%s "${BUILD_DIR}/Chap5-cxx14" 2>/dev/null)

echo -e "${GREEN}Executable verified:${NC}"
echo -e "  Path: ${BUILD_DIR}/Chap5-cxx14"
echo -e "  Size: ${EXEC_SIZE} bytes"

##############################################################################
# Display summary
##############################################################################
echo ""
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}C++14 Build Complete!${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "C++ Standard:        ${YELLOW}C++14 (ISO/IEC 14882:2014)${NC}"
echo -e "Build Type:          ${YELLOW}${BUILD_TYPE}${NC}"
echo -e "Compiler:            ${YELLOW}${COMPILER}${NC}"
echo -e "Build Directory:     ${YELLOW}${BUILD_DIR}${NC}"
echo -e "Executable:          ${YELLOW}${BUILD_DIR}/Chap5-cxx14${NC}"
echo ""

echo -e "${CYAN}New C++14 Features (in addition to C++11):${NC}"
echo -e "  ✓ auto return types (function return type deduction)"
echo -e "  ✓ Generic lambdas (auto parameters in lambdas)"
echo -e "  ✓ Variable templates"
echo -e "  ✓ Relaxed constexpr restrictions"
echo -e "  ✓ Aggregate initialization improvements"
echo -e "  ✓ std::make_unique for safe memory allocation"
echo -e "  ✓ Binary literals (0b1010)"
echo -e "  ✓ Digit separators (1'000'000)"
echo -e "  ✓ [[deprecated]] attribute for deprecation warnings"
echo ""

echo -e "${BLUE}To run the game (C++14):${NC}"
echo -e "  ${YELLOW}${BUILD_DIR}/Chap5-cxx14${NC}"
echo ""
echo -e "${BLUE}To build in other standards:${NC}"
echo -e "  ${YELLOW}./build.sh${NC}"               "(C++98 - maximum compatibility)"
echo -e "  ${YELLOW}./build-c++11.sh${NC}"         "(C++11 - modern features)"
echo -e "  ${YELLOW}./build-c++17.sh${NC}"         "(C++17 - latest features)"
echo ""

echo -e "${GREEN}C++14 build script completed successfully!${NC}"
