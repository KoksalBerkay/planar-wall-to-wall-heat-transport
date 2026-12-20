# Sharp scaling for steady two-dimensional wall-to-wall heat transport

[Köksal Berkay Denktaş](https://orcid.org/0009-0008-9261-1007) · [Paper (PDF)](paper/Denktas%20-%20Sharp%20scaling%20for%20steady%20two-dimensional%20wall-to-wall%20heat%20transport.pdf) · [LaTeX](paper/paper.tex) · [Figure source](paper/layers.tex)

How much heat can a steady flow carry between a hot plate and a cold one for a fixed budget of squared velocity gradients? In a two-dimensional periodic strip of height one, take incompressible velocities that vanish at both plates. The temperature solves the stationary advection–diffusion equation with diffusivity one and plate temperatures one and zero.

For a budget of Pe², the maximum heat flux in the sense of a supremum has the following order as Pe grows at fixed horizontal period L.

$$
\mathrm{Nu}_{\max}(\mathrm{Pe},L)\asymp
\frac{\mathrm{Pe}^{2/3}}{(\log\mathrm{Pe})^{4/3}}.
$$

## What the paper adds

The upper bound holds uniformly in L. The matching lower bound comes from the [branching flows of Tobasco and Doering](https://arxiv.org/abs/1612.05199), with the [detailed construction](https://arxiv.org/abs/1712.08945) allowing a threshold that depends on L. This gives the weak bound and the scaling proposed in [Anuj Kumar’s Conjectures 1.3 and 1.4](https://arxiv.org/abs/2205.03367) with P = Pe². The result determines the logarithmic exponent, leaving the limiting prefactor open.

A cutoff depending on the streamfunction keeps the full wall flux at the bottom. Advection makes no contribution to its change with height. Estimating diffusive exchange and summing over successive doublings of distance from the wall forces the logarithmic loss.

For steady planar Rayleigh–Bénard convection the kinetic energy balance then gives an upper bound of order Ra¹ᐟ²/(log Ra)² uniform in positive Prandtl number and period. The matching passive-scalar construction need not solve the momentum equation. The proof does not cover time-dependent flows or three-dimensional flow.

## Verification

Run `./check.sh` with Lean 4.36.0 and Python 3.9 or later. The [toolchain pin](lean-toolchain) works with elan. To specify a compiler directly use `LEAN=/absolute/path/to/lean ./check.sh`. No Mathlib or third-party Python package is needed.

| Scope | Evidence |
| --- | --- |
| Finite recurrence with a terminal term, integer majorants and budget factors 32 and 8 | [PlanarHeat.lean](PlanarHeat.lean), including finiteBalance, enstrophyBudget and thermalBudget |
| Integer arithmetic in the cutoff constants | cutoffDenominators in the same file |
| Rational convolution and polynomial checks | [tests.py](tests.py), 1,536 deterministic cases |
| Theorem 1, Lemma 2, Corollary 3 | Analytic proofs in the manuscript, including the real inequalities and PDE steps. The lower construction is cited. |

The script checks the compiler version and compares the axiom report with [AXIOMS.txt](AXIOMS.txt). Lean works with natural-number data. The paper explains the passage to rationals and separately proves the estimates for real energies.

## Build the manuscript

Use pdfLaTeX with AMS classes, Latin Modern, microtype, TikZ and hyperref. Keep both TeX files together. From the repository root run

```sh
cd paper
export SOURCE_DATE_EPOCH=1797724800 FORCE_SOURCE_DATE=1
for i in 1 2 3; do
  pdflatex -halt-on-error -interaction=nonstopmode paper.tex || exit 1
done
```

The output is `paper/paper.pdf`. Exact bytes can depend on the TeX distribution.

[Citation](CITATION.cff) · [CC BY 4.0](LICENSE)
