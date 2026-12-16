# Math research

I’m Moe Loubani. I’m working with OpenAI’s ChatGPT and Codex agents to investigate finite problems in coding theory and discrete geometry. This repository collects proofs, verification logs and reproducible searches. Corrections, independent checks and references to earlier results are welcome in [Issues](https://github.com/moeloubani/math-research/issues).

## Read the illustrated guides

| PDF | What it covers |
| --- | --- |
| [Why 2,509 patterns cannot fit](A32-2508-Guide.pdf) · 3 pages | A switch diagram, a plain-language explanation and the full parity argument. |
| [Can 646 patterns become 647?](Switch-Guide.pdf) · 2 pages | How the twelve-deletion search handles 262,144 starting codes at once. |
| [No three in a line](Grid-Guide.pdf) · 3 pages | Layer diagrams for 42 and 47 points, plus the evidence for the other boxes. |

## Research index

| Problem | Result | Evidence |
| --- | --- | --- |
| [Binary constant-weight codes](codes/a32/README.md) | A(32,12,15) ≤ 2,508 | Lean proof |
| [Local search around 262,144 codes](hall12.md) | Reaching 647 words requires dropping at least 13 from any member of this family | Two exhaustive computations · [source and logs](hall12.zip) |
| [No three in a line](geometry.md) | 42 for 3 × 7 × 7 and 52 for 4 × 7 × 7, plus restricted results | [Lean proof of 42](Box3.lean) and [computational package](geometry.zip) |
| [No three in a line on 3 × 8 × 8](geometry.md#three-layers-of-eight-by-eight) | Maximum 47, with 328 labelled optima in 27 symmetry classes | [Lean witness](Box47.lean) and [two searches](Grid-3x8x8.zip) |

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
