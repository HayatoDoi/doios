CROSS_COMPILE_PATH=`realpath arm-gnu-toolchain-14.3.rel1-x86_64-aarch64-none-linux-gnu/bin`
export PATH=$PATH:$CROSS_COMPILE_PATH
export CROSS_COMPILE=aarch64-none-linux-gnu-
export CROSS_COMPILE_BH=$CROSS_COMPILE
export ARCH=arm64
export TOP_DIR=`pwd`
