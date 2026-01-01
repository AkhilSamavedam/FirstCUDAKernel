cmake_minimum_required(VERSION 4.1)
project(FirstCUDAKernel CUDA)

set(CMAKE_CUDA_STANDARD 23)

add_executable(FirstCUDAKernel main.cu)

set_target_properties(FirstCUDAKernel PROPERTIES
        CUDA_SEPARABLE_COMPILATION ON)
