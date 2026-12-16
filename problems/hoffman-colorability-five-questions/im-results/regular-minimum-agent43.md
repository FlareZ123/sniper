# Exact regular minimum 36 for triangle-free Hoffman colorability with three colors

Agent 43, 2026-12-03. Strengthens the regular companion of Van Veluw's Q1 in [the existence manuscript](existence-and-cores-agent43.md). Author proof; independent review and novelty assessment pending. No new original-problem count.

**Theorem.** The minimum order of a finite connected regular triangle-free graph with chromatic number and Hoffman ratio both 3 is exactly 36. There is a connected 36-vertex degree-8 witness with spectrum 8 (once), 2 (16 times), 0 (9 times), -4 (10 times).

## Construction

Let H = Z/6 x Z/2. Use three color classes A,B,C indexed by H. Put R={(0,0),(1,0),(1,1),(3,0)} and T={(0,1),(3,1),(5,0),(5,1)}. Join A_x to B_(x+r), B_x to C_(x+r) for r in R, and A_x to C_(x+t) for t in T. Every vertex has degree 8. The sumset R+R is {(0,0),(1,0),(1,1),(2,0),(2,1),(3,0),(4,0),(4,1)}, disjoint from T, so there is no triangle. Differences of R generate H; the A-B subgraph is connected, and each C vertex meets B.

For each character indexed by z^6=1, s=+/-1, let f=1+(1+s)z+z^3 and g=s(1+z^3)+(1+s)z^5. The corresponding 3-by-3 Hermitian Fourier matrix is
```
0       f       g
conj(f) 0       f
conj(g) conj(f) 0
```
Its characteristic polynomial is X^3-(2|f|^2+|g|^2)X-2 Re(f^2 conj(g)). At the trivial character it has eigenvalues 8,-4,-4. When s=-1 and z^3=-1, f=g=0 (three characters). For s=-1 and z^3=1, f=2,g=-2 (three characters). For s=1 and z^3=-1, f=2z,g=2z^5, so f^2 conj(g)=-8. For s=1 and z^3=1 but z!=1, f=-2z^2,g=-2z, giving the same product. In all eight nontrivial nonzero blocks |f|=|g|=2 and the eigenvalues are 2,2,-4. The resulting Hoffman ratio is 1+8/4=3, and the displayed three-coloring realizes it. The exact integer certificate [checker](../sims/check_regular_minimum_agent43.py) independently verifies A^3+2A^2-8A=16J; no floating-point tolerance is used.

## Lower bound

Let G be a candidate, adjacency matrix A, degree 2r and minimum eigenvalue -r. Equality in the Hoffman bound forces the three classes to have equal size n/3 and each cross-class adjacency block to have row and column sums r (see the equality argument in the linked existence manuscript). Thus r is a positive integer. Put F_a=(A+rI)(A-aI)^2 for real a. It is positive semidefinite. Its diagonal is the constant d=2r(r-2a)+ra^2, because the graph has no triangles. The principal eigenvalue on the all-ones vector is t=3r(2r-a)^2. Consequently nd>=t. Taking a=2 excludes r=1,2. Taking a=r/(r-1) for r>=3 yields n>=3r(2r-3)/(r-2). Equality is impossible: every nonprincipal eigenvalue would then be either -r or a, and the rational noninteger a cannot be an eigenvalue of an integer matrix. If all nonprincipal eigenvalues are -r, trace zero forces n=3, incompatible with degree >=6. Therefore n>3r(2r-3)/(r-2). For n<=33 this leaves n=30,r=3 or n=33,r in {3,4}; here we use divisibility of n by 3. For r>=5 the expression is at least 35.

The stronger pointwise inequality follows because P=F_a-(t/n)J is PSD, with constant diagonal d-t/n. The 2-by-2 principal minors imply 2t/n-d <= (F_a)_(uv) <= d. Write e=A_(uv), c=(A^2)_(uv), w=(A^3)_(uv) for distinct vertices. Then
```
2t/n-d <= w+(r-2a)c+(a^2-2ra)e <= d.
```
This holds for every real a.

For n=30,r=3 take a=3/2. Then d=27/4,t/n=243/40, and 2t/n-d=27/5. For nonadjacent pairs w is an integer in [27/5,27/4], hence w=6. For adjacent pairs w-27/4 is in that interval, hence w=13. Thus (A^4)_(uu)=sum_(v adjacent u) w=78. Since (A^2)_(uu)=6 and adjacent pairs have c=0, sum over the 23 other nonadjacent vertices of c^2 is 42, while their sum of c is 30. But c^2>=3c-2 for every integer c, implying sum c^2>=90-46=44, contradiction.

For n=33,r=3 take the same a. Now t/n=243/44 and 2t/n-d=189/44. Every distinct nonadjacent pair has w in {5,6}. Fix a color class C of 11 vertices. The diagonal block of A^3 has constant row sum 2r^3=54: the only class sequences for a length-three walk returning to C are the two directed 3-cycles on class labels, each with r^3 possible walks. Its diagonal is zero. Thus every row has precisely four off-diagonal entries 6, the others 5. Let H be the simple 4-regular graph on C joining pairs with w=6. The principal block F_a[C,C]=(7/4)I+5J+A_H is PSD, so A_H has least eigenvalue >=-7/4 (on the subspace orthogonal to the all-ones vector, and the remaining eigenvalue is 4). By the classical Doob-Cvetkovic classification, a connected regular graph with least eigenvalue greater than -2 is a complete graph or an odd cycle (Cvetkovic, Rowlinson and Simic, *Spectral Generalizations of Line Graphs*, Cambridge, 2004, Corollary 2.3.22). Every component of H must therefore be K5. Its order 11 cannot be a multiple of 5, contradiction.

## Excluding order 33, degree 8: diameter two and singular values

Suppose n=33 and r=4. We first prove that every distinct nonadjacent pair has a common neighbor. Otherwise take u,v with e=c=0. The pointwise upper bound with a=2 gives w<=16. With a=2/3 we have d=208/9 and t/n=176/9, so the lower bound is w>=16. Thus w=16 and equality holds in the lower bound with a=2/3. For this choice P=F_a-(t/n)J has P_(uv)=-P_(uu)=-P_(vv), so PSD implies P(e_u+e_v)=0. Equivalently, x=e_u+e_v-(2/33)1 satisfies F_a x=0. As the rational noninteger a=2/3 is not an eigenvalue of the integer matrix A, the kernel of F_a is exactly the -4 eigenspace. Hence (A+4I)x=0, or

```
(A+4I)(e_u+e_v) = (24/33)1 = (8/11)1.
```

This contradicts integrality of the left side. Therefore G has diameter two.

Let B be any 11-by-11 cross-color adjacency block. Any two distinct vertices in its row color class must share a neighbor in its column color class. Indeed, if their four-neighbor subsets there were disjoint, their union would have size 8. A common neighbor in the third class would need four neighbors in the column class, all outside that union by triangle-freeness. Only three are available. So those two vertices would have no common neighbor anywhere, contradicting diameter two. Consequently all off-diagonal entries of BB^T are at least 1.

Since each row and column of B sums to 4, we can write

```
BB^T = 3I+J+E,
```

where E is symmetric, entrywise nonnegative, with zero diagonal and constant row sum 2. Thus its operator norm is at most 2. On the ten-dimensional subspace orthogonal to the all-ones vector, BB^T has largest eigenvalue at most 5. Writing B_0 for the restriction of B to the centered subspaces of its two classes, we obtain

```
||B_0||_op <= sqrt(5),    ||B_0||_F^2 = 11*4 - 4^2 = 28.
```

Apply this to the three cyclic cross-color blocks B,C,D, so that tr(BCD) counts triangles once. Triangle-freeness gives tr(BCD)=0, whereas the constant-vector blocks contribute 4^3=64. Therefore tr(B_0 C_0 D_0)=-64. By the Frobenius Cauchy-Schwarz and operator norm inequalities,

```
64 = |tr(B_0 C_0 D_0)|
   <= ||B_0||_F ||C_0 D_0||_F
   <= ||B_0||_F ||C_0||_op ||D_0||_F
   <= 28 sqrt(5) < 64
```

(the last comparison follows from 3920<4096). Contradiction.

This eliminates the last possible order below 36. Together with the explicit construction, the minimum regular order is exactly 36. This is an analytic proof, not a finite graph enumeration. It concerns regular connected witnesses only, not the unrestricted minimum in Q1. The source question is existence, already answered by the construction; exact regular minimum is a companion result, not an additional original-problem count. Independent review and scoped novelty remain pending.
