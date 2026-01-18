#!/bin/bash
##############################################################################
# build-c++11.sh - Decryptix Game Engine C++11 Build Script
#
# This script builds the project using the C++11 standard.
# 
# C++11 Standard: ISO/IEC 14882:2011 (First major revision to C++98)
#
# New C++11 Features Available:
#   ✓ auto keyword (automatic type deduction)
#   ✓ nullptr (null pointer literal)
#   ✓ Range-based for loops
#   ✓ Lambda expressions
#   ✓ Move semantics
#   ✓ override and final keywords
#   ✓ constexpr for compile-time evaluation
#   ✓ Smart pointers (unique_ptr, shared_ptr)
#   ✓ std::thread for multi-threading
#   ✓ Uniform initialization
#
# Compiler Requirements:
#   - GCC 4.8+ (2013)
#   - Clang 3.3+ (2013)
#   - MSVC 2013+ (Visual Studio 2013)
#   - Apple Clang 6.0+ (Xcode 6.0)
#
# Usage:
#   ./build-c++11.sh          # Build in debug mode
#   ./build-c++11.sh release  # Build in release mode
#   ./build-c++11.sh verbose  # Build with verbose output
#   ./build-c++11.sh clean    # Clean build directory
#
# Migration Notes from C++98:
#   1. Consider replacing C-style string handling with std::string
#   2. Replace new/delete with std::unique_ptr/std::shared_ptr
#   3. Use auto for complex type names
#   4. Replace old-style casts with C++ casts (static_cast, etc.)
#   5. Consider using range-based for loops for iterating containers
#   6. Use nullptr instead of NULL
#   7. Use initializer lists for constructors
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
BUILD_DIR="${SCRIPT_DIR}/build-c++11"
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
        echo -e "${BLUE}Cleaning C++11 build directory...${NC}"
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

# Check compiler version supports C++11
COMPILER_VERSION=$(${COMPILER} -dumpversion 2>/dev/null || ${COMPILER} --version | head -1)
echo -e "${YELLOW}Compiler version: ${COMPILER_VERSION}${NC}"

##############################################################################
# Step 2: Create build directory
##############################################################################
echo -e "${BLUE}Step 2/6: Creating C++11 build directory...${NC}"
mkdir -p "${BUILD_DIR}"
cd "${BUILD_DIR}"

##############################################################################
# Step 3: Create CMakeLists.txt for C++11
##############################################################################
echo -e "${BLUE}Step 3/6: Creating C++11-specific CMakeLists.txt...${NC}"

# We'll use the existing CMakeLists.txt but override the standard
cat > "${BUILD_DIR}/CMakeLists.txt" << 'EOFCMAKE'
cmake_minimum_required(VERSION 3.10)
project(Chap5-CXX11 CXX)

# Force C++11 standard
set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# C++11 specific compiler flags
if(MSVC)
    add_compile_options(/W4)
    add_compile_options(/permissive-)  # Stricter standards compliance
else()
    add_compile_options(-Wall -Wextra -pedantic)
    add_compile_options(-Wdeprecated-declarations)  # Warn about deprecated C++98 features
    add_compile_options(-Wshadow)  # Warn about variable shadowing
    add_compile_options(-Wold-style-cast)  # Warn about C-style casts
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
add_executable(Chap5-cxx11 ${SOURCES})

# Set output directory
set_target_properties(Chap5-cxx11 PROPERTIES
    RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}"
)

# Link against standard libraries
target_link_libraries(Chap5-cxx11 PRIVATE m)  # Link math library
EOFCMAKE

echo -e "${GREEN}C++11 CMakeLists.txt created.${NC}"

##############################################################################
# Step 4: Configure with CMake
##############################################################################
echo -e "${BLUE}Step 4/6: Configuring CMake for C++11...${NC}"

cmake -DCMAKE_BUILD_TYPE="${BUILD_TYPE}" \
      -DCMAKE_CXX_COMPILER="${COMPILER}" \
      -DCMAKE_CXX_STANDARD=11 \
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
echo -e "${BLUE}Step 5/6: Building project (C++11)...${NC}"

if [ -n "${VERBOSE_FLAG}" ]; then
    make ${VERBOSE_FLAG} 2>&1 | tee build-c++11.log
else
    make 2>&1 | tee build-c++11.log
fi

if [ $? -ne 0 ]; then
    echo -e "${RED}Build failed! Check build-c++11.log for details.${NC}"
    exit 1
fi

echo -e "${GREEN}Build successful!${NC}"

##############################################################################
# Step 6: Verify executable
##############################################################################
echo -e "${BLUE}Step 6/6: Verifying executable...${NC}"

if [ ! -f "${BUILD_DIR}/Chap5-cxx11" ]; then
    echo -e "${RED}Error: Executable not found at ${BUILD_DIR}/Chap5-cxx11${NC}"
    exit 1
fi

EXEC_SIZE=$(stat -f%z "${BUILD_DIR}/Chap5-cxx11" 2>/dev/null || stat -c%s "${BUILD_DIR}/Chap5-cxx11" 2>/dev/null)

echo -e "${GREEN}Executable verified:${NC}"
echo -e "  Path: ${BUILD_DIR}/Chap5-cxx11"
echo -e "  Size: ${EXEC_SIZE} bytes"

##############################################################################
# Display summary
##############################################################################
echo ""
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}C++11 Build Complete!${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "C++ Standard:        ${YELLOW}C++11 (ISO/IEC 14882:2011)${NC}"
echo -e "Build Type:          ${YELLOW}${BUILD_TYPE}${NC}"
echo -e "Compiler:            ${YELLOW}${COMPILER}${NC}"
echo -e "Build Directory:     ${YELLOW}${BUILD_DIR}${NC}"
echo -e "Executable:          ${YELLOW}${BUILD_DIR}/Chap5-cxx11${NC}"
echo ""

echo -e "${CYAN}C++11 Features Now Available:${NC}"
echo -e "  ✓ auto keyword (automatic type deduction)"
echo -e "  ✓ nullptr (null pointer literal)"
echo -e "  ✓ Range-based for loops"
echo -e "  ✓ Lambda expressions"
echo -e "  ✓ Move semantics (rvalue references)"
echo -e "  ✓ override/final keywords"
echo -e "  ✓ constexpr (compile-time evaluation)"
echo -e "  ✓ Smart pointers (unique_ptr, shared_ptr)"
echo -e "  ✓ std::thread for multi-threading"
echo -e "  ✓ Uniform initialization"
echo ""

echo -e "${BLUE}To run the game (C++11):${NC}"
echo -e "  ${YELLOW}${BUILD_DIR}/Chap5-cxx11${NC}"
echo ""
echo -e "${BLUE}To build in other standards:${NC}"
echo -e "  ${YELLOW}./build.sh${NC}               (C++98 - maximum compatibility)"
echo -e "  ${YELLOW}./build-c++14.sh${NC}         (C++14 - generic lambdas, etc.)"
echo -e "  ${YELLOW}./build-c++17.sh${NC}         (C++17 - structured bindings, etc.)"
echo ""

echo -e "${GREEN}C++11 build script completed successfully!${NC}"
