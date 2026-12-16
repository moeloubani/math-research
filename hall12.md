# A twelve-deletion search around 262,144 constant-weight codes

[Read the illustrated PDF](Switch-Guide.pdf) · [Download hall12.zip](hall12.zip) with source, evidence and reproduction instructions.

For binary codes of length 32, constant weight 15 and minimum Hamming distance at least 12, the search found **no code of size 647 or more retaining at least 634 words of any of the 262,144 starting codes**. Each starting code has size 646. Subject to the correctness of this computation, an improvement requires at least thirteen deletions from every member of this family. Larger changes and unrelated codes remain open.

The input consists of [Curtis Doering’s code](https://aeb.win.tue.nl/codes/cwc/d12/a32.12.15.646H) as hexadecimal integers in `seed.hex`, together with eighteen alternatives in `alternatives.hex`. The [radius-13 search by soraixy](https://github.com/soraixy/cwc-32-12-15/tree/main/radius13) motivated the matching method. The search here allows the starting code to vary. No priority claim is intended.

## Reproduction

Run `sh reproduce.sh` in this directory with Python 3.10+ and GCC or Clang supporting C++17. Allow several minutes, about 2 GB of free memory and 100 MB of scratch space. The script checks the family, enumerates candidates, runs the search and compares all three stages with the supplied logs. Progress on standard error lists completed roots, nodes, incidence trials and trials passing the fast filter. The program exits with status 5 and prints the entrants if it finds an improvement.

## Family and objective

Checking all 220,116 pairs of the 664 distinct input words finds exactly eighteen disjoint pairs with distance below 12. The remaining 628 words are fixed. Choosing one endpoint of each pair yields 262,144 codes.

The fingerprint check distinguishes the codes even under coordinate permutations and individual coordinate complements. It uses the unique column with the smallest minority count. For every column it records its minority count and the intersection size of its minority rows with those of the distinguished column. In a tie it takes the smaller intersection. These data are unchanged by complementing any column, and sorting the records removes dependence on column order.

Let Y be any mutually compatible set of weight-15 words outside the 664 input words. Let c(Y) count fixed words blocked by Y plus pairs for which Y blocks both endpoints. Two different entrants can block the two endpoints. Retaining every unblocked fixed word and one surviving endpoint of each available pair gives exactly 646 − c(Y) old words. These can all belong to a single starting code. No compatible selection from the input can retain more. Consequently the search seeks Y with c(Y) ≤ 12 and |Y| > c(Y).

## Exhaustive scan and pruning

The scanner uses Gosper’s successor formula to traverse the integers with fifteen set bits in increasing order, starting at 32767 and stopping at the first value above the 32-bit range. It visits all 565,722,720 possibilities. Two weight-15 words conflict precisely when they have at least ten set bits in common. After excluding the input, 3,976,660 words block at most twelve fixed words. Recomputing conflicts and discarding entrants with individual cost above twelve leaves 3,378,225 roots. These filters follow from monotonicity of c.

For speed the search also tracks which residues modulo 64 occur among blocked fixed-word indices. Each newly occupied residue forces at least one newly blocked fixed word. If the current cost plus the number of new residues exceeds twelve, the branch is impossible. Collisions can only weaken this test. Every surviving trial is checked using the full sets of conflicts, including the accumulated masks of both endpoints.

## Completeness of the matching search

Suppose X is inclusion-minimal among profitable sets within budget. Every proper subset Y satisfies |Y| ≤ c(Y) ≤ c(X), so removing one entrant shows |X| = c(X) + 1.

Use X and its lost slots as the sides of a bipartite graph. Connect a fixed slot to entrants that block it. Connect a lost binary slot to entrants that block its numerically smaller endpoint. Each proper subset Y has at least c(Y) neighbours, because all slots lost by Y are lost by X and blocking both endpoints entails blocking the smaller endpoint. Hall’s theorem gives a perfect matching to the lost slots after any one entrant is removed.

Choose the greatest pool index in X as root and fix such a matching for the others. The pool is sorted by increasing individual cost, then decreasing word value. At a prefix of t entrants following this matching, t − 1 slots are already matched. Unless the prefix is profitable, at least one currently lost slot is unmatched. Its partner in the fixed matching is unchosen, has smaller index than the root and belongs to the incidence list the algorithm tries. Compatibility and monotonicity ensure that branch survives. Induction therefore guarantees that a profitable X would be detected.

The run visited 17,926,642 nodes. Of 66,490,647,825 incidence trials, 81,913,226 passed the residue filter. These totals include repeated trials. The conclusion is a computational local exclusion and has no bearing on the correctness of any separate upper-bound proof.

## Second implementation

Run `sh alternate/replay.sh` from the extracted hall12 directory with about 1 GB of extra disk space. The alternate scanner splits the words into 16-bit halves and counts fixed conflicts by XOR. Its histogram has a cutoff of 13. The driver passes only candidates with at most 12 fixed conflicts into the search. The two scans gave identical sets of 3,976,660 candidates. Both filtered to 3,378,225 possible entrants.

This second search sorts first by fixed conflicts and then by increasing word value. It matches a lost pair via its original seed endpoint. It uses reversible arrays of fixed blockers and matched slots. It visited 17,675,900 nodes, tried 64,599,960,371 incidences and found no improvement. Both searches rely on the same Hall argument and residue bound. The conclusion is computational. Neither search certifies budget 13. These checks were performed with AI assistance and have not been externally refereed.
