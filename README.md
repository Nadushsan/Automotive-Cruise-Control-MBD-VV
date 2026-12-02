# Automotive Cruise Control — Model-Based Design & V&V

![MATLAB](https://img.shields.io/badge/MATLAB-R2026b-orange)
![Simulink](https://img.shields.io/badge/Simulink-Model_Based_Design-blue)
![Testing](https://img.shields.io/badge/Automated_Tests-4%2F4_PASS-brightgreen)
![Domain](https://img.shields.io/badge/Domain-Automotive-purple)
![Status](https://img.shields.io/badge/Status-Completed-success)

## 1. Project Overview

This project presents the mathematical modeling, simulation,
control design and automated verification and validation (V&V)
of a simplified automotive cruise control system using
MATLAB and Simulink.

The main objective is to maintain a reference speed while
minimizing overshoot, settling time and tracking error,
even in the presence of a simulated external disturbance.

The project follows a Model-Based Design (MBD) approach,
from requirements definition to automated performance validation.

## 2. Project Objectives

- Model simplified vehicle longitudinal dynamics.
- Analyze open-loop and closed-loop system behavior.
- Design and tune a PI controller.
- Evaluate system performance and disturbance rejection.
- Automate simulation-based verification and validation.
- Generate automatic PASS/FAIL test reports.
- Export numerical results and performance graphs.

## 3. Tools and Technologies

| Tool / Technology | Application |
|---|---|
| MATLAB R2026b | Numerical analysis and automated testing |
| Simulink | System modeling and simulation |
| Control Theory | Mathematical system analysis |
| PI Controller | Feedback control |
| Model-Based Design | Model-driven development workflow |
| Verification & Validation | Requirements-based testing |
| CSV | Automated test result reporting |
| GitHub | Version control and documentation |

## 4. Development Methodology

```mermaid
flowchart TD
    A[Requirements Definition] --> B[Mathematical Modeling]
    B --> C[Open-Loop Simulation]
    C --> D[Closed-Loop Design]
    D --> E[PI Controller Tuning]
    E --> F[Disturbance Rejection]
    F --> G[Automated MATLAB Testing]
    G --> H[Performance Evaluation]
    H --> I[PASS / FAIL Report]
    I --> J[Results and Documentation]
```

## 5. Simulation Architecture

The project contains three Simulink models.

### Open-Loop Model

The first model represents the simplified system dynamics
without feedback control.

Its purpose is to analyze the natural system response
and identify its limitations.

### Closed-Loop Model

The second model introduces feedback control.

The controller continuously compares the simulated speed
with the reference speed and reduces the tracking error.

### Disturbance Rejection Model

The third model introduces an external disturbance using
a Step block.

The objective is to evaluate the system's ability to recover
its reference speed after a simulated perturbation.

The simulation data are exported to MATLAB using a
To Workspace block.

## 6. System Requirements

| ID | Requirement | Acceptance Criterion |
|---|---|---|
| REQ-01 | Reference speed | 20 m/s |
| REQ-02 | Settling time | <= 10 s |
| REQ-03 | Overshoot | <= 5% |
| REQ-04 | Final tracking error at 30 s | <= 0.1 m/s |
| REQ-05 | Nominal stability | No persistent oscillations |
| REQ-06 | Disturbance rejection | Final recovery error <= 0.1 m/s |

These requirements were defined for educational simulation
and performance evaluation.

## 7. Controller Performance Analysis

Several PI controller configurations were evaluated
through simulation.

The objective was to reduce overshoot while maintaining
acceptable response time and tracking accuracy.

| Configuration | Approximate Overshoot |
|---|---:|
| Initial PI configuration | 11% |
| Intermediate configuration | 6.5% |
| Final configuration | 3.58% |

The overshoot was reduced by approximately 67% compared
with the initial configuration.

## 8. Automated Verification & Validation

A MATLAB script was developed to automate the following tasks:

- Execute the Simulink model.
- Extract simulation data.
- Calculate maximum speed and overshoot.
- Estimate the settling time.
- Calculate the final tracking error.
- Evaluate disturbance rejection.
- Compare measurements with acceptance criteria.
- Generate PASS/FAIL results.
- Export the validation report as a CSV file.
- Generate and export the performance graph.

## 9. Automated Test Results

| Test | Measured Value | Acceptance Criterion | Status |
|---|---:|---:|:---:|
| Overshoot | 3.5794% | <= 5% | PASS |
| Settling Time | 3.3996 s | <= 10 s | PASS |
| Final Error | 0.055063 m/s | <= 0.1 m/s | PASS |
| Disturbance Rejection | 0.0002213 m/s | <= 0.1 m/s | PASS |

**Tests passed: 4/4**

**Success rate: 100%**

All four implemented automated tests passed for the
evaluated simulation scenario.

## 10. Disturbance Rejection Results

| Parameter | Measured Value |
|---|---:|
| Reference speed | 20 m/s |
| Disturbance application time | 30 s |
| Simulated disturbance | 500 N |
| Speed before disturbance | 20.0551 m/s |
| Minimum speed after disturbance | 19.6270 m/s |
| Speed drop | 0.4281 m/s |
| Recovered speed | 19.9998 m/s |
| Recovery error | 0.0002213 m/s |

The simulation demonstrates that the feedback controller
can compensate for the modeled disturbance and recover
the reference speed.

## 11. Performance Visualization

![Cruise Control Performance](Cruise_Control_Performance.png)

The graph illustrates:

- The simulated speed response.
- The reference speed.
- The ±5% tolerance limits.
- The disturbance application time.
- The recovery of the simulated system.

## 12. Project Structure

```text
Automotive-Cruise-Control-MBD-VV/
│
├── Cruise_Control_OpenLoop.slx
├── Cruise_Control_ClosedLoop.slx
├── Cruise_Control_Disturbance.slx
├── Cruise_Control_Validation.m
├── Cruise_Control_Test_Results.csv
├── Cruise_Control_Performance.png
└── README.md
```

| File | Description |
|---|---|
| Cruise_Control_OpenLoop.slx | Open-loop simulation |
| Cruise_Control_ClosedLoop.slx | Closed-loop simulation |
| Cruise_Control_Disturbance.slx | Disturbance rejection simulation |
| Cruise_Control_Validation.m | Automated validation script |
| Cruise_Control_Test_Results.csv | Numerical test results |
| Cruise_Control_Performance.png | Performance visualization |
| README.md | Project documentation |

## 13. How to Run

### Prerequisites

- MATLAB R2026b
- Simulink

### Execution

1. Clone or download this repository.
2. Open MATLAB.
3. Navigate to the project directory.
4. Keep the MATLAB script and Simulink models in the same folder.
5. Run the following command in the MATLAB Command Window:

```matlab
Cruise_Control_Validation
```

The script automatically executes the simulation and generates:

- Performance measurements.
- PASS/FAIL validation results.
- A CSV test report.
- A PNG performance graph.

## 14. Key Skills Demonstrated

- MATLAB and Simulink
- Model-Based Design (MBD)
- Feedback Control
- PI Controller Analysis
- System Modeling and Simulation
- Controller Performance Evaluation
- Requirements-Based Testing
- Automated Verification & Validation
- Model-in-the-Loop Simulation
- Numerical Data Analysis
- Technical Documentation
- Version Control with GitHub

## 15. Limitations

This project is an educational simulation based on a
simplified linear mathematical model.

The automated validation covers four performance tests
for a specific simulated scenario.

The numerical measurements depend on the simulation
solver and recorded time samples.

The model has not been tested on a physical vehicle
and is not intended for real-world deployment.

## 16. Future Work

- Additional virtual test scenarios.
- Model parameter sensitivity analysis.
- Improved numerical measurement accuracy.
- Automated regression testing.
- Requirements traceability.
- Simulink Test integration.
- Extended academic Model-in-the-Loop testing.

## 17. Author

**Nada Oualadi**

Engineering Student — INPT

Embedded Systems & Digital Services

GitHub: [Nadushsan](https://github.com/Nadushsan)

## 18. Conclusion

This project demonstrates an educational Model-Based Design
workflow, covering mathematical modeling, system simulation,
feedback control analysis, controller performance evaluation,
disturbance rejection and automated verification and validation.

The results demonstrate the effectiveness of the evaluated
controller configuration within the simplified simulation model,
with all four implemented automated tests successfully passed.
