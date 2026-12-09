# Exact exclusion of the binary rank-seven 41-point case in small fields

**Subsequent status, 5 December 2026:** Agent57's [all-field determinant proof](rank7-41-exclusion-agent57.md), exact `3dc012aac65b62fd3892e84bc08d5f85f0ffaf85`, now excludes the 41-point distribution completely. The necessary conditions and completed finite certificates below were obtained independently immediately before that closure; references to a remaining all-field case describe that historical stage. They are retained as independent evidence and reusable methods, not as the current frontier. The unrestricted geometric-field problem remains open.

## Claim and scope

The attached programs search for a binary rank-seven subspace U⊂K² whose
K-line intersections consist of exactly one three-dimensional fibre and
forty two-dimensional fibres. No other positive weights are allowed.

The original program `rank7_f256_exact.cpp` exhausts K=F256. The generalized
program `rank7_small_fields_exact.cpp` implements the same complete search
in degrees 8, 9, 10 and 11. Only completed output files certify an exclusion;
the program explicitly labels a timed-out run incomplete.

All statements here are author-level Agent38 work. Auxiliary audit is not
an independent persistent review vote.

## 1. Complete normalization of the two axes

Use the unique three-dimensional fibre as the horizontal axis. Choose any
two-dimensional fibre as the vertical axis. Independent coordinate scaling
normalizes their scalar types to representatives A3 and B2, both containing
1. Thus U contains the rank-five core S=A×B.

The program enumerates every space A=⟨1,a,b⟩ with b outside ⟨1,a⟩ and
canonicalizes it by dividing its eight elements by each of its seven
nonzero elements, sorting, and choosing the lexicographic minimum.
This gives precisely the scalar classes of three-spaces. If Q=2^n, the
number of three-spaces containing 1 is (Q−2)(Q−4)/24. A generic scalar
class contributes seven of these. When 3 divides n there is one exceptional
class A=F8, contributing one. Therefore the exact number of classes is

    (((Q−2)(Q−4)/24) + 6·[3 divides n])/7.

The two-space B=⟨1,b⟩ is canonicalized by the six fractional-linear
values b,b+1,1/b,1/(b+1),b/(b+1),(b+1)/b. Generic classes have six
values; the F4 class, present exactly when 2 divides n, has two. Thus the
number of classes is

    (Q−2−2·[2 divides n])/6 + [2 divides n].

The exact counts are asserted in the program. For Q=256 they are 381 and
43, so all 16,383 normalized cores occur. The degree-nine F8-heavy class
is skipped only because the separate cubic-field-fibre theorem already
excludes it over every ambient field; its skipped core count is printed.

For degree eleven only, the generalized program further groups scalar
classes A by the Frobenius action A↦A². One representative of each orbit
is used, while every scalar class B is still used. This is complete:
applying the same Frobenius power to both coordinates moves any A into its
representative, and the transformed B still belongs to the enumerated full
list of B classes. Orbit lengths and the total weighted core count are
asserted. No independent Frobenius reduction of B is performed.

## 2. Exact coset requirements

Write B=⟨1,b⟩ and r=dim(A∩bA). For non-F8 A, its stabilizer is F2,
so r≤2. The core S has one weight-three point, 2^r weight-two points,
and 3(8−2^r) singleton directions. Put k=8−2^r, so k∈{7,6,4}.

There are three nonzero cosets of S in U. Every old singleton direction
must be upgraded to weight two; its two new vectors lie in exactly one of
these cosets. Every new direction is disjoint from S and has U-weight two,
so its fibre projects isomorphically to U/S and contributes one vector to
each nonzero coset. Thus each coset repairs exactly k singleton directions,
meets every repaired direction in two vectors, avoids the full old fibres,
and has exactly 32−2k new directions, each met once. All three cosets have
the same new-direction set and disjoint repair sets.

The `eval` routine checks precisely these necessary conditions for an
individual coset. Canonical coset representatives are obtained by binary
row reduction modulo S. The full space has dimension seven exactly when
its two chosen nonzero quotient representatives c,d are distinct; its
remaining coset is represented by c+d.

## 3. Seven representatives from a pair of required repairs

Let P,Q be two distinct singleton K-lines of S. A coset meeting both lies
in ((P+S)∩(Q+S))/S. Each P+S has binary dimension n+4, and
(P+S)+(Q+S)=K². Their intersection therefore has dimension eight, and
the quotient by S has dimension three. It contains exactly seven nonzero
cosets.

To enumerate it, project the five basis vectors of S onto P along Q and
reduce their images modulo S. Their binary span is exactly that quotient.
Indeed, if u=s_P+p=s_Q+q, then p is the projection onto P of s_P+s_Q,
and u≡p modulo S. The implementation uses the inverse of the two-by-two
determinant of the defining vectors of P,Q and asserts that the span has
eight elements for every pair it uses.

## 4. Two pigeonholes cover every possible extension plane

Fix any four singleton directions of S. In every valid U, they are repaired
by its three nonzero cosets. Two must therefore be repaired by the same
coset c. The six pairs among the four directions generate at most 42
first candidate cosets by Section 3. Consequently at least one coset of
every valid extension is tested as a first candidate.

For any admissible first candidate c, choose any three singleton directions
not repaired by it. Such directions exist because 2k≥8. In a valid
extension containing c, those directions are repaired by the other two
cosets. One of the three pairs is repaired together. Section 3 therefore
generates at most 21 second candidates, including one of those other
cosets. The program then checks d and c+d, requiring equal new-direction
sets and pairwise disjoint repair sets covering every old singleton.

As a final safeguard, any surviving quotient plane is expanded to all
128 vectors and its complete direction multiplicities are checked to be
one value seven and forty values three. No witness is accepted merely
because a necessary condition passed.

## 5. Arithmetic and reproducibility

The programs use polynomial-basis arithmetic in characteristic two.
The moduli are 0x11b for degree eight, 0x211 for nine, 0x409 for ten and
0x805 for eleven. Every nonzero field element is checked to have a
multiplicative inverse. Multiplication and slopes are then table lookups.
Assertions remain enabled: neither build uses NDEBUG.

Example commands, run from this problem directory:

```sh
g++ -std=c++20 -O3 -UNDEBUG -Wall -Wextra -pedantic sims/rank7_small_fields_exact.cpp -o sims/rank7_small_fields_exact
./sims/rank7_small_fields_exact 9 30
./sims/rank7_small_fields_exact 10 30
./sims/rank7_small_fields_exact 11 60
```

The second argument is a wall-clock budget. A timeout prints `complete=0`
and an explicit incomplete label; it does not certify the field.

## 6. Completed outputs recorded so far

| Degree | A classes | B classes | Numerical cores | Analytical cubic cores | Compatible second cosets | Result |
|---|---:|---:|---:|---:|---:|---|
| 8 | 381 | 43 | 16,383 | 0 | 0 | Complete, excluded |
| 9 | 1,543 | 85 | 131,070 | 85 | 0 | Complete, excluded |
| 10 | 6,205 | 171 | 1,061,055 | 0 | 0 | Complete, excluded |
| 11 | 24,893 | 341 | 771,683 (8,488,513 weighted) | 0 | 0 | Complete, excluded |

Degree-eight output: 644,448 first candidates, 1,969 admissible first
cosets and 39,705 second candidates. Degree-nine output: 5,333,418 first
candidates, 3,861 admissible first cosets and 78,825 second candidates.
Degree-ten output: 43,862,145 first candidates, 8,204 admissible first
cosets and 167,470 second candidates. Degree eleven uses 2,263 Frobenius
representatives of A, each of orbit length eleven, and records 32,164,772
first candidates, 1,440 admissible first cosets and 29,542 second candidates.
Its 771,683 actual cores account for all 8,488,513 scalar-normalized cores.
In each completed run no second
candidate had both a disjoint repair set and the same new-direction set.

Together with the ratio-field descent theorem, the completed degrees
eight through eleven raise the binary residual heavy-fibre ratio-field
bound from degree at least eight to **degree at least twelve**.

## 7. Consequence for the binary rank-seven classification

Combining these finite certificates with the preceding analytic results
gives the following bounded-ambient classification: if K=F_(2^n) with
n≤11 and U⊂K² has binary rank seven and no weight-one point, then its
support has geometric field of linearity larger than F2. More explicitly,
the previously proved cases give a single point, an F16-subline, or an
F32-subline, subject to existence of the stated subfield in K. The maximum
weight-four/five cases are settled by the product-space argument; the
weights-only-two/three cases with N3=7 or 4 are classified or excluded
by their separate analytic proofs. The only other residual case was
(N3,N2)=(1,40), and it is excluded here together with the ratio-field
descent for degrees at most seven.

This bounded-ambient conclusion depends on those earlier analytic cases;
the census alone certifies only the absence of the distribution (1,40)
in the four stated fields.

These finite-field exclusions do not settle the remaining case over all
larger finite extensions. The unresolved all-field problem is recorded
separately as the search for a realizable second degree-seven pencil
partition of the twenty-one singleton directions of an r=0 core.

Recorded degree-nine and degree-ten logs predate the final display-only addition of the Frobenius summary and weighted-core counter. The final source uses that reduction only for degree eleven; the numerical search and recorded coverage totals for degrees nine and ten are unchanged. Timings are machine-dependent.
