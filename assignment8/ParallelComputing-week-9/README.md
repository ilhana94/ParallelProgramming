# GPU vs CPU Performance Analysis
-BANDWIDTH COMPARISON:

1. CPU Performance:
- Your CPU (i3-2120): 4.84 GB/s
- Server CPU (i5-11400F): 22.24 GB/s
- Why the difference? The server CPU is newer (11th gen vs 2nd gen), has 12 threads vs 4, and uses DDR4 memory instead of DDR3.

2. GPU Performance:
- Integrated GPU (iGPU): 11.30 GB/s
- Dedicated GPU (dGPU): 164.70 GB/s
- Server GPU (RTX 2060): ~180 GB/s (estimated)

-WHY IS THE GPU BANDWIDTH SO HIGH?

-Main reasons:
1. MEMORY TECHNOLOGY
- CPU uses DDR3/DDR4: 15-25 GB/s theoretical maximum
- GPU uses GDDR6: 192 GB/s theoretical maximum
- GDDR6 has 8-10x higher bandwidth than DDR4

2. MEMORY BUS WIDTH
- CPU: 64-bit bus
- GPU: 192-bit to 384-bit bus
- Wider bus = more data at once

-3. PARALLELISM
- CPU: 4-12 threads
- GPU: 24,000 to 90,000 threads
- More threads = more parallel memory operations

-4. OPTIMIZED ARCHITECTURE
- CPU: Optimized for complex logic
- GPU: Optimized for **streaming data
- GPU has more memory controllers

*CONCLUSION:*
-CPU is better for: complex logic, control flows
-GPU is better for: parallel operations on large datasets

[image](image1.png)
[image](image2.png)
[image](image3.png)