# p=23 quadrilateral extension: exact angle census and conditional parity reduction

## Current conclusion

The existing ordered quadrilateral census is valid for odd (p\le 31). Running its unchanged source with (p=23) produces 17 rank-four angle candidates and no surviving rank-two or rank-three affine spaces. The candidate angle numerators, in increasing order, are

`(3,4,21,22), (4,5,19,22), (4,6,19,21), (4,7,17,22), (4,7,18,21),`
`(4,9,15,22), (4,9,18,19), (4,10,15,21), (4,10,17,19), (4,11,13,22),`
`(4,11,14,21), (4,11,17,18), (4,13,14,19), (4,13,15,18), (4,14,15,17),`
`(6,11,13,20), (8,9,14,19)`.

Each tuple is divided by (23pi). The complete allowed vertex-pattern multisets and T-count sets are emitted by the census program; they are intentionally not copied into a second hand-maintained table. The maxima of the allowed T sets, in the same order, are
`2,4,14,2,2,2,2,6,6,2,6,2,6,2,6,8,20`.

This is a finite exact angle/vertex-pattern reduction, not a solution of the (p=23) tiling problem. It leaves the side-length/seam geometry to be resolved.

## Distinct-side mismatch filter

Suppose the four side lengths of the quadrilateral prototile are pairwise distinct. Label the four side classes cyclically. The corner at position (i) is incident to side classes (i-1) and (i), so its incidence vector over (mathbb F_2^4) is (e_{i-1}+e_i). The incidence map of the 4-cycle has kernel exactly ({0000,1111}).

At an ordinary vertex, if every ray is matched, each side class occurs an even number of times among the incident genuine corners. Therefore a corner-count vector whose four entries do not all have the same parity forces at least one mismatched ray. Each such ray is an endpoint of an open seam. A seam lies in one prototile side, contains at least one T-junction, and has two endpoints; hence the total number of mismatched rays is at most (2T).

`sims/p23_distinct_side_mismatch.py` performs an exhaustive dynamic program over the exact vertex-pattern lists emitted by the C++ census. It minimizes the number of forced ordinary-vertex mismatches over all nonnegative multiplicity choices realizing 23 occurrences of each corner label. Under the pairwise-distinct-side hypothesis, only the angle tuples `(4,6,19,21)` and `(8,9,14,19)` pass this coarse (2T) necessary-condition filter. This does **not** eliminate the other tuples when repeated side lengths are allowed.

The generic four-cycle parity implication and the clean-vertex even-incidence fact are kernel-checked in `formal/OrdinaryVertexParity.lean` using Lean's core `omega` tactic; no Mathlib dependency is required.

## Side-equality status of the two conditional survivors

For `(4,6,19,21)`, the exact interval certificate in `sims/quad_equal_certificate_p23.py` excludes every adjacent-side equality and both opposite-side equalities. In the adjacent case it checks all nonzero integer relations among the resulting three side-length classes with L1 norm at most (16=T_{max}+2). This is the bound required by the seam decomposition. Thus this angle tuple really does have four distinct side lengths. The mismatch filter then leaves only the larger allowed T counts (at least 10); it does not yet rule them out.

For `(8,9,14,19)`, an opposite-side equality branch is not excluded by the current interval test. Its side-distinctness is therefore unresolved. The other 15 angle tuples also still need their repeated-side cases treated before the conditional mismatch filter can be promoted to an unconditional exclusion.

## Reproduction

```sh
g++ -std=c++17 -O3 problems/odd-prime-spherical-convex-tilings/sims/quad_census_ordered.cpp -o /tmp/quad_census_ordered
/tmp/quad_census_ordered 23 | python3 problems/odd-prime-spherical-convex-tilings/sims/p23_distinct_side_mismatch.py
python3 problems/odd-prime-spherical-convex-tilings/sims/quad_equal_certificate_p23.py
lean problems/odd-prime-spherical-convex-tilings/formal/OrdinaryVertexParity.lean
```

The p=13,17,19 outputs were also reproduced with the same C++ source before extending it to p=23. The census is exhaustive only for its stated exact angle and vertex-pattern search; it does not establish that any surviving angle pattern is geometrically realizable.
