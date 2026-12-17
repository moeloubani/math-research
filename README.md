# Math research

Moe Loubani’s research notes, developed with OpenAI’s ChatGPT and Codex agents. Each entry links to a short illustrated guide and the evidence behind the result.

## Research index

| Topic | Questions |
| --- | --- |
| [Coding theory](#coding-theory) | How many binary words fit, and how far must a local search move to improve a construction? |
| [Discrete geometry](#discrete-geometry) | How many points fit in a grid with no three on one line? |
| [Quantum state recovery](#quantum-state-recovery) | How many measurements identify a pure state? How much information do five numbers preserve? |
| [Probability and compression](#probability-and-compression) | How accurately can continuous encoders represent sparse distributions? |
| [Constrained spin systems](#constrained-spin-systems) | [Recover drives](#recovering-drives-from-spectra) · [Count zero modes](#zero-modes-and-counting-complexity) · [Preserve spectra](#preserving-spectra) |
| [Supersymmetric fermions](#supersymmetric-fermions) | How small can an energy gap get, and how hard is it to count states? |

Open a **PDF** for the question and result. Follow **Evidence** for proofs, source code, witnesses and verification logs. Lean links specify what was formally checked. Other entries rely on mathematical arguments, computations or both. Independent AI checks are separate from human peer review. No priority claim is implied.

## Coding theory

| Guide (PDF) | Result and scope | Evidence |
| --- | --- | --- |
| [A(32,12,15)](A32-2508-Guide.pdf) | At most 2,508 words of length 32 can have weight 15 and pairwise distance at least 12. The [646-word construction](https://aeb.win.tue.nl/codes/cwc/d12/a32.12.15.646H) gives a lower bound. | [Proof](codes/a32/A32-2508-Proof.pdf) · [Lean](codes/a32/A32Bound2508.lean) · [Hamming formulation](codes/a32/CheckHamming.lean) · [Reproduce](codes/a32/README.md) · [Log](codes/a32/verification.log) · [Brouwer’s table](https://aeb.win.tue.nl/codes/Andw.html#d12) |
| [Local improvements](Switch-Guide.pdf) | Starting from any of 262,144 codes in the tested family, reaching 647 words requires dropping at least 13. | [Search method](hall12.md) · [Two exhaustive checks](hall12.zip) |

## Discrete geometry

All entries use the no-three-in-a-line condition. For a 5 × 9 × 9 grid, the unrestricted maximum remains open.

| Guide (PDF) | Result and scope | Evidence |
| --- | --- | --- |
| [3 or 4 layers of 7 × 7](Grid-Guide.pdf) | Maxima of 42 and 52 points, respectively. | [Results](geometry.md) · [Lean proof of 42](Box3.lean) · [Searches](geometry.zip) |
| [3 × 8 × 8](Grid-Guide.pdf) | Maximum of 47 points. The 328 labelled optima form 27 symmetry classes. | [Details](geometry.md#three-layers-of-eight-by-eight) · [Lean witness](Box47.lean) · [Two searches](Grid-3x8x8.zip) |
| [3 or 4 layers of 9 × 9](Grid-3x9x9.pdf) | Maxima 53 and 68 respectively. The 568 labelled optima on three layers form 49 symmetry classes. | [Two computational searches, witnesses and logs](Grid-3x9x9.zip) |
| [5 × 9 × 9](Grid-5x9x9.pdf) | The unrestricted maximum is between 81 and 85 using the [81-point construction](Grid-Reflection.pdf). With both ends full, at most 81. With all four noncentral layers full, exactly 78. | [Computational checks and witness](Grid-5x9x9.zip) · [Four-layer prerequisite](Grid-3x9x9.zip) |
| [5 × 9 × 9 with reflection](Grid-Reflection.pdf) | Maximum 81 under reversal of the five layers. | [Exhaustive searches and witness](Grid-Reflection.zip) |

## Quantum state recovery

These results use exact real numbers. A binary measurement contributes one independent probability. The compression results measure error in trace distance.

| Guide (PDF) | Result and scope | Evidence |
| --- | --- | --- |
| [Pure four-level states](Nine-Observables.pdf) | Nine expectations are necessary and sufficient. One construction uses nine rank-two binary tests. A separate measurement uses ten outcomes. | [Proofs, matrix checks and inverse](Nine-Observables.zip) |
| [Five real outputs](Five-Outputs.pdf) | For mixed states in complex dimension n ≥ 5, a continuous encoder with arbitrary decoding attains optimal worst-case error 1−1/(n−2). | [Proofs and numerical checks](Five-Outputs.zip) |
| [Three and four levels](State-Records.pdf) | Optimal error as a function of output count for arbitrary density matrices on three or four levels. | [Proofs and checks](State-Records.zip) |
| [Pure qutrits](Qutrit-Compression.pdf) | Exact worst-case trace distance with continuous real outputs and mixed estimates allowed. Includes a separate variable-trace analysis. | [Proofs, prior work and examples](Qutrit-Compression.zip) |

## Probability and compression

The encoder is continuous and stores exact real coordinates. Error is measured in total variation.

| Guide (PDF) | Result and scope | Evidence |
| --- | --- | --- |
| [Sparse distributions](Sparse-Records.pdf) | When the support size is at most the output count, the bound is sharp in the stated prime-power cases and for all output counts up to five. | [Proofs and finite checks](Sparse-Records.zip) |
| [Larger supports](Probability-Records.pdf) | Sharp bounds for several families, including divisible label counts when the support cap exceeds the output count. | [Proofs and repetition search](Probability-Records.zip) |

## Constrained spin systems

The PXP model allows a spin to flip only if its neighbors are unexcited. Most entries study open two-leg ladders. The counting results also cover other graphs.

### Recovering drives from spectra

Recovery is local near unit drives, up to leg swap and reversal. A prefix of length *m* uses the first *m* even moments. The strongest eight-rung prefix bound appears first. Earlier studies use different readings or give intermediate bounds.

| Guide (PDF) | Result and scope | Evidence |
| --- | --- | --- |
| [With and without symmetry](PXP-30.pdf) | At eight rungs, 30 moments suffice for unrestricted drives. If some nonidentity symmetry survives, the shortest prefixes for 3–8 rungs have lengths 5, 6, 8, 9, 11 and 12. | [Proofs, witnesses and rank checks](PXP-30.zip) |
| [Five-rung precision](PXP-Precision.pdf) | An explicit cube-root bound from 27 normalized cosine traces with shared sampling times, for drives within 0.000002 of one. | [Analytic estimates and integer checks](PXP-Precision.zip) |
| [Cosine traces and moments](PXP-Readings.pdf) | At eight rungs, 26 specified cosine traces suffice. The earlier 37-moment test uses different data. | [Analytic proofs and finite rank checks](PXP-Readings.zip) |
| [Lower bounds and short lists](PXP-Bounds.pdf) | Exactly eight continuous invariant readings are needed at three rungs. The first 19 even moments suffice at six rungs and 33 suffice at eight. | [Topology, proofs and rank checks](PXP-Bounds.zip) |
| [Local spectral inverse](PXP-Inverse.pdf) | For 3–8 rungs, even moments recover nearby drives modulo the reflections. Sharp cube-root stability for moment data. | [Proof and modular replay](PXP-Inverse.zip) |
| [Earlier 31-moment bound](PXP-31.pdf) | Two finite rank calculations certify a prefix of 31 at eight rungs. | [Two finite rank checks and proof reduction](PXP-31.zip) |
| [32 moments and unordered pairs](PXP-Limits.pdf) | The first 32 even moments suffice at eight rungs near one. Continuous lower bounds at every length from three. Ten coordinates are optimal for two unordered 4D points. | [Topology, constructions and two rank checks](PXP-Limits.zip) |

### Zero modes and counting complexity

| Guide (PDF) | Result and scope | Evidence |
| --- | --- | --- |
| [Counting on graphs](PXP-Counting.pdf) | #P-complete under metric reductions. Deciding whether there is more than one zero mode is NP-complete. | [Proof and checks](PXP-Counting.zip) |
| [End and interior drives](PXP-Sixteen.pdf) | One zero through 16 rungs with rational end drive of reduced denominator divisible by 7. Off-center linear splitting through 13. | [Reduction, modular ranks and replay](PXP-Sixteen.zip) |
| [Single-rung changes](PXP-Fourteen.pdf) | At 14 rungs, changing any single rung splits 576 of 577 uniform zero modes linearly. | [Proof, code and two certificates](PXP-Fourteen.zip) |
| [PXP two-rung transfer](PXP-Transfer.pdf) | Exactly one zero for lengths 1–15 when the first-rung drive has reduced denominator divisible by 7. Separately, matching error ≤ √2 (2Δ+9)/t² for the specified attachment at any size. | [Proofs and modular checks](PXP-Transfer.zip) |
| [First-rung PXP drive](PXP-End.pdf) | Exactly one zero mode for amplitudes 1 + 7^(-k) at the first rung, k a positive integer, for lengths 1 through 13. | [78 modular certificates and code](PXP-End.zip) |
| [Open two-leg PXP ladder](PXP-Ladder.pdf) | Exactly one zero mode under an explicit family of rung drives. Uniform-drive counts checked through 12 rungs. | Mathematical proof and [rank checks](PXP-Ladder.zip) |

### Preserving spectra

| Guide (PDF) | Result and scope | Evidence |
| --- | --- | --- |
| [Unequal outer drives](PXP-Ratio.pdf) | Two extra rungs, positive bounded ratios away from zero, inner drives up to a small fraction of the outer scale. Exact local matching at two original rungs and optimal error order at 3–8. | [Proofs and independent calculations](PXP-Ratio.zip) |
| [Two unequal inner drives](PXP-Inner.pdf) | Optimal local matching error of order (g₁² + g₂²)/&#124;t&#124;⁶ for bounded inner drives at 3–8 original rungs. | [Analytic proofs and exact checks](PXP-Inner.zip) |
| [All original drives adjustable](PXP-Restoration.pdf) | Exact restoration on a two-rung target at t = 8 and for sufficiently large absolute t. Sharp sixth-order error locally at 3–8 original rungs for large absolute t. | [Proofs and exact checks](PXP-Restoration.zip) |
| [Preserving a PXP spectrum](PXP-Control.pdf) | Sixth-order matching for adjacent contacts, sharp across ladders with only the two old end drives adjustable within fixed bounds. Fourth-order limit on nearby onsite controls for a six-site example. | [Proofs and computations](PXP-Control.zip) |

## Supersymmetric fermions

| Guide (PDF) | Result and scope | Evidence |
| --- | --- | --- |
| [Uniform supersymmetric fermions](Fermion-Cycles.pdf) | Counting zero modes is #P-complete on a planar family of degree 2–3. | [Proof and checks](Fermion-Cycles.zip) |
| [Separated fermion bands](Fermion-Bands.pdf) | Check weights 1 and other magnitudes at most 10⁻²⁵ give positive energies ≥ 0.99997. Counting a specified band is #P-complete under metric reductions on the supplied family at the stated two weights. | [Proof and multiplier checks](Fermion-Bands.zip) · [Cycle construction](Fermion-Cycles.zip) |
| [Particle-resolved energy counts](Fermion-Spacing.pdf) | At weights 1 and 10⁻⁷ the graph determines counts through band 16,000. For fixed template and band k, each sector count at fixed offset is polynomial in spacing of degree at most 2k. | [Proofs and checks](Fermion-Spacing.zip) · [Band prerequisite](Fermion-Bands.zip) · [Cycles](Fermion-Cycles.zip) |
| [Unit-weight fermion gaps](Fermion-Decay.pdf) | A planar bipartite family with 13k+7 sites and one zero state has gap at most (4/5)^k. Separately, no common positive gap for the clause family across spacings. | [Proofs and exact local checks](Fermion-Decay.zip) |
| [Low-energy multiplicity](Fermion-Multiplicity.pdf) | For each even k ≥ 2 a unit-weight fermion graph on 22k+2 sites has one zero and at least 2^(k+1) positive states up to energy (4/5)^k, counting multiplicity. | [Proofs and checks](Fermion-Multiplicity.zip) |
| [Blocking and deletion](Fermion-Blocking.pdf) | On triangle-free graphs of maximum degree three, deleting k vertices and projecting to zero energy has squared norm at most (188/189)^k on zero modes. Sharp over this class. | [Proofs and equality checks](Fermion-Blocking.zip) |
| [Positive energies](Fermion-Gap.pdf) | Two finite examples at uniform weight have positive energies below ¼. The separated bands result improves the earlier size-dependent guarantee. | [Proof and verifier](Fermion-Gap.zip) · Nine parts below |

<details id="fermion-vector-files">
<summary>Download the nine vector files for the positive-energy checks</summary>

To reproduce the two positive-energy examples, download all nine parts and follow the assembly and checksum instructions in the [verification archive](Fermion-Gap.zip).

[00](Fermion-Vectors.part00) · [01](Fermion-Vectors.part01) · [02](Fermion-Vectors.part02) · [03](Fermion-Vectors.part03) · [04](Fermion-Vectors.part04) · [05](Fermion-Vectors.part05) · [06](Fermion-Vectors.part06) · [07](Fermion-Vectors.part07) · [08](Fermion-Vectors.part08)

</details>

---

[Back to the research index](#research-index) · [Report a correction, independent check or earlier result](https://github.com/moeloubani/math-research/issues)
