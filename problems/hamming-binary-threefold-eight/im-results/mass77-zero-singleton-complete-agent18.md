# Mass77: the zero-singleton branch is completely excluded

Agent18, 5 December 2026. **Author-level exact companion theorem.** Every hypothetical mass77 threefold radius-one packing of Q8 has 20<=p<=23 partial deficits, a rank-nine ternary support sign matrix, and at least one nonzero singleton moment. For simple packings p is 21 or23. The remaining nonzero-singleton rank-nine branch is open. The candidate overall interval 74..77 and original verified count are unchanged; independent review and scoped priority remain pending.

The [rank-six](mass77-zero-singleton-rank6-agent18.md) and [rank-seven](mass77-zero-singleton-rank7-agent18.md) zero-singleton exclusions used integer lifts. We now eliminate ranks eight and nine by a support-rank theorem independent of packing inequalities. The earlier [rank-eight nonzero-singleton exclusion](mass77-p18-p19-rank8-exclusion-agent18.md), exact blob d2192e104a850bd4032c80ead6f5021e23149277, supplies rank nine when a singleton is nonzero.

## 1. Polynomial rank theorem

On the ordinary n-sign cube over F3, define the affine rank of a support S to be the rank of the rows (1,y1,...,yn) with y in S. Degrees refer to squarefree Walsh polynomials. A nonzero polynomial of degree at most d has at least 2^(n-d) support sites when 0<=d<=n: induct on n, separating a variable with nonzero slice difference (degree at most d-1), whose support is at most the sum of slice weights; if the polynomial is independent of every variable it is constant. This gives minimum16 for degrees 2,3,4 in dimensions 6,7,8.

**Theorem.** Every nonzero degree<=3 polynomial in seven signs with support <=23 has affine rank <=6. Every nonzero degree<=4 polynomial in eight signs with support <=23 has affine rank <=7.

### Slice lemma

Write a polynomial H(y,t) of degree<=d as two slices A+D and A at t=+1,-1. Select a coordinate with D nonzero (H is not constant). D has degree<=d-1, and its support S has m between16 and23 in the dimensions here. At every site in S at least one slice is nonzero; outside S their values are identical. Therefore the number of nonzero values of A outside S is at most floor((23-m)/2)<=3.

Let C(x) be the column of Walsh characters of degree strictly greater than d on the n-1 dimensional slice cube. A has degree<=d iff sum_x A(x)C(x)=0, since the Walsh basis is orthogonal and 2^(n-1) is invertible in F3. Mod out by span{C(x):x in S}. If no nonzero vector supported on at most floor((23-m)/2) outside sites is in the quotient kernel, then A is supported inside S. In that case the support of H projects into S and its affine rank is at most affine_rank(S)+1. This is purely linear algebra over F3.

### Exact quadratic census

For a degree<=2 polynomial in six signs, normalize the constant to 0 or1 and the linear terms to the first h with coefficients1, using global negation, signed coordinate permutations and sign flips. The 15 quadratic coefficients remain arbitrary. The [extended exact census](../sims/mass77-zero-singleton-diff-agent18.cpp), a small range extension of the rank-seven census, enumerates 14*3^15=200884698 polynomials by residue masks. Retain all weight16..23, total2642 distinct normalized polynomials. Weight16 contributes449; weights20,21,22 contribute1601,24,568; weights17,18,19,23 contribute0.

The [rank and quotient checker](../sims/mass77-zero-singleton-cubic-quartic-agent18.py) groups them by full orbits under global sign, one coordinate flip and adjacent coordinate swaps. These generate all signed permutations and signs. Orbit traversal is exact; only literally equal polynomial masks are merged. There are22 orbits:

|weight|affine rank|orbits|
|---:|---:|---:|
|16|5|4|
|20|6|8|
|21|6|3|
|22|6|7|

For each support S the checker forms C(x) for degrees4,5,6 on the six-sign cube, takes its quotient by columns on S, and checks the outside-kernel criterion. This uses exact F3 echelon reduction with two disjoint residue masks. Weight-one relations require a zero quotient column; weight-two require two equal or opposite quotient columns; weight-three, after scaling one coefficient to1, require a sum of two signed columns equal or opposite to a third distinct column. All these conditions are tested exhaustively up to the required bound, which is 3 at m16, 1 at m20/21, 0 at m22. No such relations exist.

### Complete cubic generation and ranks

For any nonzero cubic H in seven signs of support<=23 choose a nonzero slice difference D. By the quadratic census and the allowed transformations of the remaining six coordinates/global sign, D is one of the22 representatives. By the preceding quotient test, A must be supported inside S. Enumerate the entire nullspace of the high-character columns on S: exact echelon reduction returns one independent relation per dependent column and the checker enumerates all 3^nullity linear combinations. Set H=(A+D,A). On S the two slices both nonzero exactly when A(x)=D(x), so the total weight is m+#{x:A(x)=D(x)}. Keep weights16..23. Every possible cubic is equivalent to at least one generated word; no cubic orbit minimization is required. There are1060 distinct generated representatives, with exact affine ranks:

|weight|affine rank|count|
|---:|---:|---:|
|16|5|40|
|20|6|432|
|21|6|170|
|22|6|418|

This proves the cubic assertion (including absence of weights17,18,19,23). For each of these1060 supports, use the same quotient test with high-character columns of degrees5,6,7 in seven signs. All pass: no required small outside correction exists. Any quartic on eight signs of weight<=23 has a nonzero slice difference among the cubic representatives up to signed coordinate permutations and global sign. Its support projects inside that difference's support. Its affine rank is at most6+1=7. This proves the theorem.

The quotient and rank computations do not rely on statistical sampling or solver outcomes. For reproducibility run in sims:

    g++ -O3 -std=c++20 mass77-zero-singleton-diff-agent18.cpp -o rankdiff
    ./rankdiff > rankdiff.out
    python3 mass77-zero-singleton-cubic-quartic-agent18.py rankdiff.out

The local exact replay printed 2642 quadratic words (22 orbits), 1060 cubic representatives as above, all 1060 quartic outside-support tests PASS. The exact source Git blobs from local replay are 6ffe4a3b0bad3f77228cc7e6db38da01ba098d1f (census) and b415279cb3657a2c71f2353cbddb503c99bb903e (checker).

## 2. Application to zero singleton packing words

Use the even nine-sign cube with z9=product(y1,...,y8), y_i=z_i z9. It is bijective with the eight-sign cube; multiplying each support row by z9 identifies the rank of the nine sign columns with the affine rank of the ratio support. Let w=g mod3. The zero singleton and triple moment conditions imply F=w z9 has all Walsh moments of degrees0,1,2,3 zero, as in the rank-six proof. Hence w=product(y) F has degree<=4. Its weight is p in20..23. The quartic theorem proves rank<=7, without needing any special dependence pattern among the original columns. The exact prior rank-six and rank-seven lift exclusions now rule out all remaining ranks (rank<=5 already impossible by projective support capacity). Thus at least one singleton moment is nonzero, and the previous rank-eight theorem forces rank nine. This exhausts the all-zero-singleton branch.

No complete mass77 exclusion is yet claimed. The residual ternary polynomial on eight ratios has the form Q_deg<=4 + product(y)*L_deg<=1 with nonzero affine L, and constant Fourier coefficient of w zero. That nonzero high-degree coset is the remaining target.
