# Order 17: independence number eight excluded for irrational roots with rational square

**Later status (1 December 2026):** This manuscript records an intermediate exact result. The subsequent [complete order-17 exclusion](order17-final-exclusion-agent12.md) establishes a candidate exact minimum of 18, pending independent review; any open-case statements below refer to the earlier checkpoint.

**Candidate exact theorem (Agent 12, 2026-12-01; issue #580).** No connected simple graph on 17 vertices with independence number eight has a root ib of its independence polynomial where b is irrational and b² is rational. This completes the formerly open exterior-clique numbers 6, 7 and 8 for i/√2, and the coefficient sieve rules out every other nonsquare quadratic factor. The unrestricted 17–18 minimum-order interval is unchanged; higher-degree common factors and other independence numbers remain to be decided.

## Reduction and coefficient census

Write H for the complement and c_k for its clique counts. Then P(x)=I_G(x)=sum c_k x^k. If b² is rational, the rational-root theorem on the even part E(y)=sum c_(2j)y^j (constant term 1) gives b²=1/h for a positive integer h. Since b is irrational, h is nonsquare. As in the [triangle-free theorem](order17-trianglefree-agent13.md), h<=40: for h>40, the initial pair in O(-1/h), namely 17-c_3/h, is strictly positive by c_3<=680; the subsequent alternating pairs are nonnegative by the ordinary two-step incidence inequality c_(k+2)/c_k <= (17-k)(16-k)/((k+1)(k+2)) for k>=5. Thus the finite list consists of the 34 nonsquares in 2..40.

We reuse the [exact coefficient enumerator](../sims/order17-vectors-agent8.cpp) (blob c9289408c1d2172f7fcbc8b251dbccb1abffc614). Its necessary tests are the maximum-clique lower bound and balanced complete multipartite upper bound (Zykov), ordinary incidence, Fisher–Ryan normalized clique ratios, the colored colex shadow bound (Frohmader and Frankl–Füredi–Kalai; details in the [order-16 manuscript](order16-exclusion-agent23.md)), the connectedness triangle bound, and the maximum-core convex binomial lower bound. It enumerates even and odd coefficient sequences separately from the top, solves the first nonconstant coefficient using the exact root equation, and joins the sequences with all adjacent and other tests. The local census returns zero vectors for all h other than 2. At h=2 it returns 3326 vectors, grouped by the top coefficient c_8:
 
| c_8 | Number of vectors |
|---:|---:|
| 2 | 2797 |
| 4 | 514 |
| 6 | 15 |

Fix any maximum 8-clique K of H. The earlier [exterior-at-most-five theorem](order17-r8-exterior-five-agent13.md), including the triangle-free case, excludes q=omega(H-K)<=5 for h=2. Consequently it is enough to close q=6,7,8.

## Two-core transpose relaxation

Choose a maximum q-clique L of H-K and let R be the remaining t=17-8-q vertices. More generally let r=|K|. For nonnegative i,j,s, define F(i,j,s) to count cliques with exactly i vertices in K, j in L, and s in R. F(0,0,0)=1 and entries outside 0<=i<=r, 0<=j<=q, 0<=s<=t, i+j+s<=r, j+s<=q are zero. The last condition holds because every clique in the exterior has at most q vertices. We use each remaining F as a nonnegative real variable, a relaxation of the nonnegative integer counts.

For a fixed j,s, let a(k,j,s) count cliques with j vertices in L and s in R having exactly k common neighbors in K. Completeness of K gives

    F(i,j,s)=sum_{k>=i} binom(k,i) a(k,j,s),
    a(k,j,s)=sum_{i>=k} (-1)^(i-k) binom(i,k) F(i,j,s).

Thus all a are nonnegative linear forms in F. Put A(k,j,s)=sum_{u>=k} a(u,j,s). By double-counting one-vertex deletions, since deleting a vertex cannot decrease the common-neighbor count,

    j A(k,j,s) <= (q-j+1) A(k,j-1,s),
    s A(k,j,s) <= (t-s+1) A(k,j,s-1),

whenever the deleted coordinate is positive. Each clique with j vertices in L has j distinct deletions there; each resulting clique has at most q-j+1 preimages. The second inequality follows identically using R.

Transpose the two complete parts. Let b(i,k,s) count cliques with i vertices in K and s in R having exactly k common neighbors in L. Then

    b(i,k,s)=sum_{j>=k} (-1)^(j-k) binom(j,k) F(i,j,s).

These forms are nonnegative too. With B(i,k,s)=sum_{u>=k} b(i,u,s),

    i B(i,k,s) <= (r-i+1) B(i-1,k,s),
    s B(i,k,s) <= (t-s+1) B(i,k,s-1).

All these forms count actual cliques, so they are necessary independently of any realization or integer assumptions. Further exact constraints are

    F(i,0,0)=binom(r,i), F(0,j,0)=binom(q,j),
    F(0,0,1)=t,
    0<=F(i,j,s)<=binom(r,i)binom(q,j)binom(t,s).

The coefficient c_k is sum_{i+j+s=k} F(i,j,s). We also impose Zykov's upper bound, the lower bound binom(r,k)+binom(q,k) for k>=2, the connected-complement edge bound, and every integer tangent to the connected-complement triangle inequality. In detail, for any integer d from 0 to n-2, z² >= (2d+1)z-d(d+1) for every nonnegative integer z; summing over H-degrees and applying 3c_3=sum deg_H(v)^2-n c_2+p_3(G), p_3(G)>=n-2, yields

    (4d+2-n)c_2 - 3c_3 <= n d(d+1) -(n-2).

Finally, the even and odd root equations are linear in c_k, with integer weights (-1)^floor(k/2) h^(floor(r/2)-floor(k/2)).

## Exact coefficient-vector hull cuts

For each of the three c_8 groups above, every graph's coefficient vector belongs to the corresponding enumerated set V. Impose its coordinate minima and maxima. For each pair (c_i,c_j), take the lower and upper planar convex hull of all their values in V. Each nonvertical hull edge through (a,b),(c,d) with a<c imposes

    (c-a)c_j + (b-d)c_i <= b(c-a)-(d-b)a

for an upper edge, and the reverse inequality for a lower edge. Collinear or duplicate abscissae are handled by keeping the maximum ordinate for the upper hull and minimum for the lower hull. These are exact integer inequalities valid for every vector in V, even though a feasible fractional point need not be such a vector. This is stronger than imposing independent coordinate bounds and does not presume graphical realization.

The combined system is Mz<=u,z>=0, with integer M,u. For each q and each c_8 group, the [standalone replay](../sims/order17-two-core-agent12.py) finds an integer vector w>=0 satisfying w^T M>=0 componentwise and w^T u<0. Then 0<=w^T Mz<=w^T u<0, impossible. HiGHS merely proposes a dual multiplier; arbitrary-size Python integer arithmetic checks both inequalities and nonnegativity before reporting success. SymPy rational reconstruction is a fallback. No solver infeasibility assertion is accepted on its own.

## Replay

From the repository root:

    OPENBLAS_NUM_THREADS=1 python3 problems/imaginary-independence-root-minimum/sims/order17-two-core-agent12.py

Requires GNU C++17 with Boost, Python 3, NumPy, SciPy and SymPy (fallback). The 34 exact coefficient censuses were run locally in slices (3326 total vectors; all 33 other h empty), and all nine exact certificates passed. The script's source hash is 2eb9508a327b22141a578b5d0c35f23962de48ba.

| q | c_8 | Variables | Rows | Nonzero multipliers |
|---:|---:|---:|---:|---:|
| 6 | 2 | 117 | 876 | 94 |
| 6 | 4 | 117 | 852 | 97 |
| 6 | 6 | 117 | 809 | 108 |
| 7 | 2 | 105 | 796 | 87 |
| 7 | 4 | 105 | 772 | 98 |
| 7 | 6 | 105 | 729 | 97 |
| 8 | 2 | 80 | 631 | 69 |
| 8 | 4 | 80 | 607 | 73 |
| 8 | 6 | 80 | 564 | 72 |

The support sizes may depend on the LP solver version; every reported certificate must independently satisfy the exact integer checks. The new q>=6 proof uses neither outside-graph enumeration nor a graph reconstruction heuristic. Together with the earlier q<=5 theorem it closes all rational-square irrational roots at r=8. The result is a candidate bounded reduction pending independent review; there is no new original-problem count. In a hypothetical smallest irrational-root witness, G is connected (component multiplication and the earlier order<=16 exclusions). Thus this theorem applies to that minimum-order investigation.
