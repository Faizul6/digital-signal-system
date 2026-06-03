# Discrete Fourier Transform (DFT) — Coursework

This repository features my work on implementing and benchmarking the Discrete Fourier Transform from scratch in MATLAB, as part of my Signals and Systems coursework at HAW Hamburg.

---

## What it does

- Implements the DFT manually using the twiddle factor matrix approach
- Verifies correctness against MATLAB's built-in `fft()` function
- Benchmarks runtime performance on a 10,000-point signal to demonstrate the computational cost difference between a naive O(N²) DFT and MATLAB's optimised FFT

---

## Files

| File | Description |
|---|---|
| `my_dft.m` | Custom DFT implementation using matrix multiplication |
| `lab2.m` | Correctness check and runtime benchmarking script |

---

## Key result

On N=10,000 points, MATLAB's FFT (which uses the Fast Fourier Transform algorithm internally) is significantly faster than the naive matrix DFT — demonstrating the practical motivation behind the FFT algorithm's O(N log N) complexity versus O(N²) for the direct DFT.

---

## Course

Signals and Systems — HAW Hamburg
