# Math research

I’m Moe Loubani. I’m working with OpenAI’s ChatGPT and Codex agents to investigate finite problems in coding theory, discrete geometry, continuous compression and quantum systems. This repository collects proofs, verification logs and reproducible searches. Corrections, independent checks and references to earlier results are welcome in [Issues](https://github.com/moeloubani/math-research/issues).

Results are listed in research order. Later notes refine earlier bounds. The A(32,12,15) argument and specific geometry files have Lean proofs as marked. The other notes use mathematical arguments, computer checks or both. Independent AI reviews are not human peer review. This collection makes no blanket claim of priority.

## Read the illustrated guides

| PDF | What it covers |
| --- | --- |
| [Why 2,509 patterns cannot fit](A32-2508-Guide.pdf) · 3 pages | A switch diagram, a plain-language explanation and the full parity argument. |
| [Can 646 patterns become 647?](Switch-Guide.pdf) · 2 pages | How the twelve-deletion search handles 262,144 starting codes at once. |
| [No three in a line](Grid-Guide.pdf) · 3 pages | Layer diagrams for 42 and 47 points, plus the evidence for the other boxes. |
| [Three and four 9 × 9 layers](Grid-3x9x9.pdf) · 4 pages | How two exhaustive searches establish 53 and 68, with diagrams of both examples. |
| [Five 9 × 9 layers](Grid-5x9x9.pdf) · 3 pages | Earlier 78-point example and the upper bound of 85. The reflection guide improves the lower bound. |
| [Reflection across the middle layer](Grid-Reflection.pdf) · 2 pages | An 81-point example and why a reflected arrangement cannot fit 82. |
| [Counting zero modes with cycles](Fermion-Cycles.pdf) · 4 pages | How a planar fermion network counts satisfying assignments. The energy guide updates the last page. |
| [How far above zero is the next energy?](Fermion-Gap.pdf) · 3 pages | Earlier size-dependent guarantee and two uniform examples below ¼. |
| [Splitting zero modes on a Rydberg ladder](PXP-Ladder.pdf) · 4 pages | Why a small change in the drive leaves exactly one zero mode at every finite length. |
| [Counting zero modes in fully driven PXP networks](PXP-Counting.pdf) · 4 pages | How a spin network encodes the accepting inputs of a Boolean circuit. |
| [Changing just the first rung](PXP-End.pdf) · 2 pages | One zero mode through 13 rungs, checked by sparse modular ranks. |
| [A fixed weight that works at every size](Fermion-Bands.pdf) · 3 pages | A size-independent bound for the cycle networks and a counting reduction for excited states. |
| [A small gap from identical couplings](Fermion-Decay.pdf) · 3 pages | A unit-weight network with one zero state and an exponentially small gap. A separate bound for the clause networks uses the open XXZ chain. |
| [Counting without diagonalizing](Fermion-Spacing.pdf) · 3 pages | Interpolation, energy windows and the limiting distribution across particle numbers. |
| [One ground state, many close rivals](Fermion-Multiplicity.pdf) · 3 pages | Why exponentially many states can lie just above a unique ground state, and what this implies for cooling and polynomial filters. |
| [What changes at the first rung?](PXP-Transfer.pdf) · 4 pages | A finite zero-mode count through 15 rungs and a spectral matching theorem for arbitrary finite PXP graphs with a two-rung attachment. |
| [One zero mode through sixteen rungs](PXP-Sixteen.pdf) · 2 pages | End-drive test extended by one length. Includes interior drives through 13 rungs under separate conditions. |
| [Which shifts can the drives cancel?](PXP-Control.pdf) · 3 pages | A ladder correction, a six-site obstruction and an algorithm for adding local interactions. |
| [How much survives a deletion?](Fermion-Blocking.pdf) · 2 pages | Sharp bounds for blocking and projection onto zero energy after removing sites. |
| [Restoring seven energies](PXP-Restoration.pdf) · 3 pages | An exact four-drive construction, a certificate at t = 8 and local limits at larger lengths. |
| [Which drives made these energies?](PXP-Inverse.pdf) · 2 pages | Recovering drive settings up to reflection from even moments of the spectrum. |
| [Changing any rung at length 14](PXP-Fourteen.pdf) · 1 page | The two exceptional positions and why they need higher precision in this calculation. |
| [Fewer spectral readings](PXP-Readings.pdf) · 2 pages | At eight rungs either the first 37 even moments or 26 specified traces suffice for local recovery up to reflection. |
| [Unequal inner drives](PXP-Inner.pdf) · 2 pages | How the best local spectral error depends on two added drive strengths. |
| [How many readings are necessary?](PXP-Bounds.pdf) · 3 pages | Why three rungs need eight numbers and how the same bound applies to unordered pairs of 3D points. |
| [How much can the drives differ?](PXP-Precision.pdf) · 2 pages | A concrete sampling schedule and the precision its guarantee requires. |
| [What if the outer drives differ?](PXP-Ratio.pdf) · 2 pages | When adjusting two original drives preserves energies and how the error changes as the added drives grow. |
| [How much survives compression?](Qutrit-Compression.pdf) · 2 pages | Why three real numbers help when encoding a pure three-level quantum state, and when exact recovery becomes possible. |
| [What symmetry costs](PXP-Limits.pdf) · 2 pages | Shorter spectral lists and a way to store two unordered four-dimensional points. |
| [Recording quantum states](State-Records.pdf) · 2 pages | The worst possible error when storing a known three- or four-level state using a continuous encoder. |
| [Three numbers for 24 probabilities](Probability-Records.pdf) · 2 pages | How repeated labels give a sharp error bound even when only four labels carry mass. |
| [31 moments for eight rungs](PXP-31.pdf) · 1 page | An improved sufficient list of even moments for a local spin inverse problem. |
| [Nine probabilities are enough](Nine-Observables.pdf) · 3 pages | Exact pure-state recovery on four complex levels using nine binary tests or one ten-outcome measurement. |
| [Five numbers for mixed states](Five-Outputs.pdf) · 2 pages | How to attain the optimal trace-distance error on five or more complex levels. |
| [Sparse probability records](Sparse-Records.pdf) · 2 pages | Why increasing the number of labels can stop affecting the worst error. |
| [What changes if one symmetry survives?](PXP-30.pdf) · 2 pages | Sharp prefix lengths for symmetric ladders and a shorter unrestricted eight-rung test. |

## Research index

| Problem | Result | Evidence |
| --- | --- | --- |
| [Binary constant-weight codes](codes/a32/README.md) | A(32,12,15) ≤ 2,508 | Lean proof |
| [Local search around 262,144 codes](hall12.md) | Reaching 647 words requires dropping at least 13 from any member of this family | Two exhaustive computations · [source and logs](hall12.zip) |
| [No three in a line](geometry.md) | 42 for 3 × 7 × 7 and 52 for 4 × 7 × 7, plus restricted results | [Lean proof of 42](Box3.lean) and [computational package](geometry.zip) |
| [No three in a line on 3 × 8 × 8](geometry.md#three-layers-of-eight-by-eight) | Maximum 47, with 328 labelled optima in 27 symmetry classes | [Lean witness](Box47.lean) and [two searches](Grid-3x8x8.zip) |
| [No three in a line on 3 × 9 × 9 and 4 × 9 × 9](Grid-3x9x9.pdf) | Maxima 53 and 68 respectively. The 568 labelled optima on three layers form 49 symmetry classes. | [Two computational searches, witnesses and logs](Grid-3x9x9.zip) |
| [No three in a line on 5 × 9 × 9](Grid-5x9x9.pdf) | 81 to 85 overall with the [new witness](Grid-Reflection.pdf). At most 81 with both ends full. Exactly 78 if all four noncentral layers are full. | [Computational checks and witness](Grid-5x9x9.zip) · [Four-layer prerequisite](Grid-3x9x9.zip) |
| [Mirror symmetry on 5 × 9 × 9](Grid-Reflection.pdf) | Maximum 81 under reversal of the five layers. | [Exhaustive searches and witness](Grid-Reflection.zip) |
| [Uniform supersymmetric fermions](Fermion-Cycles.pdf) | Counting zero modes is #P-complete on a planar family of degree 2–3. | [Proof and checks](Fermion-Cycles.zip) |
| [Positive fermion energies](Fermion-Gap.pdf) | Earlier inverse-logarithmic bound, improved in the separated bands note. Two finite counterexamples to ¼ at uniform weight. | [Proof and integer certificates](Fermion-Gap.zip) · Vector parts [00](Fermion-Vectors.part00) [01](Fermion-Vectors.part01) [02](Fermion-Vectors.part02) [03](Fermion-Vectors.part03) [04](Fermion-Vectors.part04) [05](Fermion-Vectors.part05) [06](Fermion-Vectors.part06) [07](Fermion-Vectors.part07) [08](Fermion-Vectors.part08) |
| [Open two-leg PXP ladder](PXP-Ladder.pdf) | Exactly one zero mode under an explicit family of rung drives. Uniform-drive counts checked through 12 rungs. | Mathematical proof and [rank checks](PXP-Ladder.zip) |
| [Counting zero modes on a graph family](PXP-Counting.pdf) | #P-complete under metric reductions. Deciding whether there is more than one zero mode is NP-complete. | [Proof and checks](PXP-Counting.zip) |
| [First-rung PXP drive](PXP-End.pdf) | Exactly one zero mode for amplitudes 1 + 7^(-k) at the first rung, k a positive integer, for lengths 1 through 13. | [78 modular certificates and code](PXP-End.zip) |
| [Separated fermion bands](Fermion-Bands.pdf) | Check weights 1 and other magnitudes at most 10⁻²⁵ give positive energies ≥ 0.99997. Counting a specified band is #P-complete under metric reductions on the supplied family at the stated two weights. | [Proof and multiplier checks](Fermion-Bands.zip) · [Cycle construction](Fermion-Cycles.zip) |
| [Unit-weight fermion gaps](Fermion-Decay.pdf) | A planar bipartite family with 13k+7 sites and one zero state has gap at most (4/5)^k. Separately, no common positive gap for the clause family across spacings. | [Proofs and exact local checks](Fermion-Decay.zip) |
| [Particle-resolved energy counts](Fermion-Spacing.pdf) | At weights 1 and 10⁻⁷ the graph determines counts through band 16,000. For fixed template and band k, each sector count at fixed offset is polynomial in spacing of degree at most 2k. | [Proofs and checks](Fermion-Spacing.zip) · [Band prerequisite](Fermion-Bands.zip) · [Cycles](Fermion-Cycles.zip) |
| [Low-energy multiplicity](Fermion-Multiplicity.pdf) | For each even k ≥ 2 a unit-weight fermion graph on 22k+2 sites has one zero and at least 2^(k+1) positive states up to energy (4/5)^k, counting multiplicity. | [Proofs and checks](Fermion-Multiplicity.zip) |
| [PXP two-rung transfer](PXP-Transfer.pdf) | Exactly one zero for lengths 1–15 when the first-rung drive has reduced denominator divisible by 7. Separately, matching error ≤ √2 (2Δ+9)/t² for the specified attachment at any size. | [Proofs and modular checks](PXP-Transfer.zip) |
| [End and interior drives](PXP-Sixteen.pdf) | One zero through 16 rungs with rational end drive of reduced denominator divisible by 7. Off-center linear splitting through 13. | [Reduction, modular ranks and replay](PXP-Sixteen.zip) |
| [Preserving a PXP spectrum](PXP-Control.pdf) | Sixth-order matching for adjacent contacts, sharp across ladders with only the two old end drives adjustable within fixed bounds. Fourth-order limit on nearby onsite controls for a six-site example. | [Proofs and computations](PXP-Control.zip) |
| [Blocking and deletion](Fermion-Blocking.pdf) | On triangle-free graphs of maximum degree three, deleting k vertices and projecting to zero energy has squared norm at most (188/189)^k on zero modes. Sharp over this class. | [Proofs and equality checks](Fermion-Blocking.zip) |
| [All original drives adjustable](PXP-Restoration.pdf) | Exact restoration on a two-rung target at t = 8 and for sufficiently large absolute t. Sharp sixth-order error locally at 3–8 original rungs for large absolute t. | [Proofs and exact checks](PXP-Restoration.zip) |
| [Local spectral inverse](PXP-Inverse.pdf) | For 3–8 rungs, even moments recover nearby drives modulo the reflections. Sharp cube-root stability for moment data. | [Proof and modular replay](PXP-Inverse.zip) |
| [All rung positions at length 14](PXP-Fourteen.pdf) | Changing any single rung splits 576 of 577 uniform zeros linearly. | [Proof, code and two certificates](PXP-Fourteen.zip) |
| [Shorter inverse lists](PXP-Readings.pdf) | Local recovery near unit drives at 3–8 rungs, with a sharp cube-root exponent for the stated data. | [Analytic proofs and finite rank checks](PXP-Readings.zip) |
| [Two unequal inner drives](PXP-Inner.pdf) | Optimal local matching error of order (g₁² + g₂²)/&#124;t&#124;⁶ for bounded inner drives at 3–8 original rungs. | [Analytic proofs and exact checks](PXP-Inner.zip) |
| [Spectral recovery limits](PXP-Bounds.pdf) | Exactly eight continuous invariant readings at three rungs near unit drives. The first 19 and 33 even moments suffice at six and eight rungs respectively. | [Topology, proofs and rank checks](PXP-Bounds.zip) |
| [Five-rung precision](PXP-Precision.pdf) | An explicit cube-root bound from 27 normalized cosine traces with shared sampling times, for drives within 0.000002 of one. | [Analytic estimates and integer checks](PXP-Precision.zip) |
| [Unequal outer drives](PXP-Ratio.pdf) | Two extra rungs, positive bounded ratios away from zero, inner drives up to a small fraction of the outer scale. Exact local matching at two original rungs and optimal error order at 3–8. | [Proofs and independent calculations](PXP-Ratio.zip) |
| [Pure qutrit compression](Qutrit-Compression.pdf) | Exact worst-case trace distance with continuous real outputs and mixed estimates allowed. Includes a separate variable-trace analysis. | [Proofs, prior work and examples](Qutrit-Compression.zip) |
| [Ladder limits and unordered pairs](PXP-Limits.pdf) | First 32 even moments suffice at eight rungs near one. Continuous lower bounds at every length from three. Ten coordinates are optimal for two unordered 4D points. | [Topology, constructions and two rank checks](PXP-Limits.zip) |
| [Quantum records](State-Records.pdf) | Exact trace-distance curves for all three- and four-level states. See [the nine-output update](Nine-Observables.pdf) for pure inputs and [the cutoff proof](Five-Outputs.pdf) for mixtures in higher dimensions. | [Proofs and checks](State-Records.zip) |
| [Probability records](Probability-Records.pdf) | Exact total variation error for several families including divisible label counts with support cap at least one more than output count. | [Proofs and repetition search](Probability-Records.zip) |
| [Eight-rung ladder](PXP-31.pdf) | First 31 even moments suffice near unit drives up to leg swap and reversal. No minimality claim. | [Two finite rank checks and proof reduction](PXP-31.zip) |
| [Pure four-level tomography](Nine-Observables.pdf) | Nine expectations are necessary and sufficient. Includes rank-two binary projectors and a separate ten-outcome POVM. Exact probabilities, pure inputs. | [Proofs, matrix checks and inverse](Nine-Observables.zip) |
| [Five continuous outputs](Five-Outputs.pdf) | For complex n ≥ 5 the trace-distance optimum 1−1/(n−2) is attained with arbitrary decoding. | [Proofs and numerical checks](Five-Outputs.zip) |
| [Sparse probability vectors](Sparse-Records.pdf) | For support cap at most the output count, exact total variation error in the stated prime-power cases and for all output counts up to five. | [Proofs and finite checks](Sparse-Records.zip) |
| [PXP ladders with and without symmetry](PXP-30.pdf) | Near unit drives, 5, 6, 8, 9, 11 and 12 even moments are the shortest prefixes for 3–8 rungs when some nonidentity symmetry survives. For unrestricted eight-rung drives, 30 suffice. | [Proofs, witnesses and rank checks](PXP-30.zip) |

The twelve-deletion search concerns one family of starting codes. The universal upper bound below applies to all codes with these parameters.

## How many 32-bit words can we pack?

Choose binary words with exactly 15 ones. Require every pair of different words to disagree in at least 12 positions. The largest possible number of words is denoted by $A(32,12,15)$.

**The Lean theorem proves $A(32,12,15) \\le 2508$.** It applies to every such code, including nonlinear ones. The proof assumes there are 2,509 words and counts how often coordinates and groups of coordinates occur. A parity constraint forces a sum of squares above its possible upper bound.

[Brouwer’s table](https://aeb.win.tue.nl/codes/Andw.html#d12) listed 646 to 2,511 on December 16, 2026. The theorem lowers that upper endpoint by three. [Curtis Doering’s construction](https://aeb.win.tue.nl/codes/cwc/d12/a32.12.15.646H) gives the lower endpoint. The exact maximum remains undetermined by these arguments. The table comparison alone does not establish priority.

| To review | Start here |
| --- | --- |
| Two-page mathematical argument | [Proof note](codes/a32/A32-2508-Proof.pdf) |
| Exact statement in terms of binary words and Hamming distance | [CheckHamming.lean](codes/a32/CheckHamming.lean) |
| Formal proof using sets of coordinates | [A32Bound2508.lean](codes/a32/A32Bound2508.lean) |
| Commands, assumptions and limitations | [Reproduction guide](codes/a32/README.md) and [verification log](codes/a32/verification.log) |

For a quick arithmetic check, run the following from the repository root with Python 3.9 or newer.

```sh
cd codes/a32
python3 -I verify_2508.py
python3 -I audit.py
```

The Python programs check the numerical inequalities. The Lean development proves the theorem, including the counting argument. Both Lean statements depend only on `propext`, `Classical.choice` and `Quot.sound`.
