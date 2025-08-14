#include "add2.h"
#include <cuda_runtime.h>

__global__ void add2_kernel(float* c, const float* a, const float* b, int n) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    int stride = blockDim.x * gridDim.x;
    for (int i = idx; i < n; i += stride) {
        c[i] = a[i] + b[i];
    }
}

void launch_add2(float* c, const float* a, const float* b, int n) {
    dim3 block(1024);
    dim3 grid((n + 1023) / 1024);
    add2_kernel<<<grid, block>>>(c, a, b, n);
    cudaDeviceSynchronize();  // 确保 kernel 执行完成
}
