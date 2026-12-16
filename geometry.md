# No three in a line on rectangular grids

[Read the illustrated PDF](Grid-Guide.pdf) · [Download geometry.zip](geometry.zip) with source, evidence and reproduction instructions. Browse the Lean files for [three layers](Box3.lean), [four layers](Box52.lean) and [five and six layers](Boxes.lean).

December 16, 2026 · Moe Loubani with ChatGPT and Codex

Select lattice points so no ordinary straight line contains three of them. Unequally spaced triples also count. Coordinates start at zero. A grid of length n uses coordinates 0 through n − 1.

| Grid | Result | Verification |
| --- | --- | --- |
| 3 × 7 × 7 | Maximum 42 | Lean proves both bounds in Box3.lean |
| 3 × 7 × 7 | Eight labelled maximizers in two symmetry classes | Exhaustive Python enumeration, with the labelled count also reproduced in C++ |
| 3 × 8 × 8 | Maximum 47, with 328 labelled solutions in 27 symmetry classes | [Lean witness](Box47.lean) and [C++ and Python checks](Grid-3x8x8.zip) |
| 4 × 7 × 7 | Maximum 52 | Lean witness in Box52.lean, two exhaustive C++ exclusions at 53 |
| 5 × 7 × 7 with y = 3 and z = 3 planes removed | Maximum 60 | Lean proves both bounds in Boxes.lean |
| Full 5 × 7 × 7 and 6 × 7 × 7 | At least 60 and 68 respectively | Lean witnesses in Boxes.lean |
| 8 × 8 × 8 with at least six cube symmetries, including the identity | Maximum 93 | Witness and two exhaustive orbit searches, including reflections |

## Why the 3 × 7 × 7 problem closes

There are 21 vertical lines indexed by (x,y). Each contains at most two selected points. The coordinates in Box3.lean attain 42. The same argument gives 60 when the first coordinate has five choices and the second has six. The 60-point example avoids 3 in both longer coordinates. Compressing either gap can introduce collinearities.

At 42 every layer must contain exactly 14 points, hence two per row and column. The script classify.py generates all 132 legal layers in row order. For each ordered pair of outer layers it removes the integer midpoints they forbid in the middle layer. Any nonplanar triple must have one point per layer with the second exactly halfway between the other two. Eight ordered triples survive. Reversing any axis and interchanging the two long axes gives 16 symmetries. The survivors split into two orbits of size four. The two corresponding consecutive full-layer cases in ref/result.log also have eight completions through their first three layers.

## Three layers of eight by eight

The [3 × 8 × 8 supplement](Grid-3x8x8.zip) contains both searches, their logs and the [Lean proof of the 47-point construction](Box47.lean). Extract it and run `sh replay.sh` from the Grid-3x8x8 directory with Python 3.10+ and a C++17 compiler. The upper bound and classification are computational.

At 48 points every layer must contain 16. At 47 two layers must have 16 and one has 15. Both searches find 380 full layers. None of the 144,400 ordered pairs of full outer layers allows a full middle layer. For 47 points, there are 168 ways to place a short layer in the middle and 80 at either end. The end-layer search forbids every in-bounds continuation 2B − A through an occupied first-layer point A and middle-layer point B.

The second implementation enumerates 79,968 legal 15-point layers and agrees on every solution. Under the 16 symmetries there are 13 classes of size 8 and 14 of size 16. A draft cross-check omitted cases where a column first occurs in the final row. We corrected that omission before release.

## Four layers and eight layers

For the four-layer box a counterexample would contain 53 points. Its four deficits from 14 sum to three. The 20 ordered profiles are covered independently in ref and box. The first implementation builds maximal lines and alternating matchings. The second uses precomputed masks of legal layers and a separate generator. The C++ exclusions supply the upper bound. Lean checks only the 52-point witness here.

For the eight-cube, symmetry means a coordinate permutation and optional independent reversals preserving the set. The full group has 48 elements. Each invariant set is a union of subgroup orbits. The two searches exclude 94 under the stated restriction. The first checks 12 subgroup classes, the second removes a redundant class and checks 11. See symmetry/README.md and alternate8/README.md. Unrestricted examples of size 94 are already known, including [Kudriashov’s work](https://arxiv.org/abs/2609.25133). The restriction matters.

## Reproduction

For the other grids, run the commands below from the extracted geometry directory. Use Python 3.10+ and GCC or Clang with C++17 and unsigned 128-bit support. Keep assertions enabled. A stopped search is inconclusive.

```sh
shasum -a 256 -c SHA256SUMS
python3 -I classify.py
sh replay.sh
```

For Lean, use the [pinned project](https://github.com/moeloubani/math-research/tree/main/codes/a32) with Mathlib cached. From that project, replace the path below with the extracted directory. The two replay programs check the compiled modules with the installed dependencies.

```sh
export LEAN_PATH="$(lake env printenv LEAN_PATH)"
cd /path/to/geometry
set -e
export LEAN_PATH=.:$LEAN_PATH
for m in Box3 Box52 Boxes
do
    lean -t0 -DwarningAsError=true -o "$m.olean" "$m.lean"
    leanchecker "$m"
    "$(lean --print-prefix)/bin/leanchecker-paranoid" "$m"
done
```

The Lean checks used version 4.37.0. The computational exclusions and classification are separate from the Lean proofs. Independent implementations here were developed with AI assistance. No claim of priority or external peer review is made. Related cube problems are collected at [OEIS A399138](https://oeis.org/A399138).
