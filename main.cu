#include <iostream>
#include <cuda_runtime.h>

// Add all elements of x to corresponding element of y (vector addition)
__global__
void add(const int n, const float* x, float* y) {
    int index = blockIdx.x * blockDim.x + threadIdx.x;
    int stride = blockDim.x * gridDim.x;
    for (int i = index; i < n; i += stride)
        y[i] += x[i];
}

int main() {
    constexpr int N = 1 << 20;

    float * x, * y;

    cudaMallocManaged(&x, N * sizeof(float));
    cudaMallocManaged(&y, N * sizeof(float));


    for (int i = 0; i < N; i++) {
        x[i] = 1.f;
        y[i] = 2.f;
    }

    constexpr cudaMemLocation GPU_LOC = {cudaMemLocationTypeDevice, 0};
    constexpr cudaMemLocation CPU_LOC = {cudaMemLocationTypeHost, 0};

    cudaMemPrefetchAsync(x, N * sizeof(float), GPU_LOC, 0);
    cudaMemPrefetchAsync(y, N * sizeof(float), GPU_LOC, 0);

    int block_size = 256;
    int num_blocks = (N + block_size - 1) / block_size;

    add<<<num_blocks, block_size>>>(N, x, y);

    cudaDeviceSynchronize();

    cudaMemPrefetchAsync(y, N * sizeof(float), CPU_LOC, 0);
    cudaDeviceSynchronize();

    float max_error = 0.f;
    for (int i = 0; i < N; i++)
        max_error = std::max(max_error, fabs(y[i] - 3.f));

    std::cout << "max_error: " << max_error << std::endl;

    cudaFree(x);
    cudaFree(y);

    return 0;
}
