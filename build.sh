#!/bin/bash

rm -rf build

cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug -DNVTOP_BUILD_AGGREGATOR=ON
cmake --build build -j $(nproc)

./build/src/nvtop
