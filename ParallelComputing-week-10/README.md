# ParallelComputing
OpenACC
Works but on CPU fallback

-Why:
The GCC compiler recognized the #pragma acc directive and generated the code.
However, I don't have a GPU backend, so the kernel executes on the CPU.
The program is functional and produces results.
-Portability:
OpenACC is quite portable because it runs on both CPU and GPU if a supported compiler is available (NVHPC/PGI or GCC with OpenACC).
On systems without OpenACC GPU support, the program can still run using the CPU.
![image](openacc.png)


OpenMP
Works, but CPU fallback
Why:
#pragma omp target and #pragma omp parallel for are recognized by GCC.
Without GPU backend, the kernel executes on the CPU.
The program is functional and produces results.
Portability:
OpenMP target offload is portable to different compilers and GPU platforms (NVIDIA, AMD) that support OpenMP 4.x+.
On systems without GPU support, a CPU fallback version is used.
![image](omp.png)


CUDA version (cuda_stream) is not working correctly:
The program returns all zeros in the array c[i] because the CUDA kernel was not successfully executed on the GPU. Possible reasons: no NVIDIA GPU is available, the driver or runtime is not installed correctly, or the kernel configuration (grid/block) is not supported. Therefore, c_d remains unchanged and the host sees only zeros.

![image](cuda.png)


The OpenCL version could not be executed because the system did not detect any OpenCL devices (CPU or GPU). The program reports an error while initializing the devices (`clGetDeviceIDs`).

![image](ocl.png)