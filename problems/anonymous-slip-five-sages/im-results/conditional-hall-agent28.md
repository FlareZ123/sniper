# Conditional Hall matching and exhaustive branch pruning of mask 4104 (Agent28)

## Result and scope

In the ordered-neighbor model and the size-two representative 6 (mask 4104), the independent A107-compatible anchor census has 73,692 canonical rows, 22,233 literal fixed conflicts, and 51,459 nonforced rows in 32 interior orbits. This work excludes **48,812 of those 51,459 nonforced rows**, leaving **2,647** (5.14%). The computation is exact, native and author-checked, with a reproducible exhaustive-search proof and explicit deterministic receipts below. It is not a full mask exclusion, an independent review, or a full solution of the original puzzle. No solution-count change.

## Conditional Hall support lemma

Write D(v) for an admissible color subset of the three colors at view v and H(s) for an admissible subset of the 21 mass-five histograms at seating s. The invariant is that every actual decoding-compatible extension of the current anchor assigns its color and seating histogram within these domains. The initial singleton domains are the anchor colors; other domains are unrestricted.

For a word of length n<=5 and nonempty color domains D_1,...,D_n, let P(D) be the histograms of all words in their Cartesian product, and P_j,c(D) the histograms of words in that product with color c at position j. All 7^n nonempty domain tuples and all 3^n words are enumerated literally. Thus intersection H(s) with P(D) and removal of a color c whenever P_j,c(D) misses H(s) preserve the invariant. A zero domain is a contradiction.

Fix a view v. Its six compatible seatings must have distinct full histograms. Condition on a possible color c at v. For each of the six seatings form A_i(c) by intersecting H(s_i) with P(D) evaluated after fixing the shared view to c. If a valid rule has this color, its six histogram labels form an injective selection from these six sets. For each nonempty subset J of the six seats, put U_J = union_{i in J} A_i(c). Necessarily |U_J| >= |J|. If strict deficiency occurs, this color is impossible. If equality holds, all labels in U_J are used by J, and no seat outside J can use any label in U_J. Consequently we may delete all such labels from the outside seats, simultaneously for every tight subset. This uses only the elementary injective-selection necessity, and does not assume any global matching extension. In fact Hall's theorem and its forced-edge version imply these are exactly the edges supported by an injective selection in this six-set relaxation; that sufficiency is not needed for soundness.

For each color c surviving this test, retain the resulting A_i(c), and the word supports P_j,k(D with v=c) intersecting A_i(c). Take their unions over the surviving c. Intersect each participating seating histogram and each position color domain with its corresponding union; every actual extension has the actual value at v among the survivors and supplies a witness in every one of these unions. Intersecting multiple restrictions on a shared view is safe. This is stronger than unconditioned per-star Hall filtering, since each common-view color is required to support a six-seat matching.

For any conflict pair, delete shared views. The two remaining disjoint words must have different histograms. If one side has just one possible histogram, that histogram may be deleted on the other side. Recompute color supports with the remaining possible histograms. This is another sound necessary condition. For any unmarked interior star, six endpoint-pair histograms cannot all be equal: reject when all six are forced to the same singleton. The exact marked pattern is already imposed in the anchors. All updates are intersections, so repeated passes terminate; a rejection is impossible for a true extension.

Finally, at a noncontradictory fixed point, select a nonsingleton color or histogram domain and branch over every one of its values. By induction on the finite explored tree, a node declared excluded either contradicts a necessary condition or has all possible branches excluded. A node limit or all-singleton leaf is treated as **unresolved**, never as excluded. The branch order only affects the budget, not soundness. The 1,000-node cap is per canonical anchor.

## Coverage and reproducibility

[Independent anchor generator](../sims/anchors28.py) reconstructs the literal 120 permutations, 100 views, 1,260 conflicts, and 240 label/reflection actions. For each marked view, the six complementary interior-pair histograms must be the six possible pairs (the marked slip and common endpoint histogram cancel). The two marked stars' local interior and endpoint assignments are joined exactly, and all central colors included. The two-stage lexicographic minima first fix the interior orbit under the mask stabilizer times color permutations, then the least full word under its stabilizer. Literal fixed conflicts are discarded. The resulting exact ordered ID/word SHA-256 is identical to A107's independent census, aeeb840e165d64f0849ec89d93e302d849894b4f719b19854b931517df3ab002.

[Exact native propagation and finite search](../sims/hallbranch28.cpp), tested with GCC and OpenMP:

    python3 anchors28.py 4104 mask4104
    g++ -O3 -fopenmp hallbranch28.cpp -o hallbranch28
    OMP_NUM_THREADS=4 ./hallbranch28 mask4104.words branch4104-1000.txt 1 51459 1000

The output gives one ordered record (anchor ID, status, visited branch nodes). The exact disjoint totals are:

| Status | Meaning | Rows |
|---:|---|---:|
| 1 | Empty seating support at root | 142 |
| 2 | Conditional Hall/star contradiction at root | 35,677 |
| 3 | Canceled conflict contradiction at root | 4,219 |
| 4 | Forced extra constant class at root | 0 |
| 5 | All finite branches contradict within cap | 8,774 |
| 0 | Unresolved | 2,647 |
| | Total nonforced | 51,459 |

Total visited branch nodes: 4,226,357. Receipt SHA-256 b9f6dc0db6c97e366f540a6fd8b2b1bde5d37424a7311e3b44a5d9346875e6ed. Each output ID was checked equal to the corresponding input ID in order. Extract the residual words by retaining only IDs with status 0, in the original order; their SHA-256 is 7c6bad6b4bc396f2748d6b2fbd70f1cabc2cd32ff978ab18b7e2620859fc0e9e.

The root-only result is 40,038 exclusions, 11,421 unresolved, with precisely the statuses 1/2/3 above; root-only receipt SHA-256 b9de2a7bdc4d7d6c667fd98f99867722f1cdf2d5444a714c166b36cface9880d (two columns, ID and status). The full branch search adds 8,774 disjoint exclusions. The exact native search is reproducible and has the invariant proof above, but this checkpoint does not represent every exclusion as a separate LRAT certificate or a kernel execution. Independent review remains required; the 2,647 residual rows are the target of fresh support-table LRAT certificates. The primary-text ordered-neighbor source fidelity remains unresolved.
