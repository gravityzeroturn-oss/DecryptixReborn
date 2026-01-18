#!/bin/bash
##############################################################################
# build.sh - Decryptix Game Engine C++98 Build Script
#
# This script builds the project using the C++98 standard, which provides
# maximum compatibility with older compilers and systems.
#
# C++98 Standard: ISO/IEC 14882:1998 (First ISO C++ Standard)
# Compiler Requirements:
#   - GCC 4.8+ (2013) 
#   - Clang 3.3+ (2013)
#   - MSVC 2013+ (Visual Studio 2013)
#   - Apple Clang 6.0+ (Xcode 6.0)
#
# Usage:
#   ./build.sh          # Build in debug mode (default)
#   ./build.sh release  # Build in release mode (optimized, stripped)
#   ./build.sh clean    # Clean build directory
#   ./build.sh verbose  # Build with verbose output
#
# Output:
#   build/Chap5         # Executable (C++98 compiled)
#   build/CMakeFiles/   # CMake build intermediates
#
##############################################################################

set -e  # Exit on any error

# Color codes for terminal output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'  # No Color

# Script configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUILD_DIR="${SCRIPT_DIR}/build"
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
        echo -e "${BLUE}Cleaning build directory...${NC}"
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
# Step 1: Create build directory
##############################################################################
echo -e "${BLUE}Step 1/5: Creating build directory...${NC}"
mkdir -p "${BUILD_DIR}"
cd "${BUILD_DIR}"

##############################################################################
# Step 2: Configure with CMake (C++98)
##############################################################################
echo -e "${BLUE}Step 2/5: Configuring CMake for C++98...${NC}"

# Detect compiler
COMPILER=""
if command -v clang++ &> /dev/null; then
    COMPILER="clang++"
elif command -v g++ &> /dev/null; then
    COMPILER="g++"
else
    echo -e "${RED}Error: No C++ compiler found (g++ or clang++ required)${NC}"
    exit 1
fi

echo -e "${YELLOW}Using compiler: ${COMPILER}${NC}"

# Run CMake with C++98 configuration
cmake -DCMAKE_BUILD_TYPE="${BUILD_TYPE}" \
      -DCMAKE_CXX_COMPILER="${COMPILER}" \
      -DCMAKE_CXX_STANDARD=98 \
      -DCMAKE_CXX_STANDARD_REQUIRED=ON \
      .. 2>&1

if [ $? -ne 0 ]; then
    echo -e "${RED}CMake configuration failed!${NC}"
    exit 1
fi

echo -e "${GREEN}CMake configuration successful.${NC}"

##############################################################################
# Step 3: Build the project
##############################################################################
echo -e "${BLUE}Step 3/5: Building project (C++98)...${NC}"

if [ -n "${VERBOSE_FLAG}" ]; then
    make ${VERBOSE_FLAG} 2>&1 | tee build.log
else
    make 2>&1 | tee build.log
fi

if [ $? -ne 0 ]; then
    echo -e "${RED}Build failed! Check build.log for details.${NC}"
    exit 1
fi

echo -e "${GREEN}Build successful!${NC}"

##############################################################################
# Step 4: Verify executable
##############################################################################
echo -e "${BLUE}Step 4/5: Verifying executable...${NC}"

if [ ! -f "${BUILD_DIR}/Chap5" ]; then
    echo -e "${RED}Error: Executable not found at ${BUILD_DIR}/Chap5${NC}"
    exit 1
fi

# Get file info
EXEC_SIZE=$(stat -f%z "${BUILD_DIR}/Chap5" 2>/dev/null || stat -c%s "${BUILD_DIR}/Chap5" 2>/dev/null)
EXEC_TYPE=$(file "${BUILD_DIR}/Chap5" 2>/dev/null | grep -o "ELF\|Mach-O\|PE" || echo "Unknown")

echo -e "${GREEN}Executable verified:${NC}"
echo -e "  Path: ${BUILD_DIR}/Chap5"
echo -e "  Size: ${EXEC_SIZE} bytes"
echo -e "  Type: ${EXEC_TYPE}"
echo -e "  Mode: $(stat -c%A "${BUILD_DIR}/Chap5" 2>/dev/null || stat -f%A "${BUILD_DIR}/Chap5" 2>/dev/null)"

##############################################################################
# Step 5: Display summary
##############################################################################
echo -e "${BLUE}Step 5/5: Build summary...${NC}"
echo ""
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}Build Complete!${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "C++ Standard:        ${YELLOW}C++98 (ISO/IEC 14882:1998)${NC}"
echo -e "Build Type:          ${YELLOW}${BUILD_TYPE}${NC}"
echo -e "Compiler:            ${YELLOW}${COMPILER}${NC}"
echo -e "Build Directory:     ${YELLOW}${BUILD_DIR}${NC}"
echo -e "Executable:          ${YELLOW}${BUILD_DIR}/Chap5${NC}"
echo ""

# Show compiler version
echo -e "${BLUE}Compiler Information:${NC}"
${COMPILER} --version | head -1

echo ""
echo -e "${BLUE}To run the game:${NC}"
echo -e "  ${YELLOW}${BUILD_DIR}/Chap5${NC}"
echo ""
echo -e "${BLUE}To rebuild:${NC}"
echo -e "  ${YELLOW}./build.sh${NC}                (debug mode)"
echo -e "  ${YELLOW}./build.sh release${NC}        (optimized)"
echo -e "  ${YELLOW}./build.sh verbose${NC}        (debug with verbose output)"
echo -e "  ${YELLOW}./build.sh clean${NC}          (clean build directory)"
echo ""
echo -e "${BLUE}To upgrade to C++11:${NC}"
echo -e "  ${YELLOW}./build-c++11.sh${NC}"
echo ""
echo -e "${BLUE}To upgrade to C++14:${NC}"
echo -e "  ${YELLOW}./build-c++14.sh${NC}"
echo ""
echo -e "${BLUE}To upgrade to C++17:${NC}"
echo -e "  ${YELLOW}./build-c++17.sh${NC}"
echo ""

echo -e "${GREEN}Build script completed successfully!${NC}"
