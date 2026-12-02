# Automotive Cruise Control — MBD & V&V

![MATLAB](https://img.shields.io/badge/MATLAB-R2026b-orange)
![Simulink](https://img.shields.io/badge/Simulink-Model_Based_Design-blue)
![Testing](https://img.shields.io/badge/Automated_Tests-4%2F4_PASS-brightgreen)

## Project Overview

This project focuses on the modeling, simulation and automated
validation of a simplified automotive cruise control system
using MATLAB and Simulink.

The objective is to maintain a reference speed while minimizing
settling time, overshoot and steady-state error, and evaluating
the system's response to external disturbances.

## Project Objectives

- Mathematical modeling of vehicle longitudinal dynamics.
- Open-loop and closed-loop simulation.
- PI controller design and tuning.
- Disturbance rejection analysis.
- Model-Based Design (MBD).
- Automated Verification & Validation (V&V).
- Automatic generation of test reports and performance graphs.

## Tools and Technologies

- MATLAB R2026b
- Simulink
- Control Theory
- PI Control
- Model-Based Design
- Automated Testing
- CSV Reporting
- GitHub

## Methodology

1. Define system requirements.
2. Develop the mathematical model.
3. Simulate the open-loop system.
4. Implement the closed-loop control model.
5. Evaluate different PI controller settings.
6. Introduce a simulated external disturbance.
7. Automate performance measurements using MATLAB.
8. Generate PASS/FAIL reports and export results.

## Automated Validation Results

| Test | Measured | Requirement | Status |
|---|---:|---:|:---:|
| Overshoot | 3.5794% | <= 5% | PASS |
| Settling Time | 3.3996 s | <= 10 s | PASS |
| Final Error | 0.055063 m/s | <= 0.1 m/s | PASS |
| Disturbance Rejection | 0.0002213 m/s | <= 0.1 m/s | PASS |

**Success rate: 100% — 4/4 implemented tests passed.**

## Disturbance Rejection Results

- Reference speed: 20 m/s
- Minimum speed after disturbance: 19.6270 m/s
- Speed drop: 0.4281 m/s
- Recovered speed: 19.9998 m/s

## Performance Visualization

![Performance](results/Cruise_Control_Performance.png)

## Project Structure

```text
Automotive-Cruise-Control-MBD-VV/
├── models/
├── scripts/
├── results/
├── screenshots/
├── docs/
└── README.md
```

## Key Skills Demonstrated

- System modeling and simulation
- Feedback control
- Controller performance analysis
- Requirements-based testing
- MATLAB scripting
- Automated performance evaluation
- Technical documentation

## Technical Report

A detailed technical report is available in the docs directory.

## Limitations and Future Work

This project is an educational simulation based on a simplified
linear mathematical model. It has not been validated on a real
vehicle and is not intended for deployment.

Future academic work may include:

- Additional virtual test scenarios.
- Model parameter sensitivity analysis.
- Requirements traceability.
- Improved numerical measurement accuracy.
- Model-in-the-Loop (MIL) testing.

## Author

Nada Oualadi

Engineering student at INPT

Embedded Systems & Digital Services

## Conclusion

This project demonstrates a complete educational workflow,
from mathematical modeling to automated simulation-based
verification and validation using MATLAB and Simulink.
