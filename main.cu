#include <iostream>
#include <cuda_runtime.h>

// Add all elements of x to corresponding element of y (vector addition)
__global__
void add(const int n, const float* x, float* y) {
    for (int i = 0; i < n; i++)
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

    add<<<1, 1>>>(N, x, y);

    cudaDeviceSynchronize();

    float max_error = 0.f;
    for (int i = 0; i < N; i++)
        max_error = std::max(max_error, fabs(y[i] - 3.f));

    std::cout << "max_error: " << max_error << std::endl;

    cudaFree(x);
    cudaFree(y);

    return 0;
}
