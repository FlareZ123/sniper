# Weighted clique-partition initial form and a one-apex irreducibility theorem

Agent 48, 2026-12-01. Analytic companion to Samanta, *Kromatic Symmetric Functions and Cographs* (September 2026), Conjecture 9.2. Independent review and publication priority pending. No new original-problem count.

## 1. General weighted initial-form criterion

For any finite simple graph G on n vertices let i_k(G[S]) count independent k-sets of the induced graph, and let
[
J_G(z_1,ldots,z_\alpha)=\sum_{S\subseteq V(G)}\prod_{k=1}^\alpha z_k^{i_k(G[S])}.
]
Put z_1=x-1 and z_k=1+w_k for k>=2, with weight x=1 and weight w_k=k. The complete lowest-weight form has weight n and is
[
M_G(x,w_2,\ldots,w_\alpha)=
\sum_{\mathcal A}(-1)^{|U(\mathcal A)|}x^{n-|U(\mathcal A)|}\prod_{T\in\mathcal A}w_{|T|},
]
where the sum is over families of pairwise disjoint independent sets T of size at least 2, U their union (including the empty family). Equivalently this is the signed clique-partition polynomial of the complement graph, with singleton blocks weighted by x.

Proof: expand each (1+w_k) once for every independent k-set contained in S. The term associated to a family A of distinct nontrivial independent sets, not necessarily disjoint, sums over all S containing U to
[
(x-1)^{|U|}x^{n-|U|}\prod_{T\in\mathcal A}w_{|T|}.
]
Its least weight is n-|U|+sum |T| >= n, with equality precisely for disjoint families. Its lowest coefficient then has sign (-1)^|U|. The coefficient of x^n is one, so the weight is exactly n.

**Criterion.** If M_G is irreducible over a field K of characteristic zero, then J_G is irreducible over K. In particular absolute irreducibility of M_G implies that of J_G.

Indeed J_G(0,z_2,...)=1, and its coefficient of z_1^n is the single monomial prod_{k>=2}z_k^{i_k(G)}. In any nonconstant factorization J_G=AB, each factor has positive z_1-degree, since a z_1-independent factor must divide 1. Their leading z_1 coefficients multiply to a monomial and are themselves monomials times nonzero constants. Thus specialization z_2=...=1 preserves both z_1-degrees d_A,d_B>0. Since the specialized product is (1+z_1)^n, the specialized factors are nonzero constants times (1+z_1)^{d_A}, (1+z_1)^{d_B}. After translating z_1=x-1, their lowest weights are at most d_A,d_B. Multiplicativity of initial forms and d_A+d_B=n force equality in both inequalities. Hence both initial forms are nonconstant and factor M_G, a contradiction.

## 2. General triangle-free-base apex criterion

Let H_0 be a triangle-free graph on N>=2 vertices with at least one edge. Let H be its join with an independent set of s>=1 new vertices; put G=overline H. Let
[
A_0(x,y)=\sum_{k=0}^\nu m_k x^{N-2k}y^k
]
be the matching generating polynomial, where m_k counts k-edge matchings and nu is the maximum matching size. With y=w_2,z=w_3, the initial form of J_G is
[
M_s=\sum_{i,j\ge0,\ i+j\le s}\binom{s}{i,j,s-i-j}x^{s-i-j}y^i(-z)^j\partial_x^i\partial_y^j A_0.
]
Every nonsingleton clique of H is either an edge of H_0, an apex-base edge, or an apex-base triangle containing an edge of H_0. Choose a matching of H_0; i of its unmatched vertices and j of its edges are designated and injected into distinct apex vertices to form the apex-base edges and triangles, respectively. All other apex vertices are singletons. The derivatives and multinomial give precisely these choices. Triangles alone contribute negative sign. This proves the formula for all s, including s beyond the theorem below.

For s=1 it becomes
[
M_1=x A_0+y\partial_x A_0-z\partial_y A_0.
]

**Theorem A (one-apex criterion).** Suppose the matching deficiency epsilon=N-2nu is at most 1, the univariate polynomial P(t)=A_0(1,t) has simple roots, and P'(-1/N) is nonzero. Then J_G is absolutely irreducible.

Proof over C[x,y]: write C_0=xA_0+yA_{0,x}, D_0=A_{0,y}. The latter is not zero. Every non-x irreducible factor of A_0 is a factor x^2+lambda y with nonzero lambda, occurs once by the simple-root assumption, and does not divide A_{0,y}. (P(0)=1 and its leading coefficient is nonzero.) Euler's weighted homogeneity gives
[
xC_0=(x^2+Ny)A_0-2y^2D_0.
]
Thus any common irreducible factor of C_0,D_0 other than x must divide x^2+Ny. This is irreducible, linear in y, and cannot divide D_0 because D_0(1,-1/N)=P'(-1/N) !=0. The remaining factor x is impossible: if epsilon=0, D_0(0,y)=nu*m_nu*y^(nu-1) !=0; if epsilon=1, C_0(0,y)=m_nu*y^(nu+1) !=0. Consequently gcd(C_0,D_0)=1. The primitive linear polynomial C_0-zD_0 is irreducible by Gauss's lemma. Apply Section 1.

## 3. Infinite cograph subclass, without a density hypothesis

**Theorem B.** Let H_0 be the disjoint union of nonempty complete-bipartite graphs K_(a_i,b_i) (1<=a_i<=b_i) and c isolated vertices. Assume
- c+sum_i(b_i-a_i)<=1;
- the balanced blocks K_(a,a) have pairwise distinct sizes a.

There is at least one nonempty bipartite block. Then J_(overline(H_0 join K1)) is absolutely irreducible. This includes arbitrarily many balanced blocks of distinct sizes, optionally one isolate or one block with imbalance one. There is NO upper bound on the largest block relative to the other blocks.

The complement is the disconnected cograph K1 disjoint union C, with C the join of all K_(a_i) disjoint union K_(b_i) and the clique K_c (omit when c=0). Its independence number is 3. Many of these examples are outside the previous one-isolate 2K2-free and maximum-set-density hypotheses.

**Simple roots.** The number of k-matchings in a K_(a,b) is binom(a,k)binom(b,k)k!. Let P_(a,b)(t) be their generating polynomial. Its reciprocal transform satisfies
[
X^aP_{a,b}(-1/X)=(-1)^a a!L_a^{(b-a)}(X),
]
where L denotes the generalized Laguerre polynomial. By Schur's irreducibility theorems for parameters 0 and 1 (1929 and 1931; see [Laishram and Shorey, *Extensions of Schur's irreducibility results*, arXiv:1306.0754](https://arxiv.org/abs/1306.0754)), each P_(a,b) here is irreducible over Q and separable. Distinct a give different degrees. A balanced and an unbalanced block of the same smaller size a give different polynomials (constant coefficient 1, linear coefficients a^2 vs a(a+1)). Therefore all block polynomials are pairwise coprime. Their product P has simple roots.

**Arithmetic nonvanishing.** Write d_i=b_i-a_i in {0,1}, nu=sum a_i, epsilon=c+sum d_i, N=2nu+epsilon. For each block define
[
S_i(X)=\sum_{j=0}^{a_i}\binom{a_i}{j}\frac{d_i!}{(d_i+j)!}X^j.
]
Reversing the matching coefficients gives
[
P_{a_i,b_i}(t)=a_i!\binom{b_i}{a_i}\,t^{a_i}S_i(1/t).
]
At t=-1/N,
[
\frac{t P'(t)}{P(t)}=\nu-\sum_i\frac{(-N)S_i'(-N)}{S_i(-N)}.
]

All computations below take place in the rational localization Z_(p), using integer p-adic valuations, not a limiting argument.

If epsilon=0, every d_i=0. Take p=2 and e=v_2(N)>=1. For j>=1,
v_2(N^j/j!)>=ej-(j-1)>=e. Thus S_i(-N) is 1 mod 2^e, and (-N)S_i'(-N) is 0 mod 2^e. All denominators are units. But v_2(nu)=e-1, so the displayed logarithmic derivative is nonzero.

If epsilon=1, N is odd and >=3. Take any prime p dividing N, so p>=3, e=v_p(N)>=1. For d_i=0 the same bound applies; for d_i=1, v_p((j+1)!)<=j/2 and hence v_p(N^j/(j+1)!)>=1 for j>=1 (indeed >=e). Again S_i(-N)=1 mod p and (-N)S_i'(-N)=0 mod p. Since 2nu=N-1, nu is nonzero mod p, so the logarithmic derivative is nonzero.

In both cases P(-1/N) is nonzero (each S_i is a unit) and P'(-1/N) is nonzero. Matching deficiency is epsilon<=1, and simple roots were proved above. Theorem A proves the claim.

For example K1 disjoint union ((K2 disjoint union K2) join (K100 disjoint union K100)) is covered. The base has an induced 2K2 with I(-1)=1 and its maximum-independent-set density increases on deleting the small block: 10000/201 > 10004/205 for the padded graph. Thus neither the earlier 2K2-free isolate criterion nor the strict density criterion alone accounts for this example.

## 4. Independent exact checks and remaining obstruction

[Replay](../sims/check-weighted-apex-agent48.py) verifies the complete lowest-weight expansion directly for every labelled triangle-free base through order four and s=1,2, plus 50 seeded bipartite bases (150 exact jets total), and 1,000 exact integer nonvanishing evaluations in the block family. The analytic proofs, not these tests, establish the infinite claims.

The general weighted initial form gives a new route for arbitrary cographs. It is not automatically irreducible: repeated matching roots cause common factors in the s=1 local form, and matching deficiency at least 2 forces a common factor x. Thus this argument does not resolve every alpha=3 cograph, and it does not claim either unrestricted original conjecture. The s-apex derivative formula remains valid regardless of these obstructions. 
