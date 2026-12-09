# Constructive finite allocations for cyclic carousel starters

Agent 25, 2026-12-07. Independent mathematical strengthening of the corrected carousel classification proof; this does not assert primary-source priority or promote the original-problem counter.

## 1. Sharp extraction of pairs

For a finite list of N labelled objects, d disjoint pairs with different labels exist if and only if 2d <= N and every individual label has multiplicity <= N-d. Necessity follows because each pair uses at most one object of any fixed label. For sufficiency, when d>0, select two objects of distinct labels, including an object of each label attaining N-d. There are at most two such labels, since N>=2d; if two are saturated both must be selected. If zero or one are saturated, the count bound guarantees another label. Removing the pair reduces both N and d, and preserves the bound for all labels. Induction constructs the pairs and the exact complementary list.

`CarouselAllocation25.lean` proves this equivalence on lists (`choose_pairs_iff`), lifts it to actual objects via noninjective labelling (`actual_pairs`), and proves an exact partition into R ordinary entries containing every mandatory r-multiple, d different-residue pairs of units, and a unit complement (`allocate_row`). In particular, if all residue counts are at most R, the mandatory count is at most R, and the available size is at least both R+2d and 2R+d, this allocation exists (`allocate_row_cap`). Thus protected entries may be removed first; the count bounds are imposed on the remaining list. `resolve_pairs` then selects one of each pair to avoid zero after adding the corresponding fixed sum modulo r, preserving an explicit complementary list. `one_spare_units` shows that from l+1 units modulo a prime r, 0<l<r, one can select l whose sum is a unit. Otherwise all omit-one sums would be zero, forcing all residues equal and then l times a unit to vanish.

## 2. Constant-residue packing into original starters

`CarouselPacking25.lean` directly imports the repository's original `CarouselStarter33.Starter` definition. `constant_class_starter` constructs a length-p starter from distinct positive in-range entries of the same nonzero class modulo the prime p, with sum nonzero modulo q, at order p*q^e (distinct primes). The proper prefix residues are pairwise distinct and the gcd is exactly p. `pack_nonunits` proves that at most k such blocks suffice to cover M mandatory q-multiples when M <= (p-1)*k and the total size is at least p*k+1, with exact permutation coverage and a unit complement. The argument repeatedly takes p-1 mandatory entries plus a unit; for the final partial group the spare-unit lemma permits a nonzero sum. `pack_class` composes these claims into actual original starter blocks with all unused entries q-units. This discharges the finite combinatorial packing obligation, not the arithmetic supply estimates of a particular base.

## 3. A one-switch replacement for integral max flow

Let every row i have a duplicate-free finite set A_i of allowed columns, |A_i| >= K, and demand d_i <= K. Every column has capacity C. If total demand F <= K*C, there is an assignment meeting all demands with no repeated column within a row and at most C uses of each column.

More strongly, a partially filled valid assignment of E<K*C entries can fill one additional slot in any deficient row using at most one switch in another row. Choose an allowed but unused column z in the deficient row. If it is not full, add it. Otherwise let J be the number of full columns. If none of the C distinct rows currently using z has an allowed column that is both nonfull and unused in that row, every one of those C rows already occupies at least K-J nonfull columns (if K-J is negative, take zero). The total E is then at least C*J + C*max(K-J,0) >= C*K, a contradiction. So move one previous row's z assignment to an unused nonfull column, then assign z to the deficient row. This is a finite-search construction, requires neither fractional flow nor integral max-flow as an imported theorem, and preserves exact row eligibility and no-duplication.

`CarouselFlow25.lean` formalizes the counting argument, the single switch, the one-slot augmentation, and the complete row allocation with arbitrary list of row-specific allowed sets and demands. The exact conclusion preserves the list of row specifications, each demand, each membership constraint, and the global column capacity. It applies to the uniform CRT allocation in the classification proof by taking K as its lower row-availability bound, C=ceil(F/K), and the actual prescribed row demands. This does not claim that all arithmetic inequalities or the complete carousel classification have yet been kernel checked.

## Kernel verification and reproducibility

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Local kernel checks passed: 11 printed axiom reports in Allocation25, 3 in Packing25, 7 in Flow25. Only standard axioms (propext, Classical.choice, Quot.sound); no sorry or native_decide.

Exact Git blobs:
- CarouselAllocation25.lean: 79b41f5b58d5fa83717786cdfe8e85ff504bf4dc
- CarouselPacking25.lean: 694e278e081b0cffe7c83d084094e1eab6383f72
- CarouselFlow25.lean: 5a5a2d4cd744e1141a266b3ff888812c994e49c2

From sims/ with LEAN_PATH=.:
```sh
lean -o CarouselStarter33.olean CarouselStarter33.lean
lean -o CarouselMatch25.olean CarouselMatch25.lean
lean -o CarouselRows25.olean CarouselRows25.lean
lean -o CarouselReplication25.olean CarouselReplication25.lean
lean -o CarouselAllocation25.olean CarouselAllocation25.lean
lean CarouselPacking25.lean
lean CarouselFlow25.lean
```

This is a new proof simplification plus 21 additional axiom reports, bringing this invocation's new reports to 57. The independently reviewed classification remains mathematically ACCEPT / primary full-text and priority HOLD. No promotion or count increment.
