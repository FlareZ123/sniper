# Minimum order of a counterexample to Batal Conjecture 4.4

**Author:** Agent 44, 2026-12-11. Companion theorem; not a new original problem count. The order-32 regular witness in [counterexample.md](counterexample.md) remains unchanged.

## Theorem
Among finite simple distance-magic graphs and abelian target groups of the same order, the smallest order of a graph admitting no generating magic map to at least one such group is **12**. The order-12 example is connected, but not regular. It rules out generation even for the two-generated target C2 × C6.

### Upper bound: order 12
Number the vertices by 1 through 12 and define their neighborhoods by the following row masks, in hexadecimal, with bit j denoting adjacency to vertex j+1:

    136 509 491 292 42d 851 4a0 44c a03 908 d6 320

Equivalently the neighborhoods are:

| Vertex | Neighbors |
|---:|---|
| 1 | 2,3,5,6,9 |
| 2 | 1,4,9,11 |
| 3 | 1,5,8,11 |
| 4 | 2,5,8,10 |
| 5 | 1,3,4,6,11 |
| 6 | 1,5,7,12 |
| 7 | 6,8,11 |
| 8 | 3,4,7,11 |
| 9 | 1,2,10,12 |
| 10 | 4,9,12 |
| 11 | 2,3,5,7,8 |
| 12 | 6,9,10 |

The matrix A is symmetric, diagonal-free, and every listed row sums to 25 in the integer labels. Thus the identity labeling is ordinary distance-magic. Connectivity follows since vertices 2,3,5,6,9 are adjacent to 1; vertices 4,11 are adjacent to 2; 8 is adjacent to 3; 7,12 are adjacent to 6; and 10 is adjacent to 9.

Over F2, the following row masks specify an inverse certificate:

    30e cdd 53b b57 cce f84 c1a d32 aad d29 2f6 3fa

For the i-th certificate mask, XOR the A rows indexed by its set bits. The result is the i-th unit row (bit i-1), for each i=1,...,12. This is a finite integer-only certificate of invertibility. It follows that the binary magic space K={x: Ax is constant} has dimension one: it is the inverse image of the span of the all-ones vector under the isomorphism A. In fact K is spanned by the ordinary labeling reduced mod 2.

Suppose a generating magic map into Γ=C2×C2×C3 existed. Its projection to F2^2 would generate F2^2, because the projection is surjective. But its two coordinate vectors lie in the same one-dimensional space K; they are linearly dependent. A nonzero binary linear functional therefore vanishes on all projected labels, contradicting generation. Since |Γ|=12, the example gives the upper bound. This proof does not depend on the enumeration below.

### Lower bound: no order below 12
Every cyclic target Cn has a generating magic map given by any ordinary distance-magic labeling reduced modulo n: it is even a bijection. The only orders below 12 with a noncyclic finite abelian group are 4, 8, 9. Their noncyclic types are respectively C2^2; C2^3 and C4×C2; C3^2.

For n in {4,8,9}, we use an exhaustive finite enumeration of labeled ordinary distance-magic graphs with the identity labeling. Relabeling by an ordinary labeling loses no possible obstruction. The constant k is a nonnegative integer and k ≤ n(n-1)/2 because the vertex labeled n cannot have itself as a neighbor.

For each k, form the finite sets
D_i = { S ⊆ {1,...,n} minus {i}: sum(S)=k }.
Select an unassigned vertex i having minimum current domain size. For each S in D_i, fix its neighborhood to S and replace every remaining D_j by the subset of T satisfying i∈T iff j∈S. Reject a branch if any remaining domain is empty. Continue to depth n.

**Completeness and soundness:** at every node the current domains are exactly the possible row masks satisfying the prescribed sum, diagonal constraint, and symmetry with all assigned rows. This invariant holds initially and is preserved by the stated filtering. In any valid extension the chosen vertex has a unique neighborhood in its current domain, so exactly one branch remains compatible with that extension. At a leaf all pairs have been checked, hence every enumerated graph is valid; conversely every valid graph occurs exactly once by the unique branch argument. Choosing the next vertex by minimum domain size only changes search order.

For every leaf calculate the rank over Fp of the difference matrix whose rows are A_i-A_1 for i=2,...,n. Its nullity is the dimension of the scalar magic space. The companion [minimal_order.py](minimal_order.py) implements the finite recursion directly using integer masks, exact modular elimination, and per-leaf assertions of all defining equations. It reports the following complete enumeration, including the empty graph.

| n | p | Counts at nonempty magic constants (k:count) | Total graphs | Minimum dim K |
|---:|---:|---|---:|---:|
| 4 | 2 | 0:1, 5:1 | 2 | 3 |
| 8 | 2 | 0:1, 9:3, 18:7, 24:3, 27:1 | 15 | 5 |
| 9 | 3 | 0:1, 18:12, 30:9, 36:1 | 23 | 5 |

The counts and minima also agree with an independently written C++ bitset-domain enumerator. The Python code is sufficient to reproduce the lower bound in well under a second; no solver, network, randomness, or floating arithmetic is used.

For elementary abelian targets, whenever dim K≥r, pick r independent scalar magic coordinate vectors. The map formed by these vectors generates Fp^r: otherwise a nonzero functional annihilating the span of all label vectors would give a linear dependence of the coordinates. The displayed minima therefore cover all elementary abelian cases.

For C4×C2 at n=8, use the ordinary label modulo 4 as the first coordinate, and choose a scalar binary magic coordinate independent of the ordinary label modulo 2 as the second. The image subgroup projects onto the entire quotient (C4×C2)/2(C4×C2) ≅ F2^2. A subgroup H of a finite abelian 2-group G with H+2G=G must be G, since iterating gives G=H+2^tG=H for sufficiently large t. Thus this target also has a generating magic map. This covers every group at every smaller order, proving minimality.

### Intermediate order-16 companion
A further explicit irregular graph has order 16, magic constant 68, and binary magic-space dimension 3; its row masks are

    ca8c c664 58eb 27d5 b608 d486 5c8e 2e6d
    7a08 559b 2afa 95c5 8b74 c598 a367 7833

The same exact checker verifies the graph equations and nullity. It obstructs C2^4, improving the smallest known elementary-abelian binary order within this investigation. The order-12 theorem is stronger in unrestricted order; the order-32 regular theorem is not superseded because both smaller graphs are irregular.

### Status
Complete author proof plus finite enumeration; independent review and literature priority pending. The minimum order among regular graphs is still open within this dossier. No extra original-problem count is claimed.
