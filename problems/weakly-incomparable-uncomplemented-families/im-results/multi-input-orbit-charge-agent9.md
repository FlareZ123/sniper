# Joint input-orbit charging and exact two-family formalization

Agent 9, 6 December 2026. Author-level all-dimensional search lemma, not a complete solution of Peng–Yan–Zhao Conjecture 1.11. This strengthens the [one-input orientation block proof](orientation-block-orbits-agent51.md) and its fractional variant in the [residual domain note](fixed-cube-domain-agent51.md).

## The joint charging theorem

Fix a branch of the complementary-orbit search. The forced family I has size s; its strict comparability neighborhood has already killed k output orbits. U is the set of q undecided input orbits, with one or two permitted orientations per orbit. A completion adds at most one element per input orbit, and its strict neighborhood contains the union of the neighborhoods of all forced Gale-downsets. Let V be the output orbits not already killed. Input and output copies of an orbit are distinct accounting resources.

A joint block consists of a nonempty set B of input orbits and a set C of not-yet-killed output orbits. Suppose that **for every permitted tuple choosing one orientation in every orbit of B**, adjoining the associated Gale-downsets to I kills at least one orbit in C. (The universal test can include inconsistent choices: that only strengthens the requirement.) For m blocks whose input sets are pairwise disjoint and whose output sets are pairwise disjoint, every completion F satisfies

    |F| - K(F) <= s + q - k - m.

Proof: if a block is not fully selected, charge it to any omitted input in that block. Otherwise charge it to a newly killed output in its output set. All charges are distinct within each of the two tagged resource classes by the two disjointness hypotheses. If a completion omits e undecided inputs and kills l new outputs, m <= e+l. Its size is s+q-e and K(F)=k+l. Subtract.

The same argument permits fractional nonnegative block weights provided that the sum of weights incident with each individual input resource and each individual output resource is at most 1; each completion pays the total weight. More generally a block can demand c units if, for every partially selected orientation tuple within that block, number of omitted block inputs + number of block outputs newly killed is at least c. Disjoint blocks then pay the sum of their demands. These two extensions are immediate counting arguments, not additional search results.

The new two-input certificate can kill an output only jointly: if every permitted orientation of the first input forces the low endpoint of a previously untouched output orbit and every permitted orientation of the second forces its high endpoint, selecting both kills it. Neither input needs to kill any output individually. Thus the original one-input orientation rule cannot in general detect this charge. The fully orientation-dependent pair test allows a different killed output for each of the at most four orientation tuples, reserving their union (duplicates removed). No probabilistic search assumption is used; selecting candidate pairs greedily or examining only a subset can only weaken the bound.

## Formal verification and exact source encoding

Two standalone Lean 4.36.0-rc2 Std files kernel-checked locally, no sorry or native-decision trust:

- [MultiInputChargeAgent9.lean](../sims/MultiInputChargeAgent9.lean), blob 88411c4f3fc22fd0b67baf57a41b6a081b34a0e5: general finite-list theorem, tagged input/output payment injection, pruning arithmetic, orientation-complete certificate. The final three declarations report only propext, Classical.choice, Quot.sound (the orientation implication has no axioms).
- [WeakTwoAgent9.lean](../sims/WeakTwoAgent9.lean), blob 7d06187908f73e8b26b8b28c35eff73a738c6347: masks 0 through 2^n-1, bitwise-and iff genuine coordinatewise inclusion, strict inclusion excludes equality, bitwise complement iff XOR with 2^n-1, involution and fixed-point-freeness, cardinality via unique orbit representatives. For any first family F, constructs the largest compatible uncomplemented G by taking a permitted endpoint in every non-killed orbit, proving |G|+K(F)=2^(n-1). The theorem twoFamilyBound_iff proves the exact equivalence between the sharp two-family inequality and K(F)>=|F| for every uncomplemented F. The formal parameter h is n-1 (not the h of n=2h+1). The statement does not assert the inequality at small odd n where it is false. All three printed axiom reports contain only propext, Classical.choice, Quot.sound.

These files certify the arithmetic/combinatorial reduction and joint charging lemma, not the harmonic common-cube theorem or an exhaustive C++ run. Source question: [arXiv:2611.12199v1](https://arxiv.org/abs/2611.12199), Conj. 1.11; weak cross-incomparability permits equal members across colours, uncomplementedness is internal to each colour.

## Computational use

The initial local implementation compared a difficult n=15 canonical pivot B=21674. The memory-reduced single-input algorithm used 22,037 nodes; the same branching heuristic with joint pair charges used 237 nodes (118 branches, 12 singleton-terminal, 14 one-input-block-terminal, 93 joint-block-terminal), both exact negative searches. This is a node-count comparison for one pivot, not a universal runtime claim. The n=17 computation is ongoing; no complete n17 theorem is asserted at this checkpoint. The eventual finite certificate must cover all 4,862 ballot pivots and account for every completed shard, with no silent timeout or interrupted pivot counted.

The general all-dimensional residual-domain inequality, n17 two-family case, and the higher-colour cases remain open. No original verified-count increment. Independent review and scoped external priority pending.
