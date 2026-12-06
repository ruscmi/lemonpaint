cmake_minimum_required(VERSION 3.15)
project(lemonpaint VERSION 2.0 LANGUAGES CXX)
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE Release)
endif()
set(CMAKE_CXX_FLAGS_RELEASE "-O3 -flto=auto")
find_package(PkgConfig REQUIRED)
find_package(raylib REQUIRED)
find_library(READLINE_LIBRARY NAMES readline)
if(NOT READLINE_LIBRARY)
    message(FATAL_ERROR "libreadline not found! Please install readline development files.")
endif()
add_compile_definitions(NO_FONT_AWESOME)
add_executable(lemonpaint
	src/cppsrc/src/ast.cpp
	src/cppsrc/src/bin_libs.cpp
	src/cppsrc/src/interpreter.cpp
	src/cppsrc/src/lexer.cpp
	src/cppsrc/src/main.cpp
	src/cppsrc/src/parser.cpp
	src/cppsrc/src/libs/filelib.cpp
	src/cppsrc/src/libs/libs_initr.cpp
	src/cppsrc/src/libs/timelib.cpp
	src/cppsrc/src/libs/lmngui.cpp	
	src/cppsrc/src/libs/systemlib.cpp
	src/cppsrc/src/libs/math.cpp
)
target_link_libraries(lemonpaint PRIVATE ${READLINE_LIBRARY} raylib)
include(GNUInstallDirs)
install(TARGETS lemonpaint
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
