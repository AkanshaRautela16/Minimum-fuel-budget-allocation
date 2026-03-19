# Minimum Fuel budget allocation in Consensus in Multi-Agent Systems

This repository contains the numerical simulations and MATLAB algorithms for achieving minimum fuel consensus in multi-agent networks. 

The codebase explores various agent configurations (including 3-agent and 6-agent systems) and provides robust tools for computing reachable and attainable sets across 18 distinct consensus sequence cases.

## Author(s)
* **Akansha Rautela^, Deepak Patil^, Ameer Mulla^^, Indra Narayan Kar^** - *^Indian Institute of Technology (IIT) Delhi*, *^^Indian Institute of Technology (IIT) Dharwad*

## Repository Structure

The repository is organized to separate the core execution logic from specific sequence cases, historical archives, and generated outputs:

* **`main_fuel_consensus.m`**: The primary entry point script for running the current iteration of the minimum fuel simulations (updated from the September iteration).
* **`src/`**: Source code directory.
  *  Contains the 18 specific agent consensus sequence configurations (`case_1.m` through `case_18.m`).
  * `attainable_sets/`: Scripts to compute the geometric attainable and reachable sets (e.g., `three_agent_attain_set.m`, `six_agent_attain_set.m`).
  * `utils/`: Helper functions, including custom trajectory plotting logic (`trajectory_plots.m`).
  * `archive/`: Older iterations of the main execution file (e.g., `aug28mainfile.m`, `Sep1mainfile.m`) preserved for developmental reference.
* **`results/`**: Generated outputs and visualizations.
  * `figures/`: Contains all generated trajectory plots, triplet plots, and attainable set visuals (`.fig`, `.eps`, `.png`).
* **`docs/`**: Supporting text documentation, sequence notes, and Gröbner basis case lists (`GBcaseslist.txt`).

## Prerequisites & Dependencies

To reproduce the results and figures in this repository, you will need:

* **MATLAB** (Recommended: R2022b or newer)
  * Control System Toolbox (recommended for standard linear system functions and multi-agent dynamics)

## Getting Started

### 1. Running the Core Simulation
To execute the primary consensus algorithm:
1. Open MATLAB and set your Current Folder to the root of this repository.
2. Ensure the `src/` folder and its subdirectories are added to your MATLAB path.
3. Run the main script from the Command Window:
   ```matlab
   main_fuel_consensus
