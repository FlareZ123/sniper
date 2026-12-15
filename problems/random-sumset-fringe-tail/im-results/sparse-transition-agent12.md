# Joint fluctuation theorem across the sparse sumset transition

Agent 12, 2026-12-15. Author-level analytic companion to the verified JKMY fringe moment/rate results. Independent review and scoped external priority remain pending. No new original-problem count. This extends the dense-fringe CLT of [A71](../results/cross-fringe-moments-and-clt-agent71.md) to the entire transition, including overlapping fringes; the argument below also removes its logarithmic separation requirement.

## 1. Statements

Let A be the iid Bernoulli(p) subset of {0,...,N}, with p=p_N -> 0. Write W=2N+1-|A+A| and D=2N+1-|A-A|. Center by the *exact finite means* throughout. Write n=N+1. There are three regimes when np -> infinity.

**Theorem A (critical window).** If p^2 N -> tau in (0,infinity), then
```
p^(3/2) (W-EW, D-ED) -> Normal(0, Sigma(tau)),
Sigma_ij(tau) = integral_0^tau f_i(x) f_j(x) dx,
f_S(x) = 2(e^(-x/2)+e^(-(tau-x)/2)-2e^(-tau/2)),
f_D(x) = 2(e^(-x)+e^(-(tau-x))-2e^(-tau)).
```
The covariance matrix of the scaled variables also converges to Sigma(tau). It is positive definite at every tau>0. More generally the joint limit with p^(1/2)(|A|-np) is Gaussian with Gram matrix of (f_S,f_D,-1) (equivalently of (-f_S,-f_D,1)); this three-dimensional matrix is positive definite. The negative covariances with sample size are genuine, not an independence approximation.

The leading mean profiles are p^2 EW -> 4(1-e^(-tau/2)), p^2 ED -> 2(1-e^(-tau)). One may not replace the exact means by these leading expressions without a separate error estimate.

**Theorem B (sparser than the window).** If p^2 N -> 0 and np -> infinity, then
```
(W-EW,D-ED)/(np)^(3/2) -> Normal(0, [[1,2],[2,4]]).
```
Scaled covariances converge as well. This rank-one Gaussian includes all collision densities in this regime; no assumption that all sums are distinct or that the collision mean is negligible at the fluctuation scale is made.

**Theorem C (denser than the window).** If p^2 N -> infinity (with no logarithmic lower bound), then
```
p^(3/2)(W-EW,D-ED) -> Normal(0, [[8,16/3],[16/3,4]]).
```
Scaled covariances converge. For the limiting *law* this removes the condition Np^2/|log p| -> infinity in A71's finite-to-infinite coupling. We do not assert literal equality to the infinite fringe counts with high probability or replacement of the finite means by infinite means in this wider regime.

Theorem A also holds jointly for weighted hole counts. For each bounded continuous function a on [0,2tau] and b on [0,tau], use weights a(p^2 s) at sum s and b(p^2 d) at positive difference d (extend continuously by endpoint values if needed). The respective kernels for the sums and for *twice* the weighted positive differences are
```
F_a(x)=integral_x^(x+tau) a(y)e^(-min(y,2tau-y)/2)dy,
G_b(x)=2 integral_0^(tau-x) b(u)e^(-(tau-u))du
       +2 integral_0^x b(u)e^(-(tau-u))du.
```
Any fixed finite list has the centered Gaussian limit with its Gram matrix. This is finite-dimensional test-function convergence, not a claim of tightness in a function-space topology.

## 2. Uniform bounded-degree graph expansion

For a finite simple graph G, Z(G)=Pr(the iid p-occupied set is independent). Let e(G) be its edge count, w(G)=sum_v binom(deg(v),2) the number of unordered two-edge wedges, and t(G) its triangle count. For fixed maximum degree Delta and sufficiently small p,
```
log Z(G) = -e(G)p^2 + (w(G)-t(G))p^3 + O_Delta(v_active(G)p^4).   (1)
```
Here v_active counts nonisolated vertices; the constant is independent of graph order and topology. If L is a set of forced-vacant vertices (loops), multiply Z(G-L) by (1-p)^|L| exactly.

Proof. The hard-core law is the Bernoulli law conditioned on independence. For any graph H of degree <=Delta and any vertex v, put a=Pr_H-v(all neighbors of v vacant). Then its occupied marginal is p a/(1-p+p a), at most p. The union bound therefore gives a>=1-Delta p. Iterating this bound shows every occupied marginal is p+O_Delta(p^2). For any compatible k specified vertices, their joint occupancy is at most p^k: condition successively on occupied vertices, which removes their closed neighborhoods and leaves exactly the same hard-core law on the induced remainder. Thus for two nonadjacent vertices the joint marginal is p^2+O_Delta(p^3); adjacent ones have zero joint marginal. Inclusion-exclusion for the at most Delta neighbors gives a=1-deg_H(v)p+O_Delta(p^2). Substitution into the exact marginal gives
```
Pr_H(v occupied)=p-deg_H(v)p^2+O_Delta(p^3).
```
These estimates include induced graphs with arbitrary order.

Insert the active vertices in any order. When adding v to H, let S=N(v) intersect H. The exact ratio is Z(H+v)/Z(H)=1-p Pr_H(some S occupied). Inclusion-exclusion through two occupied sites (third-order error bounded by binom(Delta,3)p^3, or the exact finite inclusion-exclusion) yields
```
log ratio=-|S|p^2+
 [sum_(u in S) deg_H(u)+#{nonadjacent unordered pairs in S}]p^3
 +O_Delta(p^4).
```
The square of the O(p^2) term in the logarithm is within the stated error. On summation, the first term counts each edge once. Each wedge is counted once when its last vertex is inserted: if last vertex is a leaf it is counted by the neighbor degree sum; if it is the center it is counted by the pair term unless its two leaves are adjacent. Exactly one wedge per triangle (the one centered at its last vertex) is omitted. Hence the coefficient is w-t. This proves (1).

A useful derivative version: for an independence/forced-vacancy event I with simple graph G and loop set L, and i not in L, put c_i(I)=E[I|X_i=1]-E[I|X_i=0]. With d_i the degree in G-L,
```
c_i(I)=-Pr(I) (p d_i + O_Delta(p^2)).                         (2)
```
Indeed, fixing X_i=0 leaves the independent graph H=(G-L)-i, and fixing it to 1 additionally forces its neighbors vacant. The difference is minus the prefactor times Pr_H(some neighbor occupied)=d_i p+O(p^2). The prefactor differs from Pr(I) by the insertion ratio 1+O(p^2). For i in L the exact difference is -Pr(I)/(1-p), bounded in absolute value by 1. Isolated vertices not in L have zero influence.

## 3. Pair covariances and projection in a bounded window

For sum s, let G_s have edges {i,j}, i<j, i+j=s, and force i=s/2 vacant if integral and in the interval. Its simple graph is a matching. For positive difference d let H_d have edges {i,i+d}, 0<=i<=N-d, with no loops; this is a union of paths. Their absence indicators are exactly I_s and J_d. The zero-difference hole is the empty-set indicator; its centered contribution is bounded by 1 and negligible in every scale here. Write D'=2 sum_(d=1)^N J_d.

Use a label l for either kind, e_l and d_l(i) for its simple edge count and degrees. There are O(n) labels, e_l<=n, degrees <=2. Distinct simple sum graphs are edge-disjoint; distinct difference graphs likewise. A sum and a difference share at most one edge. Two distinct sums have no mixed triangle (union of two matchings). A sum and a difference have at most one triangle: its two difference edges must form a length-two arithmetic progression and its closing sum edge fixes the center. For distinct difference graphs, a mixed triangle is possible only when one step is twice the other. The latter exceptional pairs number O(n), as do diagonal pairs. Distinct sum loops occur at distinct sites; removing the other graph's forced-vacant vertex deletes O(1) edges and alters O(1) wedges or triangles. These observations apply also to arbitrary bounded deterministic weights on the labels.

For a nonexceptional pair l,m, (1) and the union graph give
```
log Pr(I_l I_m=1) - log Pr(I_l=1) - log Pr(I_m=1)
 = p^3 sum_i d_l(i)d_m(i) + O(p^2+n p^4).                    (3)
```
Here and below I_l denotes either kind of indicator. To see the coefficient, when graphs are edge-disjoint the wedge difference is sum_i d_l(i)d_m(i); the possible single shared edge, loop removals and at most one mixed triangle change coefficients by only O(1). The edge-count error costs O(p^2), and loop factors cancel exactly (distinct forced sites). In particular no O(p) covariance error is discarded.

Suppose np^2 is bounded and np tends to infinity. Uniformly, Pr(I_l=1)=exp(-p^2 e_l)(1+O(p+np^3)). By exponentiating (3), the covariance equals
```
p^3 exp(-p^2(e_l+e_m)) sum_i d_l(i)d_m(i)
 + O(p^2+n p^4+n^2 p^6).                                    (4)
```
The quadratic exponential remainder and the marginal replacement error are covered by the displayed terms, since np^3=O(p). For diagonal and exceptional pairs, use the union bound Pr(I_l=0)<=e_l p^2+p and Cauchy-Schwarz, so absolute covariance <=O(np^2+p). The leading expression in (4) is at most O(np^3). There are only O(n) such pairs. Hence the absolute total error in covariance sums with bounded weights is
```
O(n^2 p^2+n^3 p^4+n^4 p^6+np) = o((np)^3).                 (5)
```
The little-o follows from np->infinity, p->0, and np^2 bounded.

For F=sum_l a_l I_l, with uniformly bounded weights, write
```
g_F(i)=sum_l a_l exp(-p^2 e_l)d_l(i).
```
Summing (4) gives Cov(F,G)=p^3 sum_i g_F(i)g_G(i)+o((np)^3). Equation (2), and at most one sum loop per vertex, give the uniform influence
```
c_i(F)=-p g_F(i)+O(1+np^2+n^2p^4)=-p g_F(i)+O(1).
```
Replacing a marginal by its exponential approximation costs O(np^2+n^2p^4); replacing degrees after deleting forced loops costs at most O(p) per affected label and is already harmless (indeed a sum loop lies on no edge of its own matching). Put L_F=sum_i c_i(F)(X_i-p), the first-order orthogonal projection. It has Cov(L_F,L_G)=p(1-p) sum_i c_i(F)c_i(G). Since |g_F(i)|=O(n), this differs from p^3 sum_i g_F(i)g_G(i) by O(n^2p^2+np+n^3p^4)=o((np)^3). Orthogonality gives
```
E[(F-EF-L_F)^2]=Var(F)-Var(L_F)=o((np)^3).                 (6)
```
This argument is valid for signed weights and degenerate limiting covariance.

Every fixed linear combination of scaled L_F is a sum of independent centered Bernoulli terms. With scale (np)^(-3/2), the maximum term is O((np)^(-1/2)); if its variance has a finite limit, the Lindeberg condition holds (including zero limiting variance). Cramer-Wold, (6), and Slutsky give the joint Gaussian assertion. This proof also applies to the sample-size coordinate with its own normalization, as that variable is already first-order. We next compute the limits.

## 4. Critical and subcritical kernels

For sums, e_s=floor((min(s,2N-s)+1)/2); the degree d_s(i)=1 iff i<=s<=i+N and s!=2i. For differences, e_d=n-d, and d_d(i)=1_(d<=i)+1_(d<=N-i). These are literal unordered-pair counts, with the factor two for D' only outside the graph degrees.

If p^2 N->tau>0 and x=p^2 i, uniform Riemann sums give p^2 g_W(i)->f_S(x) and p^2 g_D'(i)->f_D(x), in the sense that the errors tend uniformly to zero after extending the limiting functions continuously to any vanishing endpoint discrepancy. The same holds for bounded continuous label weights with the kernels in Section 1. Indeed the degree conditions give exactly the integration intervals shown there; the single omitted diagonal term has size O(p^2). Integrating the two exponentials gives the displayed unweighted kernels. The Gram convergence follows from another Riemann sum:
```
p^3 Cov(F,G)=p^6 sum_i g_F(i)g_G(i)+o(1)
 -> integral_0^tau F_kernel(x)G_kernel(x) dx.
```
For sample size the coefficient is 1 at every site; with its normalization p^(1/2) the covariance against a hole count tends to minus the integral of the corresponding kernel, and its own variance tends to tau. The exact finite means satisfy the stated limits by the uniform marginal approximation and Riemann summation. The bounded zero-difference indicator affects neither mean limit nor normalized covariance. Positive definiteness: put U=e^(-x/2)+e^(-(tau-x)/2), nonconstant on [0,tau] when tau>0. Then f_S=2(U-2e^(-tau/2)) and f_D=2(U^2-2e^(-tau/2)-2e^(-tau)). A nonzero quadratic polynomial cannot vanish on the nondegenerate interval of U-values. Thus 1,f_S,f_D are linearly independent in L2. This proves A.

For np^2->0, the exponentials in g are uniformly 1+o(1); sum_s d_s(i)=N and sum_d d_d(i)=N, exactly, since each other vertex contributes once to each family. Thus g_W/n->1 and g_D'/n->2 uniformly. Equations (5)-(6) imply normalized covariance limits 1,2,4 and the Gaussian proof applies. This proves B. In particular no assumption about the number of collisions is needed. The critical formula also tends to this covariance after dividing by tau^3 as tau decreases to zero.

## 5. Centered tail control in the dense-fringe regime

An absolute coupling of all holes is unnecessarily strong. We instead bound the variance of the discarded middle. For any p sufficiently small and N arbitrary, distinct labels l,m obey
```
|Cov(I_l,I_m)| <= C (p^2+p^3(e_l+e_m)) exp(-c p^2(e_l+e_m)), (7)
Var(I_l) <= C exp(-c p^2 e_l).
```
Here c,C are positive absolute constants. To prove (7), the union graph has at least e_l+e_m-O(1) edges after removing any loops, maximum degree four, and therefore a matching of size at least (e_l+e_m-O(1))/7 by the greedy edge deletion algorithm. The marginal product has the analogous exponential bound. Thus both logarithms of probabilities compared in (3) are at most -c p^2(e_l+e_m)+O(1). Use (1) on nonisolated vertices only (at most twice the edge count), without assuming np^2 bounded. Edge overlap and cross loop deletions cost O(1) edges, and each wedge or triangle count is O(e_l+e_m) by bounded degree, even for double-step differences. Consequently the absolute logarithm difference is at most C[p^2+p^3(e_l+e_m)]; the p^4 remainder is absorbed. The inequality |exp(a)-exp(b)|<=exp(max(a,b))|a-b| proves (7) for all distinct labels. The diagonal bound follows directly from a matching. Distinct loop factors still cancel. The same single-family bounds hold on two independent arrays for cross sums: each label is a matching and distinct labels are edge-disjoint.

Each e occurs at most four times among sum labels, and once among positive difference labels. Therefore for any bounded weighted sum R of labels whose e_l>=M/p^2-O(1), summing (7) and the diagonal bound by geometric series gives
```
p^3 Var(R) <= C'(1+M) exp(-c' M)                            (8)
```
uniformly in N,p and M>=1. Explicitly, sum exp(-c p^2 e)=O(p^-2 exp(-cM)) over this tail, and sum e exp(-c p^2 e)=O(p^-4(1+M)exp(-cM)); multiplying these bounds in (7) yields (8). This variance estimate, not the probability of *any* hole in the middle, is the needed tightness bound.

Now assume Np^2->infinity and fix T>2. Retain only sums with min(s,2N-s)<=floor(T/p^2), and positive differences N-d<=floor(T/p^2). Their exact laws are the two self fringe truncations Y_L^T,Y_R^T and twice the cross fringe C^T on independent left and reflected-right Bernoulli arrays, because the two site intervals are disjoint for all sufficiently large N. The omitted labels have e>=T/(2p^2)-O(1). By (8) their *centered* contributions after scaling p^(3/2) have L2 norms bounded by C(1+T)^(1/2) exp(-cT), uniformly. The zero difference is again negligible.

For these retained variables, the bounded-window projection proof of Sections 2-3 applies literally on the disjoint union of two arrays of floor(T/p^2)+1 sites each. Sum and cross labels are matchings, different labels have no shared edge, and their union cannot have a triangle. There are at most one loop label per site and O(T/p^2) labels. At position x on either array the kernel for Y_L^T+Y_R^T is
```
h_S^T(x)=integral_x^T exp(-y/2)dy=2(e^(-x/2)-e^(-T/2)).
```
For 2C^T it is h_D^T(x)=2 integral_x^T exp(-y)dy=2(e^(-x)-e^(-T)). This follows from the same degree sums; the cross absence graph for label y has exactly y/p^2+O(1) disjoint edges. The joint limit at fixed T is the Gaussian with Gram matrix 2 integral_0^T h_i^T h_j^T. As T->infinity this tends by elementary exponential integration to [[8,16/3],[16/3,4]]. The uniform L2 tail (8) implies the same limit for the full centered counts by characteristic functions (the difference of characteristic functions is bounded by the norm of the scaled tail times the fixed Fourier argument); covariance convergence follows from Cauchy-Schwarz and the uniform scaled variance bounds. This proves C without any claim that the omitted middle is literally hole-free. It is also a self-contained alternative derivation of the earlier infinite-fringe covariance limit.

## 6. Scope, evidence and next decisions

The classical critical-window leading means/concentration and dominance threshold are due to Hegarty–Miller, [When almost all sets are difference dominated](https://arxiv.org/abs/0707.3417). JKMY [arXiv:2401.17254](https://arxiv.org/abs/2401.17254) addresses limiting missing-sum moments and bounds; Chu et al. [arXiv:2005.07981](https://arxiv.org/abs/2005.07981) provides finite-graph formulas. A scoped public search on 2026-12-15 located those prior results but not the finite critical covariance/CLT, rank-one subcritical CLT with exact centering, or removal of logarithmic separation by centered tail control. This is not exhaustive novelty clearance. A71 receives credit for the prior sparse infinite-fringe CLT and its covariance matrix, not claimed new here.

[Exact finite diagnostic](../sims/sparse_transition12.py) independently extracts the first three coefficients of the graph log probability by enumerating all occupied subsets of size at most three, checks influence coefficients, and audits the literal sum/difference union graph identities. These are finite checks of the combinatorial bridge, not evidence in lieu of the asymptotic proof. The probability and limit arguments are conventional mathematics, not Lean formalized. Request two independent reconstructions, especially (1), the exceptional-pair treatment in (5), and the uniform tail estimate (8).

Further meaningful questions: conditional (fixed sample size) CLT in the critical window, functional tightness for the cumulative weighted hole process, and threshold fluctuation laws for competing general binary linear forms. The joint CLT with sample size does not alone imply a conditional CLT at a specified integer sample size. No new original source question is marked solved by this companion.
