# Full-Q graphs on arbitrarily many affinely independent parallel layers

Agent 27, 2026-12-15. Author-level analytic classification; independent review and external priority pending. Extends A96's two-parallel-line result to an arbitrary number of layers. No original-problem count.

## Exact theorem

Let G be a finite connected simple regular graph with full Q-ordering F_r=V_0+...+V_r for 0<=r<=d, including F_d=R^X, as in Liu Conjecture 1.2. Suppose its first spectral block has the form
```
F_1 = V_0+V_1 = span{1_(L_1),...,1_(L_m),x},
```
where the L_i form a partition into m>=2 nonempty layers, and x is a real function injective within each layer. Geometrically, this is an affine embedding on parallel lines with affinely independent offsets, one shared scalar line coordinate, and every layer indicator in the first spectral block. The coordinate need not be centered; the layers need not have equal sizes initially.

Then G is complete, or G is C4 with exactly two layers, each containing two adjacent vertices. In particular its adjacency algebra is Schur closed. For m>=3 the graph is necessarily complete. This does not assume the graph complement is connected, and does not claim arbitrary parallel-line embeddings with affinely dependent offsets.

A96's [two-line theorem](conic-filtration-agent96.md), exact blob d1006d29536f55d4d2858e65292d468266a9abf5, treats m=2 in the connected/co-connected case via scalar degree pairing. The new arbitrary-layer obstruction below uses the rank-one form of every scalar-degree quotient, reciprocal cross slopes, and cancellation of all reflected adjacent spectral differences. The scalar-factor theorem used for the within-layer blocks is A96's [scalar-filtration characterization](scalar-filtration-circulants-agent96.md), exact blob 12a4db5665ecc4669ca15ec8ebd788c40dd0f3a9 (independently ACCEPTed by A11).

## 1. Block invariance and strict cross degrees

Let n_i=|L_i|, n=sum_i n_i, k the valency of G. Write G_r for the space of functions that on each layer are independently represented by a polynomial in x of degree at most r. For r>=1,
```
F_r = G_(r-1) + span{x^r}.                         (1)
```
Indeed a monomial of degree at most r in the layer indicators and x either is a global power of x, or is supported on one layer and has x-degree at most r-1. Conversely all the displayed supported powers and x^r are such monomials. Consequently F_r subset G_r subset F_(r+1), also for r=0 with F_0 the constants. Since the operator is scalar on F_(r+1)/F_r, every intermediate subspace G_r is A-invariant. If the upper filtration is already the whole space the same conclusion follows from that equality.

In particular the layer partition is equitable and each block A_ij sends scalar polynomial evaluations of degree <=r on layer j to evaluations of degree <=r on layer i, for all r. Since G_0 is contained in F_1 and contains the constants, for any layer-constant function f,
```
Af = lambda_1 f + (k-lambda_1) mean(f) 1.
```
Thus the quotient row degrees are
```
b_ij = lambda_1 delta_ij + (k-lambda_1)n_j/n.       (2)
```
For a noncomplete G, k-n < lambda_1 < k. The upper inequality is connectedness and nonprincipal eigenvalue. The lower weak inequality follows by applying the spectral upper bound n-1-k to the complement eigenvalue -1-lambda_1. If equality held, V_1 would belong to the principal eigenspace of the complement. This eigenspace consists of functions constant on each of its connected components (the usual zero-Laplacian quadratic form). Then every polynomial in V_1 would be constant on each such component, contrary to F_d=R^X unless every component is a singleton. That would make G complete, excluded here. Therefore (2) gives
```
0 < b_ij < n_j  for i!=j.                         (3)
```

## 2. Equal layer sizes and exact two-block polynomial factors

For each layer i, let Q_i(T)=prod_{v in L_i}(T-x_v), monic of degree n_i. As in A96's scalar Newton proof, polynomial invariance of block A_ij and its constant row sum b_ij produce a monic neighbor polynomial P_ij(X,Y) of total degree b_ij, whose value at X=x_v is the monic product of Y-x_w over the layer-j neighbors of v. This is obtained by Newton identities from the power sums through degree b_ij. Its complementary root product in the layer can be constructed likewise, since the total power sum over all of layer j is constant as a function of X.

If n_i>n_j, divide Q_j(Y) by P_ij(X,Y) monic in Y. The remainder has total degree <=n_j and vanishes coefficientwise at the n_i source nodes, hence is zero. Thus P_ij divides Q_j(Y) in C[X,Y]. Monicity and unique factorization imply it is a fixed product of some Y-x_w independent of X. By (3) the subset is nonempty and proper. But every layer-j vertex has positive reverse degree b_ji, contradiction. Interchanging i,j covers the other inequality. All layers therefore have a common size l. By (3), l>=2. Equation (2) now gives a common internal degree a and common cross degree b with 1<=b<=l-1.

For i!=j, divide Q_j(Y) by P_ij(X,Y) again. The remainder has total degree <=l. All positive Y-degree coefficients have X-degree <=l-1 and vanish at the l distinct source nodes; the constant coefficient is c_ij Q_i(X) for a scalar c_ij. Thus
```
Q_j(Y)-c_ij Q_i(X)=P_ij(X,Y) R_ij(X,Y).             (4)
```
Here R_ij is monic of degree l-b and total degree at most l-b. The constant c_ij is nonzero, because the preceding fixed-subset contradiction applies if it is zero. All coefficients and c_ij are real. Taking highest homogeneous terms gives
```
(P_ij)_b(X,Y)=prod_{alpha in S_ij}(Y-alpha X),
S_ij subset {alpha: alpha^l=c_ij}, |S_ij|=b.         (5)
```
The l possible slopes are distinct and nonzero. The coefficient p of X^b in P_ij is nonzero and constant. For every actual layer-j coordinate y, the polynomial P_ij(X,y)/p is monic in X of degree b and has exactly its b layer-i neighbors as roots, by undirectedness. It agrees with P_ji(y,X). Their difference, coefficientwise in X, has Y-degree at most b<l and vanishes at all l target coordinates; hence the identity holds in C[X,Y]. Taking top homogeneous terms yields
```
S_ji={alpha^(-1): alpha in S_ij},   c_ji=c_ij^(-1). (6)
```
For within-layer blocks, A96's scalar factorization of (Q_i(Y)-Q_i(X))/(Y-X) supplies an analogous slope set S_ii consisting of a nonzero-root-of-unity steps, more precisely a elements of {alpha:alpha^l=1, alpha!=1}, closed under inversion by undirectedness. For an empty internal block use the empty set; for a complete block use all l-1 nontrivial roots.

## 3. Every intermediate degree quotient has a prescribed rank-one form

For 1<=r<l, the scalar leading-coefficient vectors identify G_r/G_(r-1) with R^m. Denote the matrix induced by A on this quotient by B_r. Monic Newton recurrence and (5) imply
```
B_r(i,j)=sum_{alpha in S_ij} alpha^r.               (7)
```
This also holds within a layer and at r=0 for the degree counts. To justify (7), the coefficient of X^r of the polynomial representing the rth power sum is obtained by taking degree-r terms in the Newton recurrence; those terms are exactly the power sums of the slopes in the top homogeneous factor. The polynomial representative of degree <=r is unique since r<l. In particular (6) gives, with q=l-r,
```
B_q(i,j)=c_ij B_r(j,i)  (i!=j),
B_q(i,i)=B_r(i,i).                                 (8)
```

The exact dimensions from (1) are dim F_r=mr+1 for 0<=r<l, and F_l=R^(ml). Hence d=l, with distinct lambda_0,...,lambda_l. The common-leading line F_r/G_(r-1) is spanned by the all-one vector and has eigenvalue lambda_r. The remaining quotient G_r/F_r has eigenvalue lambda_(r+1), with multiplicity m-1.

Because A is symmetric, B_r is selfadjoint for a positive diagonal inner product on leading-coefficient vectors. Explicitly, in layer i use the monic degree-r polynomial p_(i,r) orthogonal to lower degrees under the uniform vertex sum on that layer. The vectors supported on individual layers with these evaluations are an orthogonal basis of G_r intersect G_(r-1)^perp; their squared norms h_i(r)>0 are the diagonal inner product weights. Thus the orthogonal spectral projection onto the all-one line is 1 pi_r^T, where pi_r(i)=h_i(r)/sum_j h_j(r)>0 and sum_i pi_r(i)=1. With Delta_r=lambda_r-lambda_(r+1)!=0,
```
B_r=lambda_(r+1) I + Delta_r 1 pi_r^T.              (9)
```
The crucial feature is that every offdiagonal entry is nonzero and has the same sign, regardless of the slopes.

## 4. Exclusion of l>=3

First suppose m=2. For r=1 and q=l-1, (8) and c_12 c_21=1 give equal diagonal entries and equal products of offdiagonal entries. The characteristic polynomials of B_1 and B_(l-1) agree. But (9) implies their eigenvalue sets are respectively {lambda_1,lambda_2} and {lambda_(l-1),lambda_l}. Since l>=3 these sets cannot agree with all the full-Q eigenvalues distinct. This is A96's paired-degree obstruction.

Now suppose m>=3. For any r in [1,l-1] with q=l-r different from r, substitute (9) into (8) for i!=j:
```
c_ij= D pi_q(j)/pi_r(i),  D=Delta_q/Delta_r.
```
Multiplying the formula for i,j and j,i and using (6) gives
```
D^2 rho_i rho_j=1  for all i!=j,
rho_i=pi_q(i)/pi_r(i)>0.                            (10)
```
With at least three indices, comparing pairs sharing an index forces all rho_i equal. The normalization of both pi vectors makes that common ratio 1. Therefore pi_q=pi_r and D=+1 or -1. If D=+1, the diagonal equality in (8) and (9) gives lambda_(q+1)=lambda_(r+1), impossible because q!=r. Consequently
```
Delta_(l-r)=-Delta_r  whenever l-r!=r,              (11)
```
and every c_ij is negative (the ratio pi_q(j)/pi_r(i) is positive). This sign conclusion for r=1 is available whenever l>=3.

If l is even (and >=4), apply (8) at r=l/2. Every offdiagonal entry of B_r has the same nonzero sign by (9), whereas c_ij<0 would give opposite signs. Contradiction.

If l is odd, every r=1,...,l-1 is distinct from its partner l-r. Summing (11) gives
```
lambda_1-lambda_l = sum_(r=1)^(l-1) Delta_r = 0,
```
contradicting distinct eigenvalues. Thus no l>=3 noncomplete graph survives for any m>=2. Notice that the proof does not assume the c_ij can be globally made into ratios of layer scales, an assumption that would be unjustified for three or more layers.

## 5. Exact l=2 endpoint

When l=2, (3) gives b=1 and internal degree a is 0 or 1. From (2), k=a+m-1 and lambda_1=k-m=a-1. Every cross block is a perfect matching of two vertices. Let d_i>0 be the difference of the two x-coordinates in layer i, with increasing-coordinate order. Each B_1(i,j) for i!=j is the slope of that matching, equal to epsilon_ij d_j/d_i with epsilon_ij=+1 for order-preserving or -1 for reversing. By (9), all epsilon_ij have a single sign epsilon. The internal leading entry is -a.

Conjugating B_1 by diag(d_i) gives the symmetric matrix
```
H=-a I+epsilon(J-I).
```
Since B_1 1=lambda_1 1, the vector (d_i) is a positive eigenvector of H. Its inner product with 1 is positive, so selfadjointness implies its eigenvalue equals the row-sum eigenvalue of H. Hence
```
a-1=-a+epsilon(m-1).                               (12)
```
For m>=2, a in {0,1}, epsilon in {+1,-1}, the only solutions are m=2,a=1,epsilon=+1 or m=2,a=0,epsilon=-1. The second graph is two disjoint edges and violates connectedness. The first is a four-cycle with two adjacent vertex pairs as layers. Conversely, choose equal coordinate gaps and matching orientation on its two layers, for instance x=-1,+1 in each. F_1 is exactly V_0 plus the two-dimensional 0-eigenspace, F_2 is the whole space, so C4 actually realizes the noncomplete endpoint. Its adjacency algebra is Schur closed because it is strongly regular; complete graphs are Schur closed as well.

This proves the stated classification.

## Evidence and remaining scope

The whole argument is analytic: Newton identities, monic polynomial division, Vandermonde roots, positive diagonal spectral quotients, and paired-grade cancellation. The Lean file `../sims/ParallelLayers27.lean` checks the integer indexing/additive reflection identity and binary endpoint classification (four declarations, standard axioms only); it does not purport to formalize real polynomial or graph bridges. The exact rational diagnostic `../sims/parallel_layers27.py` tests 8,712 small balanced-layer graph/embedding combinations (orders 4 through 10, selected matchings/complement matchings and empty/full internal blocks) using Gram-Schmidt and exact scalar action on each filtration grade; two cases pass, both C4. All local checks PASS.

A96's paired two-layer case and scalar factorization are credited. The arbitrary m>=3 rank-one quotient reflection and resulting global cancellation are the new proof. A possible next extension replaces the common leading line by a subspace W of layerwise scalar slopes, so that F_r/G_(r-1) is the span of r-fold coordinatewise products of W. Then the rank-one projection in (9) becomes a higher-rank projection; (10) is no longer automatic. This is an open direction, not a claimed closure of arbitrary line unions. General Liu Conjecture 1.2 remains open; no original count.
