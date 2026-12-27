# Medical Imaging — Project: Ultrasound Transducer Acoustic Simulation (SFP vs. MFP)

A MATLAB-based acoustic simulation and comparative analysis of **Single-Focus (SFP)** and **Multi-Focus Phased (MFP)** ultrasound transducers operating at **1 MHz** and **3 MHz** in soft tissue ($c = 1540\text{ m/s}$).

## Project Scope & Key Results

### 1. Spatial Pressure Distribution (`part1.m`)
* Simulated 3D acoustic pressure fields via spherical wave superposition:
  $$P_{\text{total}}(x, y, z) = \sum_{i=1}^{N} \frac{e^{-jk r_i}}{r_i}$$
* **Configurations:**
  * **MFP Transducer:** 7 concentric ring sources ($R \in [20.00, 28.87]\text{ mm}$, $D \in [4.60, 12.10]\text{ mm}$), producing multi-peak interference patterns and an extended focal zone.
  * **SFP Transducer:** Single curved element ($R = 24.4\text{ mm}$, $D = 12.1\text{ mm}$), producing a single well-defined focal spot with minimal sidelobes.
* **Frequency Effect:** Operating at **3 MHz** yields tighter focusing and narrower focal spots compared to **1 MHz** due to the shorter wavelength.

### 2. Lateral Resolution & Depth of Field (`lateral.m`)
Evaluated using $\Delta x = 1.22 \frac{\lambda F}{D}$ and $\text{DOF} \approx 2\lambda \left(\frac{F}{D}\right)^2$ (comparing SFP against the 4th ring of the MFP transducer, $F = 24.45\text{ mm}, D = 9.16\text{ mm}$):

| Metric | Frequency | SFP | MFP |
| :--- | :---: | :---: | :---: |
| **Lateral Resolution (mm)** | 1 MHz | 3.789 | 5.015 |
| **Lateral Resolution (mm)** | 3 MHz | 1.263 | 1.672 |
| **Depth of Field — DOF (mm)** | 1 MHz | 12.524 | 21.944 |
| **Depth of Field — DOF (mm)** | 3 MHz | 4.175 | 7.315 |

* Demonstrates the core ultrasound trade-off: higher frequency improves lateral resolution at the expense of a shorter Depth of Field.

### 3. Near-Field Length Comparison (`Nearfield.m`)
* Computed using the full effective aperture diameter ($D = 12.10\text{ mm}$, $a = D/2$) via $N = \frac{a^2}{\lambda}$.
* Both transducers exhibit identical near-field lengths: **23.77 mm** at 1 MHz and **71.30 mm** at 3 MHz.

### 4. Far-Field Directivity Function (`Directivity.m`)
* Modeled circular aperture directivity using the first-order Bessel function:
  $$D(\theta) = \frac{2 J_1(k a \sin\theta)}{k a \sin\theta}$$
* At **3 MHz**, the main lobe is significantly narrower and side lobes decay faster than at **1 MHz**, yielding higher angular resolution.

### 5. Axial Resolution Comparison (`Axial.m`)
* Calculated for a 1-cycle pulse ($n = 1$) via $\text{AR} = \frac{n\lambda}{2}$.
* Improves from **0.770 mm** at 1 MHz to **0.257 mm** at 3 MHz (independent of transducer aperture, hence identical for SFP and MFP).

## Repository Structure
* `part1.m` — 3D spatial pressure field simulation and 2D cross-sectional visualization (`z–x` plane).
* `lateral.m` — Lateral resolution and Depth of Field (DOF) computation.
* `Nearfield.m` — Near-field acoustic modeling and Fresnel zone length calculation.
* `Directivity.m` — Far-field directivity pattern plotting using Bessel functions.
* `Axial.m` — Axial resolution calculation across operating frequencies.
* `Report_810101502_2.pdf` — Full technical report with derivations, plots, and comparative analysis.

## Tools
* **MATLAB**
```[cite: 287, 291, 292, 293, 294, 295, 296, 297, 298, 299, 300, 301, 302, 303, 304, 305]

اگر پروژه بعدی هم آماده است، بفرستید تا برای آن هم بنویسم.
