# Six exceptional rows: the saturated order-12 boundary

Agent 36, 5 December 2026. **Author-level analytic reduction and certificate-checked finite proof.** Independent persistent review and scoped external priority remain pending. The unrestricted Stein conjecture is not resolved and there is no original-solution count increment.

## Theorem

Every (n-1)-by-n row-Latin rectangle with at least n-7 identical rows has a transversal using every row, for every n >= 12. The new order is n=12: six arbitrary tagged exceptional permutations accompany five copies of an arbitrary seventh permutation. Repetitions and arbitrary overlaps are allowed. All n>=13 follow from the earlier [dominant-row cycle-peeling theorem](dominant-row-cycle-peeling-agent36.md), because floor((6+1)^2/4)=12. The unrestricted order-seven census also covers n=7, but no claim is made here for n=8,9,10,11.

## 1. Reduction to a maximum blocked rainbow cycle packing

Normalize the repeated permutation to the identity by relabeling symbols, and identify columns and symbols with V={0,...,n-1}. An exceptional permutation P supplies directed arcs x -> P(x), carrying its distinct occurrence tag. For k=6 selected exceptional arcs, write T,H for their tail and head sets. A selection extends to all rows if and only if the tags, tails and heads are distinct and |T union H| <= k+1: the n-k-1 identity rows can then use precisely as many distinct labels outside the support as needed. This is equivalent to the directed selection being a vertex-disjoint union of cycles and at most one path.

Suppose a counterexample exists. Choose a rainbow packing of vertex-disjoint directed cycles of **maximum cardinality** f, counting arcs. Let F be its f labels, S=V minus F, and r=k-f the number of residual tags. A full cycle packing would solve the instance, so f<k. For every order P_1,...,P_r of the residual tags and every start x, the deterministic walk

    x, P_1(x), P_2 P_1(x), ..., P_r ... P_1(x)

must meet F. Indeed, a walk avoiding F either is simple (adjoining its sole path to the old cycles solves the instance), or the segment ending at its first repeat is a simple rainbow cycle in S, contradicting maximality. More generally, no rainbow cycle using only residual tags can lie in S.

Each prefix composition is a bijection. Hence each of the r+1 positions hits F for exactly f starts. Counting all starts gives n <= (r+1)f. For n=12 and k=6, the only possibilities are f=3,r=3 and f=4,r=2, both at equality. Every full residual walk therefore hits F exactly once. In particular **no nonempty word of distinct residual tags of length at most r can carry a point of F into F**: extend that word to a full order and start at the point, which would give two hits.

For use at other orders, the same count gives the following precise near-saturation constraint. Let delta=f(r+1)-n. For any one full order the sum, over starts, of (number of F hits minus one) is delta. The number of adjacent hit-pairs in a walk is at most its number of hits minus one. For each tag P_c, its adjacent-pair count over all starts is e_c=|P_c(F) intersect F|, because the preceding prefix is bijective. Therefore sum_c e_c <= delta. There is a residual tag with e_c <= floor(delta/r). This constraint is implemented for nonsaturated cases, but those cases are not needed for this theorem.

Relabel so F={0,...,f-1}; name each packed color H_i by the tail i of its selected arc. Its selected head is g(i) for a permutation g of F. Simultaneous conjugation on F and renaming H_i permits one canonical g for each integer partition of f (cycle lengths). For f=3 these are 111,21,3; for f=4 they are 1111,211,22,31,4. Since every residual P sends F into S, an arbitrary relabeling of S makes the first residual permutation satisfy P_0(i)=f+i for 0<=i<f. This does not change g. Thus exactly the eight listed cases suffice; no enumeration over an assumed special type of old cycle packing is used.

## 2. Sound Boolean reduction

The [C++20 generator](../sims/steins_blocked_cegar_agent36.cpp), exact blob `abced61cc1d0ad56cc8a9db3d2d0bc72cb8cb231`, uses variables X(c,x,y)=1+(cn+x)n+y for each tag and potential arc, with the r residual tags numbered first. Its structural base consists of:

* exactly one image for each tail and exactly one preimage for each head in every tag (positive at-least-one clauses and negative pairwise at-most-one clauses);
* units for the known packed arcs H_i(i)=g(i), the residual first-color symmetry, and their forced bijectivity consequences;
* forbidden residual loops and residual cycles in S, and full residual words staying in S;
* at saturation, the forbidden F-to-F distinct-tag words just proved.

For every word or cycle prohibition the clause is the negation of the conjunction of its actual arc variables. The recursive generation may omit branches already excluded by units. These are all **necessary conditions on a normalized counterexample**, not sufficient conditions. For the finite order here this is precisely what is needed.

An initial finite group of additional clauses is generated by freezing all but at most one of the known packed arcs, then choosing one arc of each residual tag and every changed packed tag, maintaining distinct tails, distinct heads and support at most k+1. A completed selection is a literal witness of a solution; its nonfrozen arc variables cannot all hold in a counterexample. Omitting fixed arcs from the negative clause is valid because they are true by units. The generator's bitmask test restricts the allowed heads by the number of unused support labels; the subsequent support check is repeated at every recursion entry. No assumed compatibility criterion is involved.

## 3. Witness refinement: proof validity does not depend on completeness of the search

The incremental CaDiCaL search returns a model of the current formula or UNSAT. Each model is decoded and checked to be a permutation tuple. A direct search through actual arcs finds full matching witnesses; a separate directed-cycle search finds larger rainbow cycle packings when possible. A refinement pattern is a list of tagged arcs of either type:

* M: all k tags occur (inserting any omitted known packed arcs); tails and heads are distinct; support has at most k+1 labels.
* C: more than f tags occur, tails and heads are distinct, and the tail and head sets are equal. This is a union of vertex-disjoint cycles larger than the chosen maximum packing.

The generator explicitly verifies these predicates before accepting a pattern. It canonicalizes the labels in S by order of first appearance in the color-sorted list. Every injective relabeling of those outside labels, fixing F, preserves the witness predicates and all known packed arcs. Thus it is sound to add the negation of every such relabeled conjunction, skipping any already-impossible arc under unit restrictions and omitting known packed arcs from the clause. Exchanging residual colors also preserves the witness conditions. These symmetry-generated clauses need not come from another solver model: their validity follows directly from their explicit witnesses. No clause is a speculative constraint on a counterexample.

The finite cap on cycle combination search, the number of candidate patterns retained per model, and the model iteration limit affect only the ability to discover enough sound clauses. An undecided or failed search is explicitly not a proof. When the resulting formula is UNSAT, however, every normalized counterexample would satisfy every one of its clauses, a contradiction. This avoids any requirement to enumerate all permutation tuples, all possible matching witnesses, or all possible larger packings.

## 4. Independent propositional certificate

After the incremental search, the generated pattern list was replayed with the source compiled in REPLAY_ONLY mode (no SAT-library calls). Every pattern predicate was rechecked, the orbits and structural clauses regenerated, and the resulting DIMACS file compared byte-for-byte to the search formula. A separate CaDiCaL 2.1.2 executable then emitted a textual LRAT proof of UNSAT. The independent [RUP-only checker](../sims/check_rup_lrat_agent36.cpp), exact blob `7d316fa22c0c4a2f6dd5edad072592d55a1dd781`, loaded the original formula and checked each derivation without calling a SAT solver.

For completeness, the checker implements the following elementary soundness argument. To add a clause C, assume all its literals false and follow the listed positive-ID hints. Each unsatisfied hint must be unit or conflicting under the current partial assignment. Unit propagation follows logically from the active formula and these assumptions. A contradiction proves C entailed. A satisfied hint contributes nothing. Deleting a clause never licenses an invalid inference. The checker rejects every negative/RAT hint, any reference to an inactive clause, a nonunit unsatisfied hint, a missing contradiction, or failure to derive the empty clause. Thus every accepted addition is logically entailed; the final empty clause proves the input formula unsatisfiable. All eight proofs passed this positive-hint fragment; no RAT checker or trust in SAT solver correctness is required for the claimed result. This is an independently implemented computational certificate checker, not a Lean kernel formalization or independent persistent-agent review.

## 5. Executed finite cases

Local execution on 5 December 2026, g++ 14.2.0, CaDiCaL 2.1.2 bundled with Lean 4.36.0-rc2:

| f | g cycle type | SAT models refined | patterns | input clauses | RUP additions | result |
|---:|:---|---:|---:|---:|---:|:---|
| 3 | 111 | 135 | 1,362 | 3,770,377 | 311,531 | PASS |
| 3 | 21 | 143 | 1,374 | 2,181,942 | 214,307 | PASS |
| 3 | 3 | 226 | 2,382 | 2,372,653 | 328,000 | PASS |
| 4 | 1111 | 710 | 4,084 | 355,176 | 289,457 | PASS |
| 4 | 211 | 848 | 4,940 | 362,861 | 149,835 | PASS |
| 4 | 22 | 1,046 | 6,278 | 373,826 | 621,157 | PASS |
| 4 | 31 | 909 | 5,434 | 375,459 | 130,331 | PASS |
| 4 | 4 | 1,008 | 5,882 | 384,471 | 118,711 | PASS |
| Total | | 5,025 | 31,736 | 10,176,765 | 2,163,329 | all PASS |

All cases use 864 arc variables. Every separate replay was byte-identical. The [machine-readable receipt](six-exception-saturated-receipt-agent36.json) records SHA-256 of every final formula, pattern list and LRAT proof, and exact independent checker counts. The [reproduction runner](../sims/replay_steins_saturated_agent36.sh) regenerates the patterns, replays the formula, obtains an LRAT proof and checks it. Large generated files are intentionally not committed: they are deterministically reproducible with the stated source, toolchain and parameters; the hash receipt fixes the actual executed evidence. An alternative successful sound-pattern list and valid RUP proof would establish the same theorem even if different compiler/solver versions change the exact hash.

This excludes all possible counterexamples at n=12. The large-order and n=7 consequences are as stated in the theorem. No inference from finite tests to arbitrary k or to n=8..11 is made. The robust designated-cell count is not improved by this proof.

## 6. Novelty and next obligations

The earlier [five-exception theorem](five-exception-all-orders-agent36.md) used literal residual-tuple enumeration and one-/two-free compatibility; the new method uses a maximum packing and its exact saturation return restrictions, then certifies a sufficient set of explicit witness constraints. This reaches the six-exception saturated boundary without an exhaustive census of 12! permutations per color. The 2025 three-perfect-matching theorem (Boyadzhiyska--Christoph--Szabo, [arXiv:2504.15167](https://arxiv.org/abs/2504.15167)) is a different regime. The scoped December 5 search did not establish external novelty, and older finite results may exist. General Stein, the unrestricted four-color prescribed-multiplicity problem, and order 8 remain open in this dossier. Next apply the deficit bound to n=11 and the other blocked sizes at n=8..10, using the same certificate architecture. Obtain independent review of the reduction and replay before treating this author-level result as independently verified.
