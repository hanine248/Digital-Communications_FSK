# Digital Communications – Non-Coherent BFSK

## 📡 Project Description
This project implements a **Binary Frequency Shift Keying (BFSK)** communication system using **MATLAB and Simulink**.

The system includes:
- Random binary message generation
- BFSK modulation
- AWGN channel
- Non-coherent quadrature demodulation
- BER simulation and theoretical comparison

---

## 📁 Project Structure
- `matlab/` → MATLAB implementation and BER analysis
- `simulink/` → Full BFSK Simulink model
- `result/` → Project results on graphs

---

## 🧪 MATLAB Implementation
The MATLAB script performs:
- BFSK modulation (fc0 = 3 kHz, fc1 = 3.5 kHz)
- Non-coherent energy detection
- BER vs SNR evaluation
- Comparison with theoretical BFSK BER

File: `matlab/fsk_project.m`

---

## 🔧 Simulink Model
The Simulink model implements:
- Binary source
- Frequency selection
- Quadrature correlators
- Integrators and energy detectors
- Decision logic

File: `simulink/fsk2.slx`

---

## 🛠 Tools Used
- MATLAB
- Simulink
- Digital Communications Toolbox

---

## 👤 Author
**Hanin Tarhini**  
Telecommunications Engineering
