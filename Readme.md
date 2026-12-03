# Comparative Study of Screening Models in Monolayer MoS₂

A MATLAB-based computational project for studying and comparing electron–hole interaction potentials in monolayer molybdenum disulfide (MoS₂) using different dielectric screening models.

## Overview

The electron–hole interaction in two-dimensional (2D) semiconductors differs significantly from that in conventional bulk materials due to reduced dimensionality and nonlocal dielectric screening.

This project implements three theoretical models to investigate how screening mechanisms modify the electron–hole interaction potential as a function of particle separation:

1. Coulomb Potential
2. Rytova–Keldysh Potential
3. Two-Dimensional Thomas–Fermi Potential

The primary objective is to compare their spatial behavior, examine short-range and long-range limits, and investigate the influence of screening parameters on the interaction potential.

The project focuses exclusively on interaction potentials and dielectric screening. Exciton eigenstates and binding energies are outside its current scope.

## Physical Models

### 1. Coulomb Potential

The conventional Coulomb interaction with an effective dielectric constant is given by

$$
V_C(r)=-\frac{e^2}{4\pi\varepsilon_0\kappa r}
$$

where:

- $r$ is the electron–hole separation.
- $\kappa$ is the effective environmental dielectric constant.
- $\varepsilon_0$ is the vacuum permittivity.

This model provides a reference for comparison with more sophisticated screening descriptions.

### 2. Rytova–Keldysh Potential

The Rytova–Keldysh model accounts for the nonlocal dielectric response of atomically thin materials.

The interaction potential is expressed as

$$
V_{\mathrm{RK}}(r)=
-\frac{\pi C}{2r_0}
\left[
H_0\left(\frac{\kappa r}{r_0}\right)
-
Y_0\left(\frac{\kappa r}{r_0}\right)
\right]
$$

where:

- $C=e^2/(4\pi\varepsilon_0)$ is the Coulomb constant.
- $r_0$ is the intrinsic screening length.
- $H_0$ is the Struve function of order zero.
- $Y_0$ is the Bessel function of the second kind of order zero.

The model exhibits two characteristic regimes:

- **Short-range regime:** Approximately logarithmic dependence on electron–hole separation.
- **Long-range regime:** Recovery of the conventional Coulomb interaction.

### 3. Two-Dimensional Thomas–Fermi Potential

The 2D Thomas–Fermi model describes additional screening associated with free charge carriers.

Its Fourier-space interaction is

$$
V_{\mathrm{TF}}(q)=
-\frac{2\pi C}{\kappa(q+q_{\mathrm{TF}})}
$$

where $q_{\mathrm{TF}}$ represents the Thomas–Fermi screening wavevector.

The corresponding real-space potential is

$$
V_{\mathrm{TF}}(r)=
-\frac{C}{\kappa}
\left[
\frac{1}{r}
-
\frac{\pi q_{\mathrm{TF}}}{2}
\left(
H_0(q_{\mathrm{TF}}r)
-
Y_0(q_{\mathrm{TF}}r)
\right)
\right]
$$

This model describes free-carrier screening and is physically distinct from the intrinsic dielectric screening represented by the Rytova–Keldysh model.

Here,

$$
C=\frac{e^2}{4\pi\varepsilon_0}.
$$

## Numerical Parameters

The current simulation uses the following parameters:

| Parameter | Value | Unit |
|---|---:|---|
| Material | Monolayer MoS₂ | — |
| Effective dielectric constant ($$\kappa$$) | 2.45 | — |
| Rytova–Keldysh screening length ($$r_0$$) | 4.50 | nm |
| Thomas–Fermi wavevector ($$q_{\mathrm{TF}}$$) | 0.30 | nm⁻¹ |
| Coulomb constant ($$C$$) | 1.43996448 | eV·nm |
| Minimum separation | 0.02 | nm |
| Maximum separation | 20.0 | nm |
| Number of radial points | 500 | — |

**Note:** The screening length and Thomas–Fermi wavevector are configurable model parameters. Their current values are simulation settings and should not be interpreted as universally established material constants for MoS₂. The $q_{\mathrm{TF}}$ parameter sweep is used to investigate screening dependence.

## Project Structure

```text
MoS2-Screening-Potentials/
│
├── Src/
│   ├── main.m
│   ├── parameters.m
│   │
│   └── potentials/
│       ├── coulomb_potential.m
│       ├── keldysh_potential.m
│       └── thomas_fermi_potential.m
│
├── Results/
│
└── README.md
```

### Source Files

- `main.m`: Main simulation script, plotting routines, parameter analysis, and numerical validation.
- `parameters.m`: Central configuration of physical and numerical parameters.
- `coulomb_potential.m`: Coulomb interaction implementation.
- `keldysh_potential.m`: Rytova–Keldysh interaction implementation.
- `thomas_fermi_potential.m`: Two-dimensional Thomas–Fermi interaction implementation.

## Numerical Methodology

The simulation evaluates the interaction potentials over a predefined radial grid.

Special functions required by the Rytova–Keldysh and Thomas–Fermi models are evaluated using MATLAB numerical integration and built-in Bessel functions.

The Struve function of order zero is evaluated through

$$
H_0(x)=\frac{2}{\pi}
\int_0^{\pi/2}
\sin(x\sin\theta)\,d\theta
$$

This implementation avoids requiring a dedicated Struve-function toolbox.

## Validation Tests

Several numerical consistency tests are included.

### Long-Range Rytova–Keldysh Limit

The Rytova–Keldysh potential should approach the Coulomb potential at sufficiently large separations:

$$
\lim_{r\rightarrow\infty}V_{\mathrm{RK}}(r)
=
-\frac{C}{\kappa r}
$$

The relative difference between the two potentials is evaluated numerically.

### Short-Range Rytova–Keldysh Limit

At short distances, the potential approaches the logarithmic asymptotic expression:

$$
V_{\mathrm{RK}}(r)\simeq
-\frac{C}{r_0}
\left[
\ln\left(\frac{2r_0}{\kappa r}\right)-\gamma
\right]
$$

where $\gamma$ is the Euler–Mascheroni constant.

Numerical and asymptotic values are compared at several short-range distances.

### Zero-Screening Thomas–Fermi Limit

When the screening wavevector approaches zero, the Thomas–Fermi interaction should recover the Coulomb limit:

$$
\lim_{q_{\mathrm{TF}}\rightarrow 0}V_{\mathrm{TF}}(r)
=
V_C(r)
$$

The implementation includes an explicit zero-screening branch and checks the numerical difference.

## Simulation Results

### Coulomb vs. Rytova–Keldysh Potential

<p align="center">
  <img src="Results/02_Coulomb_vs_Keldysh.png" width="400">
</p>

### Comparison of Three Screening Models

<p align="center">
  <img src="Results/06_Three_Model_Comparison.png" width="400">
</p>

### Effect of Thomas–Fermi Screening Strength

<p align="center">
  <img src="Results/07_Thomas_Fermi_Parameter_Sweep.png" width="400">
</p>

## Visualization and Results

The project generates publication-style plots at 300 DPI.

Current visualizations include:

| Figure | Description |
|---|---|
| 01 | Coulomb interaction potential |
| 02 | Coulomb vs. Rytova–Keldysh potential |
| 04 | Short-range Rytova–Keldysh potential |
| 05 | Short-range Coulomb potential |
| 06 | Comparison of all three screening models |
| 07 | Effect of Thomas–Fermi screening strength |

Magnified inset plots are included in the comparison figures to examine the short-range behavior in greater detail.

Numerical potential data are also exported in CSV format for further analysis.

## Installation and Execution

### Requirements

- MATLAB
- A MATLAB version supporting `exportgraphics`
- No dedicated Struve-function toolbox is required.

### Running the Simulation

1. Clone or download this repository.
2. Open the project in MATLAB.
3. Navigate to the `Src` directory.
4. Run:

```matlab
main
```

The simulation automatically creates the `Results` directory if it does not already exist and saves the generated figures and numerical data there.

## Scope and Limitations

This project currently focuses on the numerical implementation and comparison of three screening models.

The following aspects are not included in the current version:

- Exciton Schrödinger equation solutions.
- Exciton binding-energy calculations.
- First-principles DFT calculations.
- Microscopic derivation of the Thomas–Fermi screening wavevector from carrier density and band structure.

The Thomas–Fermi parameter sweep should therefore be interpreted as a model-parameter study rather than a quantitative prediction for a specific carrier density.

## Future Development

Potential extensions include:

- Systematic analysis of the Rytova–Keldysh screening length.
- Investigation of environmental dielectric effects.
- Physically parameterized Thomas–Fermi screening.
- Independent numerical validation using Fourier–Bessel integration.
- Improved numerical stability at very small screening wavevectors.
- Extension to additional 2D semiconductor materials.

## References

1. Rytova, N. S. (1967). The screened potential of a point charge in a thin film. *Moscow University Physics Bulletin*, 22, 30–37.

2. Keldysh, L. V. (1979). Coulomb interaction in thin semiconductor and semimetal films. *JETP Letters*, 29, 658–661.

3. Cudazzo, P., Tokatly, I. V., & Rubio, A. (2011). Dielectric screening in two-dimensional insulators: Implications for excitonic and impurity states in graphane. *Physical Review B*, 84, 085406. https://doi.org/10.1103/PhysRevB.84.085406

4. Stern, F. (1967). Polarizability of a two-dimensional electron gas. *Physical Review Letters*, 18, 546–548. https://doi.org/10.1103/PhysRevLett.18.546

5. Berkelbach, T. C., Hybertsen, M. S., & Reichman, D. R. (2013). Theory of neutral and charged excitons in monolayer transition metal dichalcogenides. *Physical Review B*, 88, 045318. https://doi.org/10.1103/PhysRevB.88.045318

## License

This project is intended for academic and educational research. A license can be specified in the repository as the project develops.

## Author

**Douman**  
PhD Student in Photonics  
University of Tabriz

Research Interests: Photonic Crystals, Nonlinear Optics, Excitonic Physics, and Scientific Computing.

*This repository is an ongoing computational study. Model assumptions, numerical parameters, and validation procedures are documented to distinguish mathematical consistency from material-specific predictions.*
