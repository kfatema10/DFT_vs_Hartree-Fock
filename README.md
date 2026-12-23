DFT vs. Hartree-Fock: Detection of Tetrachlorobutadiene (TCBD) Isomers

A computational chemistry repository supporting the comparative investigation of Density Functional Theory (DFT) and Hartree-Fock (HF) methodologies for geometry optimization and simulated infrared (IR) vibrational spectroscopy of nine Tetrachlorobutadiene (TCBD) isomers.

Overview

Accurate characterization of chlorinated hydrocarbons requires accounting for electron correlation effects that mean-field approximations like Hartree-Fock (HF) fail to capture. This repository contains the input geometries, computational workflows, and spectral analysis data comparing HF against DFT (B3LYP and B3LYP-D3BJ functionals) across nine distinct TCBD isomers.

Key Findings

• Superior Spectral Accuracy: DFT (B3LYP and B3LYP-D3BJ) yields well-defined, consistent vibrational peaks across all nine TCBD isomers compared to HF.
• Functional Group Detection: Characteristic vibrational modes—including C–Cl stretching, C=C stretching and bending, and C–H stretching and bending—are reliably resolved using DFT, whereas HF exhibits inconsistencies and misses key peaks in the C–H stretching region.
• Complementarity with Other Techniques: Because closely spaced vibrational modes can cause peak overlap in simulated IR spectra, coupling DFT-IR predictions with NMR or Raman spectroscopy is recommended for unambiguous isomer differentiation.

Computational Methodology

The workflow implemented in this study follows four primary stages:
1. Structure Construction: Initial 3D molecular geometries were built for all 9 Tetrachlorobutadiene (TCBD) isomers, varying the spatial arrangement of chlorine and hydrogen atoms.
2. Geometry Optimization: Ground-state equilibrium geometries were optimized using DFT (B3LYP and dispersion-corrected B3LYP-D3BJ) alongside reference Hartree-Fock calculations.
3. Vibrational Frequency & IR Simulation: Harmonic vibrational frequencies and IR intensities were computed on the optimized geometries across tailored basis sets, and molecular structures/normal modes were visualized using Molden.
4. Validation & Benchmarking: Simulated DFT and HF IR spectra were cross-referenced against published experimental and theoretical literature data to evaluate functional group assignment accuracy.

Repository Structure

Show Code
Download diagram SVG
(Update folder names above to match your exact repository layout.)

Software & Tools Used

• Electronic Structure Methods: Hartree-Fock (HF), DFT (B3LYP, B3LYP-D3BJ)
• Quantum Chemistry Package: [e.g., Gaussian 16 / ORCA / GAMESS — insert software used]
• Molecular & Spectral Visualization: Molden

Author

Kaniz Fatema
Ph.D. Student, Department of Materials Science and Chemical Engineering
Stony Brook University, Stony Brook, NY, USA
Email: fatemache10@gmail.com

Citation

If you use the geometries, data, or workflows from this repository in your research, please cite:
Fatema, K., et al. (2025). Detection of Tetrachlorobutadiene Isomers Using Density Functional Theory Methods: A Comparative Study of Hartree-Fock and Density Functional Theory Analysis. [Journal Name / JMSM, Volume(Issue), Pages / DOI].

Keywords

Density Functional Theory (DFT) • Hartree-Fock (HF) • Tetrachlorobutadiene (TCBD) • IR Spectra • Geometry Optimization • B3LYP • B3LYP-D3BJ • Vibrational Spectroscopy
