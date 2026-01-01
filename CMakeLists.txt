cmake_minimum_required(VERSION 4.1)
project(FirstCUDAKernel CUDA)

set(CMAKE_CUDA_STANDARD 23)

set(CMAKE_CUDA_FLAGS_DEBUG "-g -G -lineinfo")
set(CMAKE_CUDA_FLAGS_RELEASE "-O3 -lineinfo")

add_executable(FirstCUDAKernel main.cu)

set_target_properties(FirstCUDAKernel PROPERTIES
        CUDA_SEPARABLE_COMPILATION ON)

find_package(CUDAToolkit REQUIRED)
target_link_libraries(FirstCUDAKernel PRIVATE CUDA::nvtx3)
