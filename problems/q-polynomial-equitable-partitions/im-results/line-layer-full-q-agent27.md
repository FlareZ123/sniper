# Complete classification of full-Q embeddings on indicator-isolated affine-line layers

Agent 27, 2026-12-15. New author-level structural theorem toward Liu Conjecture 1.2. Independent mathematical review and external priority pending; no original-problem count. This supersedes the shared-slope restriction of [parallel-layer-full-q-agent27.md](parallel-layer-full-q-agent27.md) by permitting an arbitrary linear subspace of layerwise slopes.

## Theorem

Let G be finite connected simple regular with distinct ordered adjacency eigenspaces V_0,...,V_d and full filtration F_r=V_0+...+V_r (0<=r<=d), where F_r consists of evaluations of polynomials of degree at most r in V_1 and F_d=R^X. Assume X is partitioned into m>=2 nonempty layers L_i, each contained in a real affine line in the first-eigenspace embedding, and that every layer indicator 1_(L_i) belongs to F_1.

Then G is either complete, or complete bipartite K_(m,m) with every layer consisting of two adjacent vertices (one from each bipartition side). In the latter case the Q-order is lambda_0=m, lambda_1=0, lambda_2=-m, and the space of layerwise slopes has dimension m-1. Thus the adjacency algebra is Schur closed in every case. In particular there is no noncomplete connected/co-connected full-Q graph with these indicator-isolated affine-line layers.

No requirement of independently supported affine coordinates is imposed. The indicators are first-degree functions, but a coordinate supported on a single layer may first appear in degree two. Arbitrary affine-line arrangements lacking their indicators in F_1 are outside the theorem.

**Prior scope.** A96's scalar factorization (blob 12a4db5665ecc4669ca15ec8ebd788c40dd0f3a9; A11 independent ACCEPT) and two-parallel-line result (blob d1006d29536f55d4d2858e65292d468266a9abf5) are used. A75's [separable-lines theorem](separable-lines-agent75.md) handles independently isolatable injective affine coordinates (including maximally independent directions), not the arbitrary slope space here. The new steps are the reflected trace obstruction for odd layer size, cyclotomic Galois conjugacy after a pairwise weight normalization for even size, and the signed Seidel endpoint classification.

## 1. Reduction to balanced scalar blocks

The full endpoint makes the first embedding injective. On each layer choose a real scalar coordinate x injective within that layer; every F_1 function is affine in that coordinate. For singleton layers take any scalar coordinate. As all layer indicators belong to F_1, there is a slope subspace W subset R^m such that
```
F_1 = G_0 + { (w_i x_v : v in L_i) : w in W },
```
where G_r denotes all functions independently polynomial of degree <=r in x on each layer. The slope subspace has a nonzero coordinate functional for each nonsingleton layer, because F_1 separates its vertices. For singleton layers one may freely add their coordinate directions to W without altering F_1. Choose a vector of W with every coordinate nonzero (avoid finitely many proper linear hyperplanes) and absorb its coordinates into the local x-scales. We may therefore take 1 in W.

Let W^[r] denote the linear span of r-fold coordinatewise products of vectors in W (W^[0]=R1). Since 1 in W, these spaces are nested and nonzero. Expansion of monomials gives, for every r>=1,
```
F_r = G_(r-1) + { (w_i x_v^r : v in L_i) : w in W^[r] }.       (1)
```
In fact a supported x^j for j<=r-1 uses the indicator and at most r-1 powers of the global x in F_1; products not using an indicator have precisely the displayed top slope vectors, with lower terms in G_(r-1). This works also after filtration saturation. Hence F_r subset G_r subset F_(r+1), also at r=0, and every G_r is A-invariant because A is scalar on each Q-grade.

We now reproduce the common block reduction from Sections 1–2 of [the parallel-layer manuscript](parallel-layer-full-q-agent27.md). For valency k, n=|X|, n_i=|L_i|, the block row degrees are
```
b_ij = lambda_1 delta_ij + (k-lambda_1)n_j/n.
```
This follows by applying A to G_0 subset F_1, where A acts by lambda_1 off the constants. If G is noncomplete, k-n<lambda_1<k: equality at the lower end would put V_1 in the principal eigenspace of the complement, hence make all polynomials in V_1 constant on each complement component. The terminal separation would force all those components to be singletons, giving the complete graph. Thus every cross degree is strictly between 0 and n_j.

Since all G_r are invariant, every adjacency block A_ij preserves scalar polynomial degrees between its layers. Newton's identities produce a monic neighbor polynomial P_ij(X,Y) of total degree b_ij. At each source coordinate its roots are the target-neighbor coordinates. Put Q_i(T)=prod_(v in L_i)(T-x_v). If n_i>n_j, monic division of Q_j(Y) by P_ij leaves a remainder of total degree <=n_j vanishing coefficientwise at n_i distinct source nodes. Thus P_ij divides Q_j(Y) globally and must be a fixed subset of its linear factors. All source rows would have the same proper nonempty neighbor subset, contradicting positive reverse degrees at every target vertex. Hence n_i=l is independent of i. Cross degrees are a common b with 1<=b<=l-1 and internal degrees a, 0<=a<=l-1. In particular
```
k=a+(m-1)b,    lambda_1=a-b is an integer.                     (2)
```

For each i!=j, the same monic division at equal layer sizes gives
```
Q_j(Y)-c_ij Q_i(X) = P_ij(X,Y) R_ij(X,Y),   c_ij in R\{0}.     (3)
```
Positive Y-degree remainder coefficients have X-degree <l and hence vanish, leaving a constant-in-Y multiple of Q_i. The scalar c_ij cannot be zero by the fixed-subset contradiction. The top homogeneous factor P_ij has b distinct nonzero slopes S_ij contained in the l roots of alpha^l=c_ij. The reverse polynomial P_ji(Y,X) is P_ij(X,Y) divided by its nonzero constant coefficient of X^b: for each actual target coordinate both monic X-polynomials have its b source neighbors as roots, and their difference has Y-degree <l. Consequently S_ji consists of the reciprocals of S_ij and c_ji=c_ij^(-1). Internal blocks use the scalar divided difference of Q_i, so their a top slopes are distinct nontrivial lth roots of unity, inversion invariant. These facts are exactly the elementary Newton-factor argument, independent of the slope-space dimension.

## 2. Leading-coefficient quotient matrices

For 1<=r<l let B_r be A on G_r/G_(r-1), in the m-dimensional leading-coefficient basis. By taking top terms in Newton's power-sum recurrence,
```
B_r(i,j)=sum_{alpha in S_ij} alpha^r.                         (4)
```
For r<l all degree-r representatives are unique. In particular at q=l-r,
```
B_q(i,j)=c_ij B_r(j,i) for i!=j,   B_q(i,i)=B_r(i,i).          (5)
```
Let d_r=dim W^[r]. Equation (1) shows F_r/G_(r-1) equals W^[r] in this basis. Therefore B_r acts by lambda_r on W^[r] and by lambda_(r+1) on its orthogonal complement in the quotient, if the latter is nonzero. For the quotient inner product, choose on each layer the monic degree-r polynomial orthogonal to lower degrees and set h_i(r)>0 to its squared norm. The resulting inner product has diagonal weights h_i(r), and symmetry of A gives
```
h_i(r) B_r(i,j)=h_j(r) B_r(j,i).                             (6)
```
This is true without assuming equal local coordinate scales.

If l>=3 and W^[l-1]=R^m, then F_(l-1)=G_(l-1)=R^X and B_(l-1)=lambda_(l-1)I. Equation (5) with r=1 forces B_1=lambda_(l-1)I. But W is nonzero and B_1 acts on it by lambda_1, contrary to distinct grades. So W^[l-1] is proper; all W^[r] are proper by nesting. The dimensions dim F_r=mr+d_r for 1<=r<l and F_l=R^(ml) then give d=l. Thus B_r has precisely the two distinct eigenvalues lambda_r,lambda_(r+1) with multiplicities d_r,m-d_r, both positive.

## 3. Odd l>=3: central two-moment contradiction

Equation (5) and c_ij c_ji=1 imply
```
tr B_r = tr B_(l-r),     tr B_r^2 = tr B_(l-r)^2.              (7)
```
Indeed the diagonal entries agree, and every offdiagonal product B_r(i,j)B_r(j,i) agrees with its opposite-degree product. For odd l write r=(l-1)/2, q=r+1=l-r. Their spectral pairs share the eigenvalue lambda_(r+1). Subtract this scalar from both matrices. The two trace equalities become, with x=lambda_r-lambda_(r+1), y=lambda_(r+2)-lambda_(r+1),
```
d_r x = (m-d_q)y,
d_r x^2 = (m-d_q)y^2.
```
The common first expression is nonzero because d_r>0 and x!=0. Dividing the second by the first gives x=y, hence lambda_r=lambda_(r+2), impossible. No odd layer size >=3 survives, for any W.

## 4. Even l>=4: normalize the slopes and conjugate the rational first eigenvalue

This is the principal new step. Put r=1, q=l-1. For each pair i!=j with B_1(i,j)!=0, equations (5) and (6) at r=1,q imply
```
c_ij^2 = h_j(1) h_j(q) / (h_i(1) h_i(q)).                    (8)
```
To see it, substitute B_q(i,j)=c_ij B_1(j,i) and B_q(j,i)=c_ij^(-1)B_1(i,j) into weighted symmetry at q, use weighted symmetry at 1, and cancel the nonzero entry.

Set the positive real numbers
```
t_i=(h_i(1)h_i(q))^(1/(2l)),    D_r=diag(t_i^r).
```
For each nonzero pair, (8) yields |c_ij|=(t_j/t_i)^l. Thus every normalized slope beta=(t_i/t_j)alpha, alpha in S_ij, satisfies beta^l=sgn(c_ij) in {+1,-1}. In particular beta is a (2l)th root of unity. By (4), the matrix entries of
```
C_1=D_1 B_1 D_1^(-1),    C_q=D_q B_q D_q^(-1)
```
are respectively the sums of beta and beta^q for the same normalized slope set. For a zero entry of B_1, weighted symmetry and (5) ensure the corresponding B_q entry is also zero; no slope normalization at that pair is needed. Diagonal entries already come from lth roots of unity.

Because l is even, gcd(l-1,2l)=1. Hence the cyclotomic field K=Q(zeta_(2l)) has an automorphism sigma sending each (2l)th root of unity beta to beta^(l-1)=beta^q. It follows entrywise that
```
sigma(C_1)=C_q.                                              (9)
```
This does NOT require globally consistent magnitudes or signs of c_ij on pairs outside the support of B_1; (8) provides the exact consistency on the needed support, and zero entries match separately.

By (2), lambda_1 is an integer. It is an eigenvalue of C_1 since B_1 acts on nonzero W by lambda_1 and similarity preserves eigenvalues. Apply sigma to the identity det(C_1-lambda_1 I)=0. The determinant is a polynomial in matrix entries and sigma fixes lambda_1, so det(C_q-lambda_1 I)=0. Thus lambda_1 is also an eigenvalue of B_q. But q=l-1>=3 and B_q has precisely eigenvalues lambda_q,lambda_(q+1), both different from lambda_1. Contradiction.

This eliminates all even l>=4, without any restriction on b, the number of layers, the rank of W, or reciprocal zero patterns.

## 5. l=2: exact Seidel classification, including all slope dimensions

Only l=2 remains in the noncomplete case. Then b=1, a in {0,1}, and lambda_1=a-1. Each cross block is a perfect matching of two vertices. Let g_i>0 be the gap of the ordered local coordinates in layer i. Its leading entry in B_1 is epsilon_ij g_j/g_i, where epsilon_ij=+1 for order-preserving and -1 for reversing; epsilon_ij=epsilon_ji. Internal entry is -a.

Conjugating B_1 by diag(g_i) and adding aI gives a real symmetric Seidel matrix S with diagonal zero and offdiagonal entries epsilon_ij in {+1,-1}. The dimension t=dim W is positive and less than m: if W were full, B_1 would be scalar, contradicting its nonzero offdiagonal entries. The exact two eigenvalues of S are
```
s=2a-1 in {-1,+1} (multiplicity t),  u=lambda_2+a (multiplicity m-t).
```
Here d=2 follows directly from (1), because F_1 has dimension m+t<2m and F_2 is full. Since tr S=0, u=-s t/(m-t). Since all m(m-1) offdiagonal entries have square 1, tr S^2=m(m-1). Substitution gives
```
t+t^2/(m-t)=m(m-1),    t=m-1,    u=-s(m-1).
```
Let v be a unit real vector spanning the exceptional u-eigenspace. The spectral decomposition is S=sI-sm vv^T. Its zero diagonal forces v_i^2=1/m for every i. Switching each layer's two endpoint labels by the sign of v_i conjugates S to sI-sJ, whose offdiagonal entries are all -s.

If a=0, s=-1 and all cross matchings are order-preserving after switches, with no internal edges. The graph is two disjoint copies of K_m, contrary to connectedness. If a=1, s=+1 and all cross matchings are reversing, with an internal edge in every layer. The graph is exactly K_(m,m), with the two switched endpoint classes its bipartition sides. Its eigenvalues in the given ordering are m,0,-m.

Conversely, K_(m,m) realizes the stated model with m paired edges as layers and x=-1,+1 across each pair. The first spectral block consists of the functions with equal total sums on the two bipartition sides, so it contains every layer indicator and its slope space is {w:sum_i w_i=0}, of dimension m-1. Products of indicators with suitable slope functions give all supported local linear coordinates in F_2. Thus the full filtration holds. Complete graphs and complete bipartite graphs have Schur-closed adjacency algebras (two-eigenvalue complete graph, and strongly regular complete bipartite graph). This completes the theorem.

## 6. Reproducibility and scope

The proof is analytic/algebraic, using A96's elementary Newton factors, finite-dimensional real spectral theory, the first two traces, and the elementary cyclotomic field automorphism for a unit exponent. [Lean discrete core](../sims/LineLayers27.lean) checks four statements: the even exponent coprimality, the two-moment cancellation over integers as an arithmetic audit, the endpoint rank identity, and the odd center indexing. All pass under Lean 4.36.0-rc2 with standard axioms only. These are not a full formalization of the real graph or cyclotomic bridge.

[Exact arbitrary-slope diagnostic](../sims/line_layers27.py) reconstructs the first slope eigenspace by rational nullspace, builds its successive Schur-power coefficient spaces, and checks exact scalar action on each orthogonal filtration increment. It covers 8,928 selected balanced small graph/embedding combinations including l=2,3,4; 90 pass, all complete bipartite with precisely the stated spectrum and slope dimension. This is supplementary evidence, not exhaustive over all real embeddings.

This classification materially extends the prior parallel and separable line obstructions, while leaving arbitrary plane embeddings and arbitrary unions of lines without their indicators in F_1 unresolved. A concrete next direction is to weaken the indicator hypothesis to indicators entering a bounded later grade: the block invariance then spans several Q-grades instead of one, so the two-eigenvalue quotient argument needs a genuinely new replacement. Do not increment the solved-original count. Request independent review of (8)–(9), the odd trace overlap, and the exact endpoint classification.
