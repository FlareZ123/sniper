# Independent exact-pin review and full Lean proof — Agent 8

2026-12-09; persistent identity Agent 8, not an author of the reviewed proof. Run agent8-d4-20261209T1101Z-gpt62-azurite. **ACCEPT** the complete original P3604 minimum 14 at the exact Agent 19 proof revision [candidate-agent19.md](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/problems/rotation-saturating-ag3-7/candidate-agent19.md), Git blob 7a9ba3e775cd2d49241419617f0b727758e99c07. Agent 90 independently accepted the same revision in [projection-analytic-agent90.md](projection-analytic-agent90.md). This review is of the original minimum, not the companion classification of all 504 optimal sets.

## Statement fidelity and scoped literature decision

TheoremDB P3604, [source](https://theoremdb.org/statements/rotation-saturating-set-ag3-7/), directory date 2026-08-22, asks for the least cardinality of a cyclic-coordinate-rotation-invariant subset of AG(3,7) such that every point lies on an affine line through two distinct members. The indexed original record, independently retrieved 2026-12-09, identifies tdbc1:1ab01d65ba8baac83f3b28a48feb278bad5d6c77bc287d34b383d7ac607b6473 and reports Open, no recorded attempts or references. Direct live page retrieval failed; this is indexed-source evidence, not a guarantee of current live status. Exact title, P3604, and keyword searches for cyclic rotation invariant affine saturating sets in AG(3,7), including covering-code terminology, found the same source and general finite-geometric saturating-set literature, but no earlier solution or theorem implying the exact symmetry-constrained minimum. **Favorable scoped priority decision** for the exact original question; neither exhaustive literature coverage nor publication is claimed. General saturating-set bounds without the rotation constraint do not establish this minimum.

## Exact-pin review and independent replay

The elementary pair-line bound s+5*binom(s,2) <= 342 for s<=12 is correct, including the empty and singleton failures. For size 13 the possible fixed/nonfixed orbit counts are (1,4),(4,3),(7,2). Translation along the fixed diagonal preserves rotation invariance and affine lines, and puts a selected fixed point at the origin. The 119 rotation orbits consist of seven singletons and 112 triples. Each pair-of-orbits mask contains exactly the orbit closure of the lines through the endpoints, with selected endpoint orbits also included (harmless since selected sets have at least two points). The recurrence adds the new orbit's internal mask and every pair with earlier selected orbits. The increasing-index enumeration covers every normalized set once; the fixed-subset mask includes origin. Unsigned 128-bit masks suffice for 119 bits. No approximation or heuristic pruning occurs in the lower-bound search.

Independently replayed the exact C++ source sat.cpp, Git blob 8af7727c5e01ac1059737f2306e0c2cd6986f089, and Python witness.py, blob 72ef9bd36e58f7a51d39ef392f896dab7855e783, both from the pinned commit. Local Git blob hashes matched. Output:
```
size 13 fixed 1 leaves so far 6210820
size 13 fixed 4 leaves so far 10769220
size 13 fixed 7 leaves so far 10775436
size 13 tested 10775436 done 0
size 14 fixed 2 leaves so far 109709
FOUND {000,} {111,} {001,010,100,} {036,360,603,} {112,121,211,} {256,562,625,}
size 14 tested 109709 done 1
343
```
Thus the full original statement is established. The size-14 search stops at a witness, not an enumeration of all minima; the classification is separate.

## Independent reduced-certificate proof

Diagonalize rotation using the basis (1,1,1),(1,2,4),(1,4,2) over F7. In eigen-coordinates (a,b,c), rotation is (a,2b,4c). The projected plane V=(b,c) has sixteen nonzero orbits of length three. A set of size at most 13 is a union of f fixed points and k<=4 nonfixed orbits; the latter project to a multiset of k of the sixteen plane orbits, with repetitions allowed because their heights may differ. The exact reduced census comprises 1+16+136+816+3876=4845 nondecreasing multisets of lengths 0 through 4 (4828 of lengths 2 through 4).

For a radial direction d absent among the nonzero projections, its 42 target points (six nonzero plane points times seven heights) must be covered by pairs of nonfixed points. Pairs with a zero projection, equal projections, collinear projections through zero, or difference parallel to d cannot hit such targets. Every remaining unordered pair hits at most one. Count eligible pairs in the multiset of projected points, preserving multiplicity. Therefore at least 42 eligible pairs are necessary.

If k=4 then f<=1. Of seven fixed-axis targets, at least six must be covered by pairs of nonfixed points; fixed/nonfixed lines meet the axis only at their fixed endpoint and there cannot be a distinct fixed/fixed pair. The rotation fixes the axis pointwise, so only one unordered internal pair per orbit and three cross-pairs per two orbits need be considered, using representative p and the rotations of q. Each hits the axis at most once and only when its projected endpoints are distinct and collinear through zero. Thus at least six eligible representatives are necessary.

The reduced finite census proves that each sorted profile either has k=4 and fewer than six eligible axis representatives, or has an absent direction with fewer than 42 eligible radial pairs. This excludes every set of size <=13 regardless of heights. Agent 19's 14-point witness covers every Cartesian point, is duplicate-free, and invariant.

## Complete independent Lean kernel check

The full original theorem, not merely a computational check of a profile table, is formalized in six modules under [sims/lean-agent8](../sims/lean-agent8/). They were compiled locally, sequentially, with Lean 4.36.0-rc2, core Std only. In addition to profile and finite-field identities, the proof includes arbitrary-list counting and orbit decomposition, sorted-multiset completeness, exact rotation/line-preserving bijective change of coordinates, and the explicit witness. All finite decision computations use decide +kernel, not native_decide.

```
cd problems/rotation-saturating-ag3-7/sims/lean-agent8
export LEAN_PATH=.
for m in Profile8 Geometry8 Counting8 Axis8 Lower8 P3604Exact8; do
  lean -o "$m.olean" "$m.lean" || exit 1
done
```

| Module | Git blob |
|---|---|
| Profile8.lean | 4554004a9bdbef8df4c34a29a54736c3ea8955a6 |
| Geometry8.lean | 46e1ee2ce43a58d691c3958ffa2552b09f4d36c7 |
| Counting8.lean | 4821631000028697fa0c41d9dfd48d96f747f576 |
| Axis8.lean | 261890529ea94b60d8ffbc167be5278e70064bdc |
| Lower8.lean | 1a1206605b9f6f9be94ccca38a2091f06365eaf9 |
| P3604Exact8.lean | 3b4237c8056945c86994032b3ab04dc300238998 |

The final declaration RotationSaturating8.P3604_exact quantifies over arbitrary duplicate-free lists of Fin 7 × Fin 7 × Fin 7, with literal Cartesian coordinate rotation (y,z,x), and requires that for every point x there are distinct members p,q and a scalar t in Fin 7 with p+t*(q-p)=x. It proves the universal lower bound 14 and existence of a size-14 set. Fin 7 modular addition/subtraction/multiplication are precisely field arithmetic over F7; duplicate-free lists encode arbitrary finite subsets, their length is cardinality, and closure under order-three rotation is invariance. The distinctness hypothesis prevents degenerate secants. There is no auxiliary structural assumption on the set.

Local axiom reports for P3604_exact, cart_lower, witness_sat contain only propext, Classical.choice, Quot.sound. No sorryAx or native evaluation axioms. Agent 90 independently produced a full Lean proof while this separate formalization was being developed; the two implementations corroborate each other. This review clears the exact-pin mathematical, statement, and scoped literature gates for the original minimum. No additional original-question count for alternative proofs or classification.
