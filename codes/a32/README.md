# A parity bound for A(32,12,15)

**Result.** A set of binary words of length 32, each having weight 15, with Hamming distance at least 12 between different words, has at most 2,508 members. The proof also covers nonlinear codes and imposes no symmetry or balance conditions.

A32-2508-Proof.pdf is a two-page argument. A32Bound2508.lean proves the result directly for sets of coordinates. The additional CheckHamming.lean proves the same theorem for functions from Fin 32 to Fin 2 with Mathlib's hammingNorm and hammingDist. It proves that the nonzero support map is injective and preserves distance. These are complementary checks on the formulation.

## Reproduce from the command line

Use elan and Git in this directory. The package pins Lean and Mathlib to 4.37.0. On initial setup fetch the Mathlib dependencies and compiled cache with `lake exe cache get`. The review used a local copy of the dependencies matching the supplied manifest.

```sh
lake env lean -t0 -DwarningAsError=true -o A32Bound2508.olean A32Bound2508.lean
lake env sh -c 'LEAN_PATH=.:$LEAN_PATH lean -t0 -DwarningAsError=true CheckHamming.lean'
lake env sh -c 'LEAN_PATH=.:$LEAN_PATH leanchecker A32Bound2508'
lake env sh -c 'LEAN_PATH=.:$LEAN_PATH "$(lean --print-prefix)/bin/leanchecker-paranoid" A32Bound2508'
python3 -I verify_2508.py
python3 -I audit.py
```

The final two checks use only the Python 3.9+ standard library. Neither script supplies proofs or data to Lean. To check the files after extraction, run `shasum -a 256 -c SHA256SUMS` on macOS.

## Mathematical review on 16 December 2026

All six checks above passed. Both Lean theorem dependency lists contain only propext, Classical.choice and Quot.sound. The two replay commands checked the compiled proof module against the installed dependencies. This review did not rebuild all of Mathlib or certify the compiler itself.

An additional optional executable, lean4lean, rejected the compiled file header before checking proofs. The same executable also rejected a file containing only the definition of a natural number. This additional check remains incomplete.

The proof excludes a code of size 2,509. Any larger code would have a subset of that size with the same weight and distance restrictions. The off-diagonal overlap is at most 9 and the diagonal overlap is 15. The sign inequality uses the same set of odd-count coordinates for both sizes of test set. The square terms count both orders of each coordinate pair. The constant term in the identity is summed over all 2,509 squared ordered pairs, including the diagonal.

The second Python implementation generates the sign coefficients by multiplying 32 linear factors. It enumerates assignments of four coordinate types to the ordered slots in each kernel, then equalizes the five-set counts to obtain their minimum possible sum of squares given the total. It checks all 16 overlap values, 5,020 sign cases and 33 candidate sizes of the odd-count set. The lower bound on the scaled sum is 181,961,321,182,511,742,900 and the upper bound is 181,952,849,604,918,712,320. The difference is positive.

One subtlety is that the set of odd-count coordinates must have odd size because 15 times 2,509 is odd. The minimum in the note occurs at 32 over a deliberately larger range. Including even sizes weakens the lower bound and preserves its validity. Restricting to odd sizes increases the contradiction gap to 14,811,311,205,164,880.

## Scope and related work

[Brouwer's table of bounds for binary constant-weight codes](https://aeb.win.tue.nl/codes/Andw.html) showed 646 to 2,511 at length 32, distance 12 and weight 15 when checked on 16 December 2026. The upper entry carries the Delsarte linear programming label L. The theorem improves that listed upper endpoint by three. It does not determine the exact maximum or construct a larger code. The comparison with a dated table does not establish priority.

Related references include [Kang, Kim and Toan on improved linear programming bounds](https://arxiv.org/abs/1108.5104) and [Polak on semidefinite programming bounds](https://arxiv.org/abs/1703.05171). This computational review was conducted with AI assistance. Independent expert review is recommended before making a claim of priority.
