# Signals & Systems — MATLAB Coursework

This repository features my coursework from the Signals and Systems module at HAW Hamburg, implemented in MATLAB. It covers two fundamental concepts in digital signal processing: the Nyquist-Shannon Sampling Theorem and the Discrete Fourier Transform.

---

## Sampling Theorem

**Folder:** `sampling-theorem/`

Implements and visualises the Nyquist-Shannon Sampling Theorem on a composite sinusoidal signal.

**Signal:** `x(t) = 4*sin(2*pi*t) + cos(pi/4 + 16*pi*t)` — highest frequency 8 Hz, Nyquist threshold at fs > 16 Hz.

The function takes a parameter `n` which controls the sampling rate. For n < 25 the theorem is satisfied and the signal reconstructs cleanly via sinc interpolation. For n ≥ 25 aliasing occurs and reconstruction fails. The script plots the original signal with sampled stems alongside the reconstructed signal, and prints the Nyquist status to the console.

```matlab
ss2_problem1(n)   % e.g. ss2_problem1(10) → satisfied, ss2_problem1(30) → violated
```

---

## Discrete Fourier Transform

**Folder:** `discrete-fourier-transform-dft/`

Implements the DFT from scratch using the twiddle factor matrix and benchmarks it against MATLAB's built-in `fft()`.

The custom DFT is verified for correctness against `fft()` on a small 4-point signal, then both are timed on a 10,000-point random signal to demonstrate the practical runtime difference between O(N²) naive DFT and MATLAB's optimised FFT algorithm.

---

## Course

Signals and Systems — HAW Hamburg
