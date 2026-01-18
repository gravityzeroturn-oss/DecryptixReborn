#!/bin/bash
##############################################################################
# COMMANDS.sh - DecryptixReborn Master Command File
#
# This is the master command file for building, testing, and debugging
# the DecryptixReborn game engine across all C++ standards.
#
# This file provides one central location to run ALL building and testing
# operations with extensive debug features, verbose output, and color coding.
#
# Usage:
#   ./COMMANDS.sh [command] [options]
#
# Commands:
#   help              Show this help message
#   build             Build all standards (C++98/11/14/17)
#   build-c98         Build C++98 version only
#   build-c11         Build C++11 version only
#   build-c14         Build C++14 version only
#   build-c17         Build C++17 version only
#   test              Run comprehensive test suite
#   test-debug        Run tests with verbose debug output
#   debug-c98         Build C++98 with debug symbols
#   debug-c11         Build C++11 with debug symbols
#   debug-c14         Build C++14 with debug symbols
#   debug-c17         Build C++17 with debug symbols
#   run-c98           Run the C++98 game executable
#   run-c11           Run the C++11 game executable
#   run-c14           Run the C++14 game executable
#   run-c17           Run the C++17 game executable
#   clean             Clean all build directories
#   clean-c98         Clean C++98 build only
#   clean-c11         Clean C++11 build only
#   clean-c14         Clean C++14 build only
#   clean-c17         Clean C++17 build only
#   info              Display system and compiler information
#   version           Show compiler versions
#   check-deps        Check for required dependencies
#   full-debug        Full build with all debug features
#   release-all       Build all standards in release mode
#   verbose-all       Build all standards with verbose output
#   stats             Show build statistics and project info
#   watch-build       Watch build directory for changes
#   verify-install    Verify all builds are working
#
# Examples:
#   ./COMMANDS.sh build              # Build all standards
#   ./COMMANDS.sh test               # Run all tests
#   ./COMMANDS.sh debug-c98          # Debug C++98 build
#   ./COMMANDS.sh test-debug         # Test with debug output
#   ./COMMANDS.sh full-debug         # Complete debug mode
#
##############################################################################

set -e

# Color codes for beautiful output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
BOLD='\033[1m'
NC='\033[0m'  # No Color

# Script configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_NAME="DecryptixReborn"
PROJECT_VERSION="1.0"
BUILD_DIR="${SCRIPT_DIR}/build"
BUILD_C11_DIR="${SCRIPT_DIR}/build-c++11"
BUILD_C14_DIR="${SCRIPT_DIR}/build-c++14"
BUILD_C17_DIR="${SCRIPT_DIR}/build-c++17"

# Executables
EXEC_C98="${BUILD_DIR}/Chap5"
EXEC_C11="${BUILD_C11_DIR}/Chap5-cxx11"
EXEC_C14="${BUILD_C14_DIR}/Chap5-cxx14"
EXEC_C17="${BUILD_C17_DIR}/Chap5-cxx17"

##############################################################################
# Helper Functions
##############################################################################

# Print header
print_header() {
    echo -e "\n${BLUE}════════════════════════════════════════════════════════════${NC}"
    echo -e "${BOLD}$1${NC}"
    echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}\n"
}

# Print success message
print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

# Print error message
print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# Print info message
print_info() {
    echo -e "${CYAN}ℹ $1${NC}"
}

# Print warning
print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

# Check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Show help
show_help() {
    cat << 'HELP'

╔═══════════════════════════════════════════════════════════════════════════╗
║                                                                           ║
║              DecryptixReborn - Master Command File                       ║
║           Complete Build, Test, and Debug Command Reference             ║
║                                                                           ║
╚═══════════════════════════════════════════════════════════════════════════╝

BUILD COMMANDS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  ./COMMANDS.sh build              Build all C++ standards (98/11/14/17)
  ./COMMANDS.sh build-c98          Build C++98 only (production)
  ./COMMANDS.sh build-c11          Build C++11 only (modern)
  ./COMMANDS.sh build-c14          Build C++14 only (enhanced)
  ./COMMANDS.sh build-c17          Build C++17 only (latest)

DEBUG COMMANDS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  ./COMMANDS.sh debug-c98          Build C++98 with debug symbols
  ./COMMANDS.sh debug-c11          Build C++11 with debug symbols
  ./COMMANDS.sh debug-c14          Build C++14 with debug symbols
  ./COMMANDS.sh debug-c17          Build C++17 with debug symbols
  ./COMMANDS.sh full-debug         Complete debug build (all standards)
  ./COMMANDS.sh verbose-all        Build all standards with verbose output

TEST COMMANDS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  ./COMMANDS.sh test               Run comprehensive test suite
  ./COMMANDS.sh test-debug         Run tests with verbose debug output
  ./COMMANDS.sh verify-install     Verify all builds are working

RUN COMMANDS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  ./COMMANDS.sh run-c98            Run C++98 game executable
  ./COMMANDS.sh run-c11            Run C++11 game executable
  ./COMMANDS.sh run-c14            Run C++14 game executable
  ./COMMANDS.sh run-c17            Run C++17 game executable

RELEASE COMMANDS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  ./COMMANDS.sh release-all        Build all standards in release mode
                                   (optimized, symbols stripped)

CLEAN COMMANDS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  ./COMMANDS.sh clean              Clean all build directories
  ./COMMANDS.sh clean-c98          Clean C++98 build only
  ./COMMANDS.sh clean-c11          Clean C++11 build only
  ./COMMANDS.sh clean-c14          Clean C++14 build only
  ./COMMANDS.sh clean-c17          Clean C++17 build only

INFORMATION COMMANDS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  ./COMMANDS.sh info               Display system and compiler information
  ./COMMANDS.sh version            Show compiler versions
  ./COMMANDS.sh check-deps         Check for required dependencies
  ./COMMANDS.sh stats              Show build statistics and project info
  ./COMMANDS.sh help               Show this help message

UTILITY COMMANDS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  ./COMMANDS.sh watch-build        Watch build directory for changes

QUICK START EXAMPLES
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  # Build everything
  ./COMMANDS.sh build && ./COMMANDS.sh test

  # Debug mode
  ./COMMANDS.sh full-debug

  # Test and run
  ./COMMANDS.sh test && ./COMMANDS.sh run-c98

  # Check system
  ./COMMANDS.sh info && ./COMMANDS.sh version

  # Clean and rebuild
  ./COMMANDS.sh clean && ./COMMANDS.sh build

ENVIRONMENT
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  CXX                Set C++ compiler (default: auto-detect)
                     Examples: g++, clang++, clang++-14

  CMAKE_BUILD_TYPE   Set build type (default: Debug)
                     Values: Debug, Release

HELP
}

##############################################################################
# Build Functions
##############################################################################

build_standard() {
    local standard=$1
    local script=$2
    
    print_info "Building with $standard standard..."
    
    if [ -f "${SCRIPT_DIR}/${script}" ]; then
        bash "${SCRIPT_DIR}/${script}"
        print_success "$standard build complete"
    else
        print_error "Build script not found: ${script}"
        return 1
    fi
}

build_all() {
    print_header "🔨 Building All Standards (C++98/11/14/17)"
    
    build_standard "C++98" "build.sh" || return 1
    echo ""
    build_standard "C++11" "build-c++11.sh" || return 1
    echo ""
    build_standard "C++14" "build-c++14.sh" || return 1
    echo ""
    build_standard "C++17" "build-c++17.sh" || return 1
    
    print_header "✅ All Builds Complete"
}

debug_build() {
    local standard=$1
    local script=$2
    
    print_info "Building $standard with debug symbols and verbose output..."
    bash "${SCRIPT_DIR}/${script}" verbose
}

debug_all() {
    print_header "🐛 Full Debug Build (All Standards with Verbose Output)"
    
    debug_build "C++98" "build.sh"
    echo ""
    debug_build "C++11" "build-c++11.sh"
    echo ""
    debug_build "C++14" "build-c++14.sh"
    echo ""
    debug_build "C++17" "build-c++17.sh"
}

verbose_all() {
    print_header "📢 Verbose Build (All Standards)"
    debug_all
}

release_all() {
    print_header "🚀 Release Build (All Standards - Optimized)"
    
    print_info "Building C++98 Release..."
    bash "${SCRIPT_DIR}/build.sh" release
    echo ""
    
    print_info "Building C++11 Release..."
    bash "${SCRIPT_DIR}/build-c++11.sh" release
    echo ""
    
    print_info "Building C++14 Release..."
    bash "${SCRIPT_DIR}/build-c++14.sh" release
    echo ""
    
    print_info "Building C++17 Release..."
    bash "${SCRIPT_DIR}/build-c++17.sh" release
}

##############################################################################
# Test Functions
##############################################################################

run_tests() {
    print_header "🧪 Running Test Suite"
    
    if [ -f "${SCRIPT_DIR}/tests/run_all_tests.sh" ]; then
        bash "${SCRIPT_DIR}/tests/run_all_tests.sh"
        print_success "Test suite complete"
    else
        print_error "Test script not found"
        return 1
    fi
}

run_tests_debug() {
    print_header "🐛 Running Tests with Debug Output"
    
    print_info "Building C++98 (Debug)..."
    bash "${SCRIPT_DIR}/build.sh" verbose
    echo ""
    
    print_info "Building C++11 (Debug)..."
    bash "${SCRIPT_DIR}/build-c++11.sh" verbose
    echo ""
    
    print_info "Building C++14 (Debug)..."
    bash "${SCRIPT_DIR}/build-c++14.sh" verbose
    echo ""
    
    print_info "Building C++17 (Debug)..."
    bash "${SCRIPT_DIR}/build-c++17.sh" verbose
    echo ""
    
    print_info "Running test suite..."
    bash "${SCRIPT_DIR}/tests/run_all_tests.sh"
}

verify_install() {
    print_header "✓ Verifying Installation"
    
    local all_good=true
    
    if [ -f "$EXEC_C98" ]; then
        print_success "C++98 executable: $EXEC_C98"
    else
        print_warning "C++98 executable not found (build with: $0 build-c98)"
        all_good=false
    fi
    
    if [ -f "$EXEC_C11" ]; then
        print_success "C++11 executable: $EXEC_C11"
    else
        print_warning "C++11 executable not found (build with: $0 build-c11)"
        all_good=false
    fi
    
    if [ -f "$EXEC_C14" ]; then
        print_success "C++14 executable: $EXEC_C14"
    else
        print_warning "C++14 executable not found (build with: $0 build-c14)"
        all_good=false
    fi
    
    if [ -f "$EXEC_C17" ]; then
        print_success "C++17 executable: $EXEC_C17"
    else
        print_warning "C++17 executable not found (build with: $0 build-c17)"
        all_good=false
    fi
    
    if [ "$all_good" = true ]; then
        print_success "All executables verified!"
    else
        print_warning "Some executables missing. Build them first."
    fi
}

##############################################################################
# Run Functions
##############################################################################

run_executable() {
    local executable=$1
    local version=$2
    
    if [ -f "$executable" ]; then
        print_header "🎮 Running DecryptixReborn ($version)"
        echo ""
        "$executable"
    else
        print_error "$version executable not found: $executable"
        print_info "Build with: $0 build-$version"
        return 1
    fi
}

##############################################################################
# Clean Functions
##############################################################################

clean_builds() {
    print_header "🧹 Cleaning Build Directories"
    
    print_info "Cleaning C++98..."
    bash "${SCRIPT_DIR}/build.sh" clean
    
    print_info "Cleaning C++11..."
    bash "${SCRIPT_DIR}/build-c++11.sh" clean
    
    print_info "Cleaning C++14..."
    bash "${SCRIPT_DIR}/build-c++14.sh" clean
    
    print_info "Cleaning C++17..."
    bash "${SCRIPT_DIR}/build-c++17.sh" clean
    
    print_success "Clean complete"
}

clean_standard() {
    local script=$1
    bash "${SCRIPT_DIR}/${script}" clean
}

##############################################################################
# Information Functions
##############################################################################

show_system_info() {
    print_header "ℹ️  System and Compiler Information"
    
    echo -e "${BOLD}System Information:${NC}"
    echo "  OS: $(uname -s)"
    echo "  Kernel: $(uname -r)"
    echo "  Architecture: $(uname -m)"
    echo "  Hostname: $(hostname)"
    echo ""
    
    echo -e "${BOLD}Compiler Availability:${NC}"
    if command_exists g++; then
        echo -e "  ${GREEN}✓${NC} GCC: $(g++ --version | head -1)"
    else
        echo -e "  ${RED}✗${NC} GCC not found"
    fi
    
    if command_exists clang++; then
        echo -e "  ${GREEN}✓${NC} Clang: $(clang++ --version | head -1)"
    else
        echo -e "  ${RED}✗${NC} Clang not found"
    fi
    
    if command_exists cmake; then
        echo -e "  ${GREEN}✓${NC} CMake: $(cmake --version | head -1)"
    else
        echo -e "  ${RED}✗${NC} CMake not found"
    fi
    
    if command_exists make; then
        echo -e "  ${GREEN}✓${NC} Make: $(make --version | head -1)"
    else
        echo -e "  ${RED}✗${NC} Make not found"
    fi
    
    echo ""
    echo -e "${BOLD}Project Information:${NC}"
    echo "  Project: $PROJECT_NAME"
    echo "  Version: $PROJECT_VERSION"
    echo "  Location: $SCRIPT_DIR"
    echo "  Build Dir: $BUILD_DIR"
}

show_compiler_versions() {
    print_header "🔧 Compiler Versions"
    
    if command_exists g++; then
        echo -e "${BOLD}GCC:${NC}"
        g++ --version
        echo ""
    fi
    
    if command_exists clang++; then
        echo -e "${BOLD}Clang:${NC}"
        clang++ --version
        echo ""
    fi
    
    if command_exists cmake; then
        echo -e "${BOLD}CMake:${NC}"
        cmake --version
        echo ""
    fi
}

check_dependencies() {
    print_header "📋 Dependency Check"
    
    local missing=0
    
    echo -e "${BOLD}Required Dependencies:${NC}"
    
    if command_exists cmake; then
        print_success "CMake $(cmake --version | grep -oP '(\d+\.\d+\.\d+)' | head -1) found"
    else
        print_error "CMake not found (install with: apt-get install cmake)"
        missing=$((missing + 1))
    fi
    
    if command_exists make; then
        print_success "Make found"
    else
        print_error "Make not found (install with: apt-get install make)"
        missing=$((missing + 1))
    fi
    
    if command_exists g++ || command_exists clang++; then
        print_success "C++ compiler found"
    else
        print_error "No C++ compiler found (install with: apt-get install build-essential)"
        missing=$((missing + 1))
    fi
    
    echo ""
    if [ $missing -eq 0 ]; then
        print_success "All dependencies found!"
    else
        print_error "$missing dependencies missing"
    fi
}

show_project_stats() {
    print_header "📊 Project Statistics"
    
    echo -e "${BOLD}Code Statistics:${NC}"
    find "${SCRIPT_DIR}/src" -name "*.cpp" -o -name "*.h" | xargs wc -l | tail -1 | awk '{print "  Total lines: " $1}'
    
    echo ""
    echo -e "${BOLD}Build Scripts:${NC}"
    echo "  build.sh (C++98)"
    echo "  build-c++11.sh (C++11)"
    echo "  build-c++14.sh (C++14)"
    echo "  build-c++17.sh (C++17)"
    
    echo ""
    echo -e "${BOLD}Documentation:${NC}"
    find "${SCRIPT_DIR}" -maxdepth 1 -name "*.md" | wc -l | awk '{print "  Total files: " $1}'
    
    echo ""
    echo -e "${BOLD}Build Artifacts:${NC}"
    [ -d "$BUILD_DIR" ] && echo "  ✓ C++98 build directory exists" || echo "  ✗ C++98 build directory missing"
    [ -d "$BUILD_C11_DIR" ] && echo "  ✓ C++11 build directory exists" || echo "  ✗ C++11 build directory missing"
    [ -d "$BUILD_C14_DIR" ] && echo "  ✓ C++14 build directory exists" || echo "  ✗ C++14 build directory missing"
    [ -d "$BUILD_C17_DIR" ] && echo "  ✓ C++17 build directory exists" || echo "  ✗ C++17 build directory missing"
}

##############################################################################
# Main Command Handler
##############################################################################

main() {
    local cmd="${1:-help}"
    
    case "${cmd}" in
        # Build commands
        build)
            build_all
            ;;
        build-c98)
            build_standard "C++98" "build.sh"
            ;;
        build-c11)
            build_standard "C++11" "build-c++11.sh"
            ;;
        build-c14)
            build_standard "C++14" "build-c++14.sh"
            ;;
        build-c17)
            build_standard "C++17" "build-c++17.sh"
            ;;
        
        # Debug commands
        debug-c98)
            debug_build "C++98" "build.sh"
            ;;
        debug-c11)
            debug_build "C++11" "build-c++11.sh"
            ;;
        debug-c14)
            debug_build "C++14" "build-c++14.sh"
            ;;
        debug-c17)
            debug_build "C++17" "build-c++17.sh"
            ;;
        full-debug)
            debug_all
            ;;
        verbose-all)
            verbose_all
            ;;
        
        # Test commands
        test)
            run_tests
            ;;
        test-debug)
            run_tests_debug
            ;;
        verify-install)
            verify_install
            ;;
        
        # Run commands
        run-c98)
            run_executable "$EXEC_C98" "C++98"
            ;;
        run-c11)
            run_executable "$EXEC_C11" "C++11"
            ;;
        run-c14)
            run_executable "$EXEC_C14" "C++14"
            ;;
        run-c17)
            run_executable "$EXEC_C17" "C++17"
            ;;
        
        # Release commands
        release-all)
            release_all
            ;;
        
        # Clean commands
        clean)
            clean_builds
            ;;
        clean-c98)
            clean_standard "build.sh"
            ;;
        clean-c11)
            clean_standard "build-c++11.sh"
            ;;
        clean-c14)
            clean_standard "build-c++14.sh"
            ;;
        clean-c17)
            clean_standard "build-c++17.sh"
            ;;
        
        # Information commands
        info)
            show_system_info
            ;;
        version)
            show_compiler_versions
            ;;
        check-deps)
            check_dependencies
            ;;
        stats)
            show_project_stats
            ;;
        
        # Utility commands
        watch-build)
            print_header "👁️  Watching Build Directory"
            if command_exists inotifywait; then
                inotifywait -r -m -e modify,create,delete "${SCRIPT_DIR}/src" "${SCRIPT_DIR}/CMakeLists.txt"
            else
                print_error "inotifywait not found. Install with: apt-get install inotify-tools"
            fi
            ;;
        
        # Help
        help|--help|-h)
            show_help
            ;;
        
        *)
            print_error "Unknown command: $cmd"
            echo ""
            show_help
            return 1
            ;;
    esac
}

# Run main function with all arguments
main "$@"
