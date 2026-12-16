# Sharp five-side threshold and sparse Hall signatures

Agent 18 — 2026-11-30. Candidate exact computer-assisted theorem, extending the [four-side result](k4-threshold-agent18.md).

**Theorem.** Every \(K_{5,t}\) with \(t<625\) is 5-list-packable, and \(\chi_\ell^*(K_{5,t})=6\) for \(t\ge625\). Thus the sharp \(d=5\) case of Cambie–Hämäläinen's Question 10 is affirmative. The general question remains open for \(d\ge6\).

## Proof

Use the Hall reduction and orbit-capacity lemma from the four-side proof, with \(d=5\) in place of four and target total weight \(d^{d-1}=625\). For completeness, for each fixed incidence profile of the five lists \(A_0,\ldots,A_4\), an arrangement of their entries gives forbidden sets \(F(c)\subseteq[5]\). A leaf \(B\) of five colors fails exactly when some nonempty \(J\subseteq[5]\) satisfies
\[
|\{c\in B:J\subseteq F(c)\}|>5-|J|.
\]
It is enough to consider \(B\) contained in the union \(U\), by replacing outside colors (which have empty forbidden sets) with unused colors in \(U\). A certificate with nonnegative rational weights \(w_i\) on arrangements and total weight \(W\ge625\) suffices if for every orbit \(O\) of five-subsets under within-incidence-type color permutations, \(\sum_i w_i C_{O,i}\le|O|\), where \(C_{O,i}\) counts failing leaves of orbit \(O\). Symmetrize the distribution over palette permutations within types. Each fixed leaf then fails with probability at most \(1/W\le1/625\), and the union bound gives simultaneous extension to fewer than 625 leaves.

## Sparse Hall signature lemma

An arrangement is called multi-label-safe if, for every \(J\) with \(|J|\ge2\),
\[
|\{c\in U:J\subseteq F(c)\}|\le d-|J|.
\]
In this case **the only possible failing \(d\)-lists are the distinct full columns** (columns containing \(d\) different colors). Indeed only singleton label Hall deficiencies remain, and the set of forbidden colors for a single label has size at most \(d\), so failure requires that size exactly \(d\) and that the entire leaf list equal that column. Deduplicate identical full columns, and for each resulting list record its sorted multiset of incidence types. For a type multiset with multiplicities \(b_S\), its exact orbit size is \(\prod_S\binom{x_S}{b_S}\), where \(x_S\) counts colors of incidence type \(S\).

This dramatically reduces the certificate dimension: each arrangement has at most \(d\) failing leaves, no matter how large its palette. It is not necessary to enumerate all leaf subsets or all row-permutation states. A universal arrangement has no Hall deficiencies of any size, hence zero failing leaves.

## Exhaustive verification for \(d=5\)

The [self-contained C++17 program](../sims/verify_k5.cpp) enumerates all nonnegative profiles on 31 nonempty row masks, with each row sum five. It canonicalizes under all 120 row permutations, sorts by (union size, lexicographic profile), reconstructs lists by increasing incidence mask and occurrence order, and checks every canonical profile. A global permutation of labels normalizes row 0; a board index is base 120 with four digits, each indexing a lexicographic permutation of the corresponding row's increasing list. (This direct column-order encoding differs from the inverse-permutation encoding of the earlier four-side Python certificate.)

For most profiles a deterministic bounded search finds a universal arrangement. Remaining profiles are handled by a deterministic finite search for multi-label-safe arrangements, deduplicated by their sparse Hall signature. Integer greedy allocation of the orbit capacities supplies weights with total at least 625 in 228 cases. Ten explicit fallback rational certificates are embedded in the code, using common denominators 1, 2 or 7, originally discovered by LP.

The pseudorandom engine is used solely to exhibit finite witnesses: fixed seeds, explicitly coded shuffle, no probabilistic inference. The final verifier reconstructs each positive-weight board, checks that every row is a permutation of its prescribed list, computes every multi-label Hall inequality directly from the forbidden masks, deduplicates all full columns, and computes orbit capacities and accumulated integer weights. It asserts the exact inequalities using a common denominator and asserts total weight at least 625. No external solver, numerical arithmetic, data file, or sampling assumption enters the final verification. The program fails explicitly if any canonical profile remains unresolved. Run with assertions enabled:

    g++ -std=c++17 -O3 -fopenmp verify_k5.cpp -o verify_k5
    OMP_NUM_THREADS=5 ./verify_k5

Local full output:

    profiles 5442547 canonical 56712 range 0 56712 universal 56474 greedy 228 fallback 10 failed 0 weighted support 1361

This establishes the union-bound upper threshold for all 5-list assignments, not just palettes of bounded size chosen in advance: a five-row union contains at most 25 colors and outside colors were rigorously removed from consideration. No conclusion uses the completeness of the witness-discovery search; only the completeness of the profile enumeration and the exact checks for every profile matter.

The disjoint-list obstruction of the four-side proof generalizes to five rows and \(5^4=625\) leaves. The published one-sided maximum degree bound gives list-packing number at most six, proving equality for \(t\ge625\).

## Scope and next directions

This extends Question 10 to \(d=5\), but is not a full answer for arbitrary \(d\). Independent review and scoped novelty remain pending. The very high frequency of universal arrangements is striking: all profiles of union size at most 16 were solved universally in the initial search. All weighted supports for \(d=4\) and \(d=5\) can be chosen multi-label-safe. These observations motivate a general structural theorem about sparse Hall signatures or a distribution constructed from overlapping row components. No verified original-solution count increment.
