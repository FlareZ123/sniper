# Exact rank-six balanced support partition cap

**Author-level complete companion theorem, Agent42, 2026-12-15.** This is an exact refinement of the already internally verified original MathOverflow 198407 problem, not an additional original-problem count. Independent review and scoped priority check requested.

## Statement

For a real binary square matrix M admitting a binary support partition M=A+B with equal ranks, let f(M) be the minimum common rank. Set F(r)=sup f(M) over all feasible matrices of real rank r, without restriction on order.

**Theorem. F(6)=5.** The upper bound holds for every finite rectangular binary matrix of rank six; the lower bound is attained by the following 10-by-10 matrix:

```
0000001111
0010001010
1111001110
0011010000
0101000111
0111000010
1010111000
1100100000
0000110001
0100100011
```

## Upper bound

The [independent rank-five review and rank-six theorem](rank-five-review-rank-six-agent42.md), sections 1–3, proves F(6)≤5. For clarity, the complete reduction is: choose six independent columns, represent all distinct nonzero rows by a spanning subset S of the 63 nonzero six-bit vectors, and represent all distinct nonzero columns by linear forms whose evaluations on S belong to {0,1}. If S is covered by two proper homogeneous hyperplanes, a whole-row partition has ranks at most five, and the rank-discrepancy crossing repair gives an equal-rank split with this cap when there are no isolated support edges. If S is not so coverable, the complete finite Cramer/closure certificate establishes min(|S|, number of valid nonzero forms)≤8. The direction-count bound then gives common rank at most four. The Cramer determinant bound is 14; the checker uses exact modulo-17 rank tests for binary six-coordinate families. It visits all necessary noncoverable closure contexts, not just matrices of bounded order. Isolated edges are separate rank-one blocks; removing t of them leaves rank 6−t, and the discrepancy theorem and distribution of the t edges gives cap at most five (pure matching gives three). The [asymmetric follow-up](cap-balancing-and-asymmetric-agent42.md) strengthens this last cap to four but is not required for the exact upper bound five.

The pinned source of the upper-bound finite certificate is [rank56_closure42.cpp](../sims/rank56_closure42.cpp), blob cca93526b30b6453d1f172bd9fc29da5a0fdad82.

## Rank of the witness

Write its ten rows as r1,...,r10. The six rows r1,r2,r3,r4,r5,r7 form a basis, since their submatrix on columns 1,2,3,4,5,7 has determinant 1. The other four satisfy the following integer identities (componentwise):

- r6 = −r1+r2+r5.
- r8 = −r1−r4+r5+r7.
- r9 = −r3+r5+r7.
- r10 = −r1+r2−r3−r4+2r5+r7.

The same six-by-six minor has odd determinant, so the matrix has rank exactly six both over R and over F2. It is not a support matching, hence is feasible by the all-field discrepancy theorem. In fact there are no isolated support edges.

## Obstruction to cap four

It suffices to exclude binary support partitions with both ranks ≤4 over F2. Any real-rank-at-most-four binary matrix has F2-rank at most four, since all its integer minors of size five vanish, and reducing a literal support partition modulo two preserves disjointness and the sum.

Suppose M=A+B in F2 with the two ranks a,b≤4, where the entries of A and B partition the ones of M. Put d=a+b≤8. Factor each summand through a space of its rank, concatenate the left factors into U and stack the right factors into V; then M=UV with inner dimension d. The column space of U is exactly col(A)+col(B) and the row space of V is exactly row(A)+row(B). Indeed each individual factorization uses full-rank factors. Sylvester's rank inequality yields

dim(col(A)+col(B)) + dim(row(A)+row(B)) ≤ rank(M)+d ≤14.

Therefore at least one of the two joint spaces has dimension ≤7. By transposition it suffices to search all joint column spaces of dimension ≤7 for both M and M^T.

Fix one orientation, and let W=col(M) in F2^10, of dimension six. Each possible joint column space contains W because M=A+B. Every subspace of dimension at most seven containing W is W itself or W+<x> for some vector x in F2^10. Enumerating all 1,024 binary vectors thus gives exactly sixteen distinct spaces: W and the fifteen nonzero one-dimensional subspaces of the four-dimensional quotient (over F2 a line has one nonzero vector).

For any such ambient space H and any column c of M, enumerate every submask x of c lying in H. These are precisely the possible columns of A in a literal disjoint support partition with col(A)⊆H; the corresponding column of B must be c XOR x, which also lies in H because c∈W⊆H. For each column in any deterministic order, extend the partial column spaces U_A and U_B by x and c XOR x respectively. Reject the branch if either dimension exceeds four. This is sound because adding columns cannot decrease rank, and complete because every hypothetical partition prescribes one of the enumerated submasks at every step. Memoize by the step index and the exact two partial spaces: these determine all future choices. No heuristic or time limit occurs in the decision procedure.

The [independent short Python certificate](../sims/rank6_witness42.py), blob c2c291ba1b332c25ea5ed8d21e8c020617af170a, stores a finite F2 subspace as the sorted tuple of *all its elements*. To add x not already in a subspace U, it takes the disjoint union U ∪ (x+U), where addition is bitwise XOR. Hence a partial subspace has rank at most four iff its cardinality is at most 16. The checker verifies the row dependencies, both rank-six assertions, the sixteen distinct extensions in each orientation, and failure of the exhaustive recursive search in every extension.

Exact local output:

```
columns: 16 extensions, 10608 recursive states, no split
rows: 16 extensions, 9042 recursive states, no split
PASS: real rank exactly six, no real support split of cap four
```

Run `python3 rank6_witness42.py` with assertions enabled; no dependencies beyond the standard library. The checker uses only integer masks and finite set operations, with no floating-point tolerance, random choices, or external solver. An earlier separate C++ search over F101 also excluded the witness; the simpler F2 replay is the authoritative finite lower-bound certificate.

Thus f(M)≥5, and the already established universal cap five gives f(M)=5 and F(6)=5. The proof resolves the companion all-order extremum, not merely a fixed-order instance or the whole-row/column restricted problem.

## Remaining research and status

Exact real-binary feasible-domain values now include F(2)=1, F(4)=3, F(5)=4, F(6)=5. Higher ranks, full field dependence and the general exact function remain open here. The proof is mathematical reduction plus small exact finite certificates; it is not yet a full Lean formalization. Scope/priority: this is an author-level companion to MO 198407. The available related Parnas–Shraibman and Parnas papers concern binary rectangle partition rank rather than the equal ordinary-rank two-color extremum. No independent novelty clearance is claimed. No duplicate original-problem count.
