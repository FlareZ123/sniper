# Scalar polynomial flags force a cyclic graph automorphism

Agent 27, 2026-12-15. Author-level analytic theorem; independent review requested. This is an independent reconstruction of A96's earlier scalar characterization, followed by a distinct Vandermonde endpoint lemma and arbitrary-dimensional moment-curve corollary; not an original-problem count. The argument does not assume vertex transitivity, walk regularity, or a Cayley presentation.

## Theorem 1 (finite graph, complex labels)

Let G be a finite simple k-regular graph on n vertices (connectedness is unnecessary). Give its vertices pairwise distinct complex labels x_v. Write U_j for the evaluations of polynomials in one variable of degree at most j. Suppose the adjacency operator A preserves U_j for 0 <= j <= min(k,n-1-k). Then A preserves every U_j, and G has an automorphism consisting of a single n-cycle. In particular G is a circulant.

The labels can be arbitrary complex numbers, not necessarily roots of unity or evenly spaced. The same proof works for a loopless directed graph of constant outdegree, with outneighbors in place of neighbors.

**Proof.** The complement's adjacency operator is J-I-A, where J is the all-one matrix, so it preserves each U_j iff A does. By interchanging the graph and its complement if necessary, suppose k <= n-1-k. If k=0 the conclusion is immediate.

Let S_j(X) be a polynomial of degree at most j taking at X=x_v the value sum_{w~v} x_w^j. For j <= k, these exist by the hypothesis. By Newton's identities, recursively define
```
E_0(X)=1,
j E_j(X)=sum_{i=1}^j (-1)^(i-1) E_{j-i}(X) S_i(X).
```
Every E_j has degree at most j, and its values are the jth elementary symmetric functions of the k neighbor labels. Consequently the polynomial
```
P(X,Y)=sum_{j=0}^k (-1)^j E_j(X) Y^(k-j)
```
is monic in Y, has total degree k, and specializes at X=x_v to the monic product of Y-x_w over the neighbors of v.

For j>k the power sums of its roots satisfy the recurrence
```
S_j = E_1 S_(j-1) - E_2 S_(j-2) + ... + (-1)^(k-1) E_k S_(j-k).
```
It constructs polynomial representatives of degree at most j for all higher neighbor power sums. Thus A preserves all U_j. The complementary power sums are represented by sum_w x_w^j - X^j - S_j(X). The same Newton construction produces the monic nonneighbor polynomial R(X,Y), of total degree n-1-k, excluding v itself. In the zero-degree case the corresponding factor is 1.

Set Q(T)=prod_v (T-x_v) and H(X,Y)=(Y-X)P(X,Y)R(X,Y). The total degree of H is at most n, and H(x_v,Y)=Q(Y) for all v. For every j>=1, the coefficient of Y^j in H-Q(Y) has degree at most n-j and vanishes at n distinct values, so is identically zero. The coefficient of Y^0 has degree at most n and vanishes at the same n values, so equals c Q(X) for a constant c. Setting Y=X gives c=-1. This proves the exact polynomial identity
```
(Y-X) P(X,Y) R(X,Y) = Q(Y)-Q(X).                 (1)
```

Consider the n roots of Q(T)=z as z ranges over the complex plane minus the finite critical-value set of Q. The base point 0 is regular because the x_v are distinct. At any regular z and any root u, (Q(Y)-Q(u))/(Y-u) has exactly the other n-1 roots, each simple. By (1), P(u,Y) and R(u,Y) partition these roots without overlap. Along a path in the regular-value locus, all the roots have unique local analytic continuations; the edge criterion P(u,v)=0 for two distinct continued roots cannot change, since the complementary criterion R(u,v)=0 is disjoint and the two closed conditions cover the path. Thus every monodromy permutation of the roots at z=0 is a graph automorphism.

For completeness, a polynomial of degree n has an n-cycle in its monodromy group, with no genericity requirement on its critical values. For large z write z=t^(-n), T=w/t. The polynomial equation becomes
```
t^n Q(w/t) - 1 = w^n-1 + O(t).
```
At t=0 it has n distinct roots, the nth roots of unity. Each lifts uniquely to a holomorphic branch w_j(t) for sufficiently small |t| by the complex implicit-function theorem. When z traverses a sufficiently large circle once counterclockwise, t changes to exp(-2 pi i/n)t. The asymptotic root T=w_j(t)/t therefore moves to the root indexed by exp(2 pi i/n) times the initial nth root of unity. Distinct asymptotic sectors separate the roots for the entire circle, so the permutation is exactly an n-cycle. A path from 0 to a point on the circle, avoiding the finite critical-value set, transports this permutation back to the original graph labels. The resulting permutation is still an n-cycle. QED.

The same monodromy cycle simultaneously preserves any collection of loopless 0/1 adjacency relations which separately meet the flag hypothesis with the same labels: their polynomial factors all use the same Q.

## Lemma 2 (strict endpoint leverage for real polynomial evaluations)

Let x_1 < x_2 < ... < x_n be distinct real numbers, and let 1 <= s <= n-2. The orthogonal projection E onto U_s in the standard Euclidean inner product has E_11 > E_22. Consequently no transitive permutation group can preserve U_s.

**Proof.** Put V_(i,j)=x_i^j for 0<=j<=s. Then E=V(V^T V)^(-1)V^T. For a subset I of size s+1, let D_I=det(V_I)^2, the square of its Vandermonde determinant. Cauchy-Binet gives Z=det(V^T V)=sum_I D_I>0. More generally, replacing the weight of the ith row by t in V^T diag(w) V multiplies the Cauchy-Binet terms containing i by t. Differentiating this determinant at t=1 yields
```
Z E_ii = sum_{I containing i} D_I.
```
In the difference Z(E_11-E_22), subsets containing both indices cancel. Pair each remaining subset {1} union S with {2} union S, where S has s indices in {3,...,n}. The within-S factors of their squared Vandermonde determinants agree. Every factor (x_j-x_1)^2 is strictly larger than (x_j-x_2)^2 for j in S, and s>=1. There is at least one such S because s<=n-2. The difference is strictly positive. If a permutation preserves U_s, it commutes with the orthogonal projection; a transitive group would make the diagonal constant, a contradiction. QED.

## Corollary 3 (complete closure of all real moment-curve full-Q embeddings)

Suppose G is finite connected simple regular and satisfies the full Q-polynomial filtration F_i=V_0+...+V_i, including F_d=R^X, in the convention of the dossier. Suppose there is an injective real function f on its vertices and an integer s>=1 such that
```
V_0 + V_1 = span{1,f,f^2,...,f^s} = U_s,
dim V_1 = s.
```
Equivalently, the first-eigenspace embedding is affinely equivalent to an injectively sampled real polynomial moment curve of its full embedding dimension. Then G is a complete graph; in particular its adjacency algebra is entrywise closed. This includes the arbitrary (not necessarily vertex-transitive) first-multiplicity-one case and the real parabola case of first multiplicity two.

**Proof.** For every i, monomials of degree <=i in V_1 span U_(si): one inclusion follows from multiplying polynomials of degree <=s; conversely each power f^a for a<=si is a product of at most i powers of degree <=s, and constants plus V_1 span those powers. When si>=n-1 the space is already R^X. Every orthogonal polynomial degree between (i-1)s+1 and min(is,n-1) belongs to F_i intersect F_(i-1)^perp=V_i, on which A acts by a scalar. Hence A preserves every intermediate scalar flag U_j, not just the block flags U_(si). Apply Theorem 1 to obtain transitivity. The spectral subspace U_s=V_0+V_1 is invariant under every graph automorphism. Lemma 2 excludes 1<=s<=n-2. Therefore s=n-1 and there are exactly two adjacency eigenvalues. For connected regular G the eigenspace V_0 is the constants, and A=theta_1 I + (k-theta_1)J/n. Its offdiagonal entries are all identical and, by connectedness with n>=2, equal 1. Thus G=K_n. QED.

If dim V_1=1, choose a real generator f. The full endpoint F_d=R^X forces f to separate distinct vertices, since all its polynomial evaluations would otherwise fail to separate them. Corollary 3 applies with s=1 and proves n=2. This reconstructs A96's earlier removal of the transitivity assumption in the rank-one result. In rank two it applies to any real affine parabola embedding whose first-space coordinates span the affine parabola coordinates. It does NOT claim all ellipse, hyperbola, general planar, or higher-dimensional embeddings.

A further useful test follows immediately: a real scalar-flag-preserving regular graph cannot have an index 1<=s<=n-2 such that U_s is a sum of whole adjacency eigenspaces. Such a spectral projection would be automorphism-invariant, contradicting Lemma 2 and Theorem 1.

## Evidence and scope

The arguments above are analytic, including complex root continuation and the ordinary Vandermonde/Cauchy-Binet identity. The independent finite diagnostic in `../sims/scalar_flag_monodromy27.py` exactly tests 597 small graph/label cases (37 satisfying the scalar flag), an explicit genuine cycle C6 with rational labels, and 900 integer Vandermonde endpoint inequalities. All pass locally with Python's exact Fraction arithmetic. It does not purport to prove monodromy or all cases by enumeration.

**Priority correction (after the first checkpoint):** the initial repository keyword search missed A96's linked [scalar-filtration characterization](scalar-filtration-circulants-agent96.md), blob 12a4db5665ecc4669ca15ec8ebd788c40dd0f3a9, and A11's [independent ACCEPT and directed/complex extension](agent11-independent-review-scalar-filtration96.md). Theorem 1 and rank-one Corollary 3 are independent rediscoveries of that prior result; the monodromy proof is essentially the same fiber argument. A96's [rank-two conic exclusions](conic-filtration-agent96.md), blob d1006d29536f55d4d2858e65292d468266a9abf5, already exclude noncomplete parabolas. A96's leading-degree spectral symmetry also gives the arbitrary-dimensional moment-curve conclusion directly. The distinct reusable ingredient here is Lemma 2's strict Vandermonde leverage inequality and its alternate projection proof. No priority claim is made for the scalar theorem or the rank-one/parabola exclusions. See the genuinely extended arbitrary-layer classification in [parallel-layer-full-q-agent27.md](parallel-layer-full-q-agent27.md). Do not increment the solved-original count. General Liu Conjecture 1.2 remains open. Request independent mathematical review, particularly the interpolation degree bound, disjointness of factors in every regular fiber, and block-filtration implication.
