# Load Frequency Control with GA- and PSO-Optimized PID (published research)

MATLAB/Simulink models from my undergraduate research at GIKI on **load frequency control (LFC)**, which keeps a power system's frequency at 60 Hz when the load suddenly changes. The work compares conventional control with PID controllers whose gains are tuned by a **Genetic Algorithm (GA)** and **Particle Swarm Optimization (PSO)**, in both an isolated (single-area) system and a two-area interconnected system.

## Publications

1. **S. Ejaz**, M. Ayaz, D.-e-Z. Baig, M. Dawood, M. A. Ul Haq and L. Rathi, "Impact of Load Variations on the Stability of GA-Optimized PID Controllers in Isolated Power Systems," *2024 19th International Conference on Emerging Technologies (ICET)*, Topi, Pakistan, 2024, pp. 1–6. [doi:10.1109/ICET63392.2024.10935190](https://doi.org/10.1109/ICET63392.2024.10935190)
2. M. Ayaz, D.-e-Z. Baig, S. M. H. Rizvi, **S. Ejaz**, M. A. Ul Haq and L. Rathi, "Advanced Power System Optimization: Evaluation of Automatic Generation Control Techniques in Two-Area Networks," *2024 21st International Bhurban Conference on Applied Sciences and Technology (IBCAST)*, Islamabad, Pakistan, 2024. [doi:10.1109/IBCAST61650.2024.10876970](https://doi.org/10.1109/IBCAST61650.2024.10876970)

All my publications: [Google Scholar](https://scholar.google.com/citations?hl=en&user=Xa-961MAAAAJ)

The paper PDFs aren't included because the publisher holds the copyright. Please use the links above.

## Paper 1: GA-optimized PID under load variations (isolated system)

![Simulink model](images/simulink_model.png)

- An isolated power plant (governor, turbine, generator/load) modelled in Simulink, with sudden load increases and decreases.
- **Case 1:** no secondary control. The frequency doesn't return to 60 Hz after a load change.
- **Case 2:** conventional PID controller.
- **Case 3:** PID gains (Kp, Ki, Kd) tuned with MATLAB's GA (Optimization Toolbox) to minimise the **ITAE** (integral of time-weighted absolute error), tuned for a 0.2 pu (50 MW) load step.
- The tuned controller was then tested across load increments of 25–55 MW and decrements of −25 to −50 MW.

**Finding:** the GA-optimized PID is fast with negligible overshoot for small changes (25–30 MW), but settling time and oscillations grow for larger changes (35–55 MW). A controller tuned at one operating point loses robustness elsewhere, which points to the need for adaptive tuning.

![GA flowchart](images/ga_flowchart.png)

## Paper 2: AGC in a two-area network

A two-area interconnected system linked by a tie-line, comparing conventional AGC, tie-line bias control, PSO-tuned PID and GA-tuned PID. The GA-tuned controller gave the fastest, most precise recovery of frequency and tie-line power after load disturbances.

## Files

| Path | What it is |
|---|---|
| `simulink/case1_isolated_uncontrolled.slx` | Isolated system with no secondary control (paper 1, case 1) |
| `simulink/case2_isolated_pid.slx` | Isolated system with a conventional PID (paper 1, case 2) |
| `simulink/case2_isolated_pid_ga_tuning.slx` | PID model set up for GA tuning: gains read from workspace variable `k`, ITAE sent to the workspace |
| `matlab/tuning_cost.m` | Cost function for the GA: runs the model with gains `k` and returns the final ITAE |
| `simulink/two_area_agc.slx` | Two-area interconnected system model (governors, turbines, tie-line) from the AGC work |

## Run the GA tuning

```matlab
% MATLAB R2023a or later, with Simulink and the Global Optimization Toolbox
nvars = 3;                                  % [Kp Ki Kd]
lb = [0 0 0]; ub = [10 10 10];              % search range for the gains
opts = optimoptions('ga', 'PopulationSize', 30, 'MaxGenerations', 50, 'Display', 'iter');
k_best = ga(@tuning_cost, nvars, [], [], [], [], lb, ub, [], opts);
```

Keep `tuning_cost.m` and the `.slx` files in the same folder (or on the MATLAB path). The bounds and GA settings above are reasonable starting values; adjust them for your own system.

**Tools:** MATLAB, Simulink, Global Optimization Toolbox
