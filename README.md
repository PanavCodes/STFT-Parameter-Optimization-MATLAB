# 🎧 STFT Parameter Optimization (MATLAB)

A MATLAB-based project exploring the **Short-Time Fourier Transform (STFT)** by modifying its core parameters to analyze:

- ⏱️ Time-Frequency Resolution Trade-off  
- 📉 Spectral Leakage (Gibbs Phenomenon)  

This project is part of a **B.Tech Computer Engineering (CVT - Complex Variables & Transforms)** coursework at MPSTME, NMIMS.

---

## 📌 Project Overview

In standard speech enhancement systems, STFT parameters like frame size and window type are kept constant.  

This project **breaks that assumption** and experimentally demonstrates:

- How **frame size affects time vs frequency resolution**
- Why **window functions (Hamming vs Rectangular)** matter
- The **mathematical trade-offs** in signal processing

---

## 🧠 Key Concepts

### Short-Time Fourier Transform (STFT)

The STFT converts a time-domain signal into a time-frequency representation:
Y(l,k) = Σ y(t) · w(t - lP) · e^(-j2πtk/T)


---

## 🔬 What We Modified

### 🔹 Frame Size
- Compared **10 ms vs 32 ms**
- Results:
  - 10 ms → Better time resolution  
  - 32 ms → Better frequency resolution  

### 🔹 Window Function
- Compared:
  - Rectangular Window  
  - Hamming Window  

- Results:
  - Rectangular → High spectral leakage  
  - Hamming → Cleaner output  

---

## 📊 Results

### 🎯 Time-Frequency Trade-off

- **10 ms window**
  - Sharp vertical features
  - Captures sudden changes (good time resolution)

- **32 ms window**
  - Clear horizontal frequency bands
  - Better pitch/harmonics detection

---

### 🎯 Spectral Leakage

- **Rectangular Window**
  - Produces noise ("fuzziness") in spectrogram

- **Hamming Window**
  - Suppresses leakage
  - Cleaner frequency representation

---

---

## 🛠️ Tech Stack

- MATLAB
- Signal Processing Toolbox
- NOIZEUS Speech Dataset

---
