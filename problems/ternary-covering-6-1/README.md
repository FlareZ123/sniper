# Exact ternary radius-one covering number K_3(6,1)

**Status:** active. Determine the least cardinality of C subset {0,1,2}^6 such that every word has Hamming distance at most one from an element of C. This is the six-match case of the classical football pool problem, studied by Hämäläinen and others; earliest exact formulation to be recovered from the cited literature.

## Evidence and constraints
[May 2026 polyhedral study](https://www.sciencedirect.com/science/article/pii/S1572528626000198) explicitly describes n>=6 as open (except perfect-code lengths). [Linderoth–Margot–Thain](https://pubsonline.informs.org/doi/10.1287/ijoc.1090.0334) develops computational bounds; [Cairn Commons](https://cairn-commons.com/problems/covering-codes), checked 2026-11-30, lists provisional 71–73. The Linderoth–Margot–Thain paper explicitly establishes the lower bound 71; Östergård's [1996 construction proof](https://www.sciencedirect.com/science/article/pii/S0097316596900977) establishes upper bound 73. There are 729 words and 13 words in each radius-one ball, hence the basic counting lower bound is 57; strong published bounds are substantially better.

## Restricted construction result
[Order-nine symmetry exclusion](im-results/order9-exclusion.md) strengthens the translation result to all subgroups of order nine of the full Hamming isometry group: 55 representative types, 54 exact computational exclusions and one analytic layer argument. Any cover of size at most 72 has stabilizer order not divisible by nine. Independent review and novelty assessment are pending.

[Rank-two translation exclusion](im-results/rank2-exclusion.md): an exact enumeration of all 20 quotient types proves that a cover invariant under a translation subgroup of dimension at least two has size at least 81 (sharp in that class). Thus a possible 72-word cover has translation stabilizer of dimension at most one. This is a restricted computational theorem pending independent review and novelty assessment, not an improvement in the unrestricted bracket.

[Complete translation stabilizer exclusion](im-results/rank1-weight6-exclusion.md): every covering of size at most 72 has trivial translation stabilizer. The proof exhausts all six generator weights: [weights 1–4](im-results/rank1-low-weight-exclusion.md), [weight 5](im-results/rank1-weight5-exclusion.md), and full weight. The final full-weight balanced case has 68,340 affine representatives, all exactly excluded. Reproducible integer-mask verifiers; independent review and novelty assessment pending. This eliminates all nonzero translation-symmetric constructions of size at most 72. [Three explicit 78-word coverings](sims/translation78_witness.py) show that the restricted minimum is either 75 or 78; no change to the unrestricted bounds.

[Rotation plus one shifted coordinate](im-results/rotation-one-shift-agent49.md): exact restricted minimum **75** for invariance under a coordinate 3-cycle plus a nonzero shift on exactly one fixed coordinate. All 168 quotient cases have accepted LRAT UNSAT certificates checked with Lean's sound LRAT checker; a direct 75-word witness attains the restricted bound. Independent review and novelty assessment pending. The unrestricted 71–73 bracket is unchanged.

[Pure coordinate rotation exclusion](im-results/pure-rotation-agent49.md): no cover of at most 72 words invariant under a pure coordinate 3-cycle. Weighted profile enumeration (642 representatives), twin/paired-layer capacity filters (57 profiles remaining), and all 75 LRAT certificates checked by Lean's sound checker. Independent review and novelty assessment pending.

[Rotation plus two shifted coordinates](im-results/rotation-two-shifts-agent49.md): exact restricted minimum **78**. The strengthened 75-word exclusion tests 52,247,346 anchored masks; excess-selection deficit filters leave 668,148 masks, 24,169 representatives and 24,240 exact two-color hypergraph lifts. All cases terminate NO COVER. A direct 78-word witness attains the restricted bound. Independent review and novelty assessment pending.

[Rotation plus three shifted coordinates](im-results/rotation-three-shifts-singletons-agent49.md): any hypothetical invariant cover through 72 words must have at least two centers in each of its nine quotient layers. All 717 low-group cases excluded with accepted LRAT certificates. This is a partial lemma; the balanced three-shift case and the simultaneous two-coordinate-3-cycle type remain open. No unrestricted bound changes.

## Lower-bound reduction
[Projection lift and excess-budget cuts](im-results/projection-lift-cuts.md): for M=71 it suffices to examine a five-coordinate multiplicity projection with at most 10 collisions. Valid binary-cube slack cuts and rainbow propagation reject explicit projected configurations that satisfy the standard covering system; an exact 243-fiber mask lift formulation isolates the remaining search. No unrestricted bound improvement yet.

[Exact proof-producing mask lift and local capacity cuts](im-results/exact-lift-agent50.md): all 13 original projected fixtures and 278 additional bounded master projections are infeasible, with independently checkable proof trees. Learned monotone cuts reject 234/278 before exact solving; 12 candidates pass generalized tight-rainbow propagation but fail exact lift. All 18 positive controls lift successfully. These are bounded exclusions, not a global lower-bound improvement.

## Explicit near-covers and repair
[Asymmetric near-cover search](im-results/near-cover-repair.md) provides four reproducible 72-word sets covering exactly 727/729 words, three explicit 73-word completions, and exhaustive exclusion of repairs with at most four replacements for each near-cover. No new global upper bound. Larger exchanges and diverse seeds remain promising.

[Exact projected recoloring neighborhoods](im-results/projected-recoloring-agent50.md): 214,467 distinct relaxed-feasible size-72 profiles reachable within two unit exchanges from 13 projections of existing near-covers/completions, all excluded even allowing arbitrary global recoloring of fibers. No UNKNOWN cases. This is a bounded feasible-path neighborhood exclusion, not a global bound or all direct two-exchange repairs.

[Exact whole-slice repair](im-results/slice-repair-agent49.md): 1,548,684 fixed-pair configurations from the four near-covers, across all coordinate directions, allowing arbitrary redesign of the third slice and up to one edit of the fixed pair, were all excluded with zero UNKNOWN cases. This is a larger bounded neighborhood, not an unrestricted lower bound.

[Fixed-single-slice exclusion](im-results/fixed-single-slice-agent49.md): with the other two slices entirely free, 24 of 27 canonical slices from the four near-covers are exactly excluded (67 of 72 raw slices). Reusable integer deficit and odd-cycle certificates also exclude 77,882 of 147,036 distinct one-edit masks. Integer branch certificates and checked LRAT finish additional classes. Three classes remain open; the unrestricted bracket is unchanged.

## Active routes
- [#6](https://github.com/FlareZ123/sniper/issues/6): improve upper bound by explicit cover.
- [#7](https://github.com/FlareZ123/sniper/issues/7): improve lower bound with structural argument or checkable infeasibility certificate.
Exact determination requires matching bounds. A verified cover of 72 is a partial result if the lower bound is 71. Substantial previous computational work makes naive unstructured enumeration a poor use of resources.
