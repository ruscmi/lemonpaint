#!/bin/bash
set -e
BUILD_DIR="build"
INSTALL_PREFIX="$HOME/.local"
SYSTEM_INSTALL=false
while [ $# -gt 0 ]; do
    case "$1" in
        --system)
            SYSTEM_INSTALL=true
            shift
            ;;
        --clean)
            echo "clean old builder"
            rm -rf "$BUILD_DIR"
            shift
            ;;
        *)
            shift
            ;;
    esac
done
xxd -i src/cppsrc/include/lmngui > src/cppsrc/include/libs/lmngui_lib.h
xxd -i src/main.lmn > src/cppsrc/include/SOURCE.h
echo "Configuring..."
if [ "$SYSTEM_INSTALL" = true ]; then
    cmake -B "$BUILD_DIR" -DCMAKE_BUILD_TYPE=Release
else
    cmake -B "$BUILD_DIR" -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX="$INSTALL_PREFIX"
fi
echo "Compilation lemonpaint..."
cmake --build "$BUILD_DIR" -j$(nproc)
echo "Download..."
if [ "$SYSTEM_INSTALL" = true ]; then
    echo "need a installation rights"
    sudo cmake --install "$BUILD_DIR"
else
    cmake --install "$BUILD_DIR"
    if [[ ":$PATH" != *":$HOME/.local/bin:"* ]]; then
        echo ""
        echo -e "\033[1;33mWarn: $HOME/.local/bin os not in your PATH\033[0m"
        echo "Run this command to fix it: "
        echo " echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.bashrc && source ~/.bashrc or if you use zsh: ~/.zshrc"
    fi
fi
if [ "$NEED_SETCAP" = "1" ] || ! id -nG "$USER" | grep -qw "input"; then
    sudo setcap cap_dac_read_search=+ep ./lemonpaint >/dev/null 2>&1
fi
echo "succefull"
