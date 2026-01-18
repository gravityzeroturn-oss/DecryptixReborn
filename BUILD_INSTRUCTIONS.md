# Build Instructions - Chap5 (Decryptix Game)

Complete guide for building and running the Chap5 Decryptix game project on any platform.

**Current Standard:** C++98 (ISO/IEC 14882:1998)  
**Latest Update:** January 18, 2026

---

## Table of Contents

1. [Quick Start](#quick-start)
2. [Prerequisites](#prerequisites)
3. [Linux/macOS Build](#linuxmacos-build)
4. [Windows Build](#windows-build)
5. [C++ Standard Upgrades](#c-standard-upgrades)
6. [Troubleshooting](#troubleshooting)

---

## Quick Start

```bash
cd Chap5
mkdir -p build
cd build
cmake ..
cmake --build .
./Chap5
```

---

## Prerequisites

### Required Software

- **CMake:** 3.10 or higher
- **C++ Compiler:** One of the following:
  - GCC 4.8+ (Linux/macOS)
  - Clang 3.3+ (Linux/macOS)
  - MSVC 2013+ (Windows)
  - Apple Clang (macOS)

### Verify Installation

```bash
# Check CMake
cmake --version

# Check G++ (Linux/macOS)
g++ --version

# Check Clang (Linux/macOS)
clang++ --version

# Check MSVC (Windows)
cl.exe
```

---

## Linux/macOS Build

### Standard Build (C++98)

```bash
cd Chap5
mkdir -p build
cd build
cmake ..
cmake --build .
```

### Run the Game

```bash
./Chap5
```

### Clean Build

```bash
cd build
cmake --clean-first .
cmake --build .
```

### Full Clean Rebuild

```bash
rm -rf build
mkdir -p build
cd build
cmake ..
cmake --build .
```

### With Compiler Optimizations

```bash
cd build
cmake -DCMAKE_BUILD_TYPE=Release ..
cmake --build .
```

### With Debug Symbols

```bash
cd build
cmake -DCMAKE_BUILD_TYPE=Debug ..
cmake --build .
```

---

## Windows Build

### Using Visual Studio 2019+

```cmd
cd Chap5
mkdir build
cd build
cmake -G "Visual Studio 16 2019" ..
cmake --build . --config Release
Chap5.exe
```

### Using Visual Studio 2022

```cmd
cd Chap5
mkdir build
cd build
cmake -G "Visual Studio 17 2022" ..
cmake --build . --config Release
Chap5.exe
```

### Using MinGW

```cmd
cd Chap5
mkdir build
cd build
cmake -G "MinGW Makefiles" ..
cmake --build .
Chap5.exe
```

### Using Clang on Windows

```cmd
cd Chap5
mkdir build
cd build
cmake -G "Ninja" -DCMAKE_CXX_COMPILER=clang++ ..
cmake --build .
Chap5.exe
```

---

## C++ Standard Upgrades

The codebase is **pure C++98** but fully compatible with upgrades.

### Upgrade to C++11

```bash
cd build
cmake -DCMAKE_CXX_STANDARD=11 ..
cmake --build .
```

**C++11 New Features Available:**
- auto keyword
- nullptr
- Range-based for loops
- Lambda expressions
- Uniform initialization
- constexpr (basic)

**Example C++11 Code:**
```cpp
// Before (C++98)
for (int i = 0; i < n; ++i)
    std::cout << i << " ";

// After (C++11)
for (auto i : collection)
    std::cout << i << " ";
```

### Upgrade to C++14

```bash
cd build
cmake -DCMAKE_CXX_STANDARD=14 ..
cmake --build .
```

**C++14 Enhancements Over C++11:**
- Return type deduction
- Generic lambdas
- constexpr improvements
- std::make_unique
- Variable templates
- Digit separators

### Upgrade to C++17

```bash
cd build
cmake -DCMAKE_CXX_STANDARD=17 ..
cmake --build .
```

**C++17 Major Features:**
- std::optional
- std::variant
- Structured bindings
- constexpr improvements
- Fold expressions
- std::filesystem
- If constexpr

### Upgrade to C++20 (Experimental)

```bash
cd build
cmake -DCMAKE_CXX_STANDARD=20 ..
cmake --build .
```

---

## Compiler-Specific Commands

### GCC (Linux)

```bash
# C++98 with strict compliance
cmake -DCMAKE_CXX_COMPILER=g++ -DCMAKE_CXX_FLAGS="-std=c++98 -Wall -pedantic" ..

# C++11
cmake -DCMAKE_CXX_COMPILER=g++ -DCMAKE_CXX_STANDARD=11 ..

# C++14
cmake -DCMAKE_CXX_COMPILER=g++ -DCMAKE_CXX_STANDARD=14 ..

# C++17 with optimizations
cmake -DCMAKE_CXX_COMPILER=g++ -DCMAKE_CXX_STANDARD=17 -DCMAKE_CXX_FLAGS="-O3" ..

# With warnings
cmake -DCMAKE_CXX_COMPILER=g++ -DCMAKE_CXX_FLAGS="-Wall -Wextra -Wpedantic" ..
```

### Clang (Linux/macOS)

```bash
# C++98 with strict compliance
cmake -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_CXX_FLAGS="-std=c++98 -Wall -Wpedantic" ..

# C++11
cmake -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_CXX_STANDARD=11 ..

# C++14
cmake -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_CXX_STANDARD=14 ..

# C++17
cmake -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_CXX_STANDARD=17 ..
```

### Apple Clang (macOS)

```bash
# Standard build
cmake -DCMAKE_CXX_COMPILER=clang++ ..

# C++14
cmake -DCMAKE_CXX_STANDARD=14 ..

# C++17
cmake -DCMAKE_CXX_STANDARD=17 -DCMAKE_CXX_FLAGS="-stdlib=libc++" ..
```

### MSVC (Windows)

```cmd
# C++14 (MSVC default minimum)
cmake -G "Visual Studio 16 2019" ..

# C++17
cmake -DCMAKE_CXX_STANDARD=17 -G "Visual Studio 16 2019" ..

# With optimizations
cmake -DCMAKE_CXX_STANDARD=17 -DCMAKE_CXX_FLAGS="/O2" -G "Visual Studio 16 2019" ..
```

---

## Advanced Configuration

### Cross-Compilation

```bash
# For ARM (Raspberry Pi, etc.)
cmake -DCMAKE_TOOLCHAIN_FILE=arm-toolchain.cmake ..

# For x86 on x64 system
cmake -DCMAKE_CXX_FLAGS="-m32" ..
```

### Verbose Build Output

```bash
cmake --build . --verbose
```

### Using Ninja Build System

```bash
cmake -G "Ninja" ..
cmake --build .
```

### Static Linking

```bash
cmake -DBUILD_SHARED_LIBS=OFF ..
cmake --build .
```

---

## Troubleshooting

### CMake not found

**Linux/macOS:**
```bash
# Install CMake
sudo apt-get install cmake          # Ubuntu/Debian
brew install cmake                   # macOS

# Or download from https://cmake.org/download/
```

**Windows:**
- Download from https://cmake.org/download/
- Add CMake to PATH

### Compiler not found

**Linux:**
```bash
# Install GCC
sudo apt-get install build-essential

# Install Clang
sudo apt-get install clang
```

**macOS:**
```bash
# Install Xcode Command Line Tools
xcode-select --install

# Or install Apple Clang
brew install llvm
```

### C++98 Flag Not Recognized

Some newer compilers may not support `-std=c++98`. Use `-std=c++03` instead:

```bash
cmake -DCMAKE_CXX_FLAGS="-std=c++03" ..
```

### Build Fails with "Undefined Reference"

Ensure all source files are included in CMakeLists.txt:

```cmake
add_executable(Chap5
    src/Chap5/ZebDRIVER.cpp
    src/Chap5/Zebgame0514.cpp
)
```

### Game Won't Run

1. Ensure executable permissions:
   ```bash
   chmod +x ./Chap5
   ```

2. Check for runtime library issues:
   ```bash
   ldd ./Chap5        # Linux
   otool -L ./Chap5   # macOS
   ```

### Slow Compilation

Add optimization flags:
```bash
cmake -DCMAKE_CXX_FLAGS="-O2" ..
cmake --build .
```

---

## Test Build Validation

### Check Compilation with Different Standards

```bash
# Test C++98 compilation
g++ -std=c++98 -c src/Chap5/Zebgame0514.cpp -I src/Chap5 -o test98.o

# Test C++11 compilation
g++ -std=c++11 -c src/Chap5/Zebgame0514.cpp -I src/Chap5 -o test11.o

# Test C++14 compilation
g++ -std=c++14 -c src/Chap5/Zebgame0514.cpp -I src/Chap5 -o test14.o

# Test C++17 compilation
g++ -std=c++17 -c src/Chap5/Zebgame0514.cpp -I src/Chap5 -o test17.o

# Cleanup
rm -f test98.o test11.o test14.o test17.o
```

### Verify Build Output

```bash
# Check if executable exists
ls -lh build/Chap5

# Check binary info
file build/Chap5

# Check dependencies (Linux)
ldd build/Chap5

# Check symbols
nm build/Chap5 | head
```

---

## Performance Testing

### Timing the Build

```bash
time cmake --build .
```

### Running with Profiling

```bash
# With gprof (Linux)
cmake -DCMAKE_CXX_FLAGS="-pg" ..
cmake --build .
./Chap5
gprof ./Chap5 gmon.out | head -30
```

---

## Continuous Integration Setup

### GitHub Actions Example

```yaml
name: Build and Test

on: [push, pull_request]

jobs:
  build:
    runs-on: ${{ matrix.os }}
    strategy:
      matrix:
        os: [ubuntu-latest, macos-latest, windows-latest]
        cpp_standard: [98, 11, 14, 17]
    
    steps:
    - uses: actions/checkout@v2
    - name: Build
      run: |
        mkdir -p build
        cd build
        cmake -DCMAKE_CXX_STANDARD=${{ matrix.cpp_standard }} ..
        cmake --build .
```

---

## Support & Documentation

- **README.md** - Project overview and C++ migration guide
- **LICENSE** - MIT License text
- **BUILD_INSTRUCTIONS.md** - This file

For additional information, see the comprehensive README.md

---

**Last Updated:** January 18, 2026  
**Verified Compilers:** GCC 11.4, Clang 14, MSVC 2019+, Apple Clang 13+
