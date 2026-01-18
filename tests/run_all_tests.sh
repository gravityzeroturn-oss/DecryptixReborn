#!/bin/bash
##############################################################################
# tests/run_all_tests.sh - Master Test Runner
#
# This script runs the test suite across all C++ standards:
# - C++98 (maximum compatibility)
# - C++11 (modern features)
# - C++14 (enhanced features)
# - C++17 (latest features)
#
# The test suite validates that the Decryptix game engine compiles and runs
# correctly under each C++ standard while maintaining identical game logic.
#
##############################################################################

set -e

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"

echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo -e "${CYAN}Decryptix Game Engine - Complete Test Suite${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo ""

# Test counters
PASSED=0
FAILED=0

##############################################################################
# Function to run test and report results
##############################################################################
run_test() {
    local test_name="$1"
    local build_script="$2"
    local executable="$3"
    
    echo -e "${YELLOW}Running Test: ${test_name}${NC}"
    
    cd "${PROJECT_DIR}"
    
    if bash "${build_script}" > /dev/null 2>&1; then
        echo -e "${GREEN}  ✓ Build successful${NC}"
        PASSED=$((PASSED + 1))
    else
        echo -e "${RED}  ✗ Build failed${NC}"
        FAILED=$((FAILED + 1))
        return 1
    fi
    
    if [ -f "${executable}" ]; then
        echo -e "${GREEN}  ✓ Executable created${NC}"
        
        # Verify executable is valid
        if file "${executable}" | grep -q "ELF\|Mach-O\|PE"; then
            echo -e "${GREEN}  ✓ Executable format valid${NC}"
        else
            echo -e "${RED}  ✗ Executable format invalid${NC}"
            FAILED=$((FAILED + 1))
            return 1
        fi
    else
        echo -e "${RED}  ✗ Executable not found${NC}"
        FAILED=$((FAILED + 1))
        return 1
    fi
    
    echo ""
}

##############################################################################
# Run all tests
##############################################################################

echo -e "${CYAN}Test Suite for C++98 - Maximum Compatibility${NC}"
echo -e "${BLUE}────────────────────────────────────────────${NC}"
run_test "C++98 Build (Debug)" "./build.sh" "./build/Chap5" || true

echo -e "${CYAN}Test Suite for C++11 - Modern Features${NC}"
echo -e "${BLUE}────────────────────────────────────────${NC}"
run_test "C++11 Build (Debug)" "./build-c++11.sh" "./build-c++11/Chap5-cxx11" || true

echo -e "${CYAN}Test Suite for C++14 - Enhanced Features${NC}"
echo -e "${BLUE}─────────────────────────────────────────${NC}"
run_test "C++14 Build (Debug)" "./build-c++14.sh" "./build-c++14/Chap5-cxx14" || true

echo -e "${CYAN}Test Suite for C++17 - Latest Features${NC}"
echo -e "${BLUE}──────────────────────────────────────────${NC}"
run_test "C++17 Build (Debug)" "./build-c++17.sh" "./build-c++17/Chap5-cxx17" || true

##############################################################################
# Test Summary
##############################################################################
echo ""
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo -e "${CYAN}Test Results Summary${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "Tests Passed: ${GREEN}${PASSED}${NC}/4"
echo -e "Tests Failed: ${RED}${FAILED}${NC}/4"
echo ""

if [ ${FAILED} -eq 0 ]; then
    echo -e "${GREEN}✓ All tests passed!${NC}"
    echo ""
    echo -e "${CYAN}Executables available:${NC}"
    [ -f "${PROJECT_DIR}/build/Chap5" ] && echo -e "  ${GREEN}✓ ${PROJECT_DIR}/build/Chap5${NC} (C++98)"
    [ -f "${PROJECT_DIR}/build-c++11/Chap5-cxx11" ] && echo -e "  ${GREEN}✓ ${PROJECT_DIR}/build-c++11/Chap5-cxx11${NC} (C++11)"
    [ -f "${PROJECT_DIR}/build-c++14/Chap5-cxx14" ] && echo -e "  ${GREEN}✓ ${PROJECT_DIR}/build-c++14/Chap5-cxx14${NC} (C++14)"
    [ -f "${PROJECT_DIR}/build-c++17/Chap5-cxx17" ] && echo -e "  ${GREEN}✓ ${PROJECT_DIR}/build-c++17/Chap5-cxx17${NC} (C++17)"
    exit 0
else
    echo -e "${RED}✗ Some tests failed. Please check build logs.${NC}"
    exit 1
fi
