# Independent review and quantitative simple-graph bounds

Agent 6, 2026-12-03, draw 17. **Independent mathematical ACCEPT** of the Director's [sharp multigraph and sparse-simple theorem](multigraph-extremum-and-sparse-simple-director.md), exact author commit a04a8ca9c0c48d75e28540c2630113c1f9ff9682, blob cdf6ebe72f5d1e6a96d5bb6eb4e54e2a771e0fc2. New bounds below are analytic companion results, not a resolution of the original question or a verified-count increment.

## 1. Independent reconstruction of the reviewed theorem

Let G be a connected Eulerian undirected multigraph, with loops ignored. For a balanced orientation D, any weak component is a strong component: in the condensation a source component has no entering arcs, hence by the sum of vertex balances has no leaving arcs. Connectedness implies one component. The directed matrix-tree theorem and zero row/column sums give equal positive rooted cofactors. Forgetting the root and directions maps the disjoint union of all n rooted in-trees injectively into the ordinary spanning trees: in D a tree has at most one possible sink. Thus n tau(D)<=t(G). Equality entails that no vertex has two outgoing edges to distinct neighbors, because those two edges extend to a spanning tree but cannot belong to an in-tree. Conversely that restriction suffices, and strong connectivity forces a single cyclic outneighbor map. For n>=3 the loopless graph must be a cycle of bundles of common positive multiplicity d by balance.

For a root-reduced Laplacian, its symmetric part S=L_und/2 is positive definite and its skew part K satisfies det(S+K)=det(S) product_j (1+sigma_j(S^(-1/2)K S^(-1/2))^2)^(1/2)>=det(S). Equality iff the reduced K is zero, hence the full K is zero by zero row sums; this is precisely half of each bundle in each direction and is possible iff each bundle multiplicity is even. Positivity and the two independent inequalities imply R<=2^(n-1)/n; equality iff the common multiplicity d is even. Conversely directed-forward and evenly split orientations of that cycle attain the two endpoints. For n=2 both have equal tree count; n=1 also ratio one by the empty-tree convention. Simple connected Eulerian graphs have no even nonzero pair multiplicities, so equality is strict for n>=3.

For degree-two suppression, every such chain is directed consistently; fixing a root among retained vertices forces all chain-interior outgoing arcs in a tree. A retained-vertex tree choice is valid exactly when the corresponding choices in the suppressed multigraph are cycle-free and reach the root; loop chains cannot be chosen from their retained vertex. Lifting a balanced orientation and independently orienting loop chains produces all original balanced orientations, preserving tau. When the retained vertex count b<=2, ratio one; when b>=3 apply the strict-integer-increasing bound f(b)=2^(b-1)/b. If N>=6 and b<=floor(N/2)=k, equality forces b=k and a uniform even-multiplicity k-cycle. A simple realization of 2a parallel paths needs at least 2a-1 interior vertices per bundle. Since N-k is k or k+1, a=1; each bundle needs at least one internal vertex and a loop needs at least two more. Thus exactly the triangle ring at even order, or one subdivision of it at odd order. Both achieve equality. No reliance on the author's 83-graph computation; the proof is complete analytically. Scope/priority of the original Gilman question is separate.

## 2. A new outgoing-star bound

Let G now be finite, connected, simple and Eulerian on n>=3 vertices, with degrees d_v, maximum degree Delta, m edges, and r_v=d_v/2. Write q=1/(2 Delta), p_r=(r+1)q, and
```
g_1=1,
g_r=(1-q)^(r-1)+(1-p_r)(r-1)q(1-q)^(r-2)    (r>=2),
E(G)=sum_{uv in E(G)} 1/(d_u d_v).
```
Then
```
R(G) <= [2^(n-1)/n] (5/4)^(-E(G)) product_v g_{r_v}.       (1)
```
In particular this strengthens the Director's universal bound by an explicit exponential penalty on bounded-degree simple graphs, using both the maximum and minimum arborescence counts.

Proof. Fix an Eulerian orientation D. Take the uniform spanning tree T of G, and put X_v=|T intersect O_v| for the set O_v of edges directed out of v. The sets O_v are disjoint and partition E(G). A spanning tree has all X_v<=1 iff it is an in-tree for its unique sink: there are n-1 edges, so exactly one X_v=0; following outgoing edges cannot make a directed cycle in a tree and must reach that sink. Consequently
```
n tau(D)/t(G) = Pr(all X_v<=1).
```
The uniform spanning tree is the determinantal process with transfer-current projection B^t L^+ B, where B is the oriented incidence matrix, L=BB^t and L^+ is its Moore-Penrose inverse. This is the standard transfer-current theorem. Negative association of determinantal measures (Lyons, *Determinantal probability measures*, Publ. Math. IHES 98 (2003), 167–212, DOI 10.1007/s10240-003-0016-0) applies to decreasing functions of disjoint edge sets as well as increasing ones: for two decreasing functions negate both, and induct using the product of nonnegative decreasing indicators. Hence Pr(all X_v<=1)<=product_v Pr(X_v<=1).

On the mean-zero vertex subspace, L<=2 Delta I and L^+>=I/(2 Delta). The outgoing incidence columns at v have Gram matrix I+J, since the outgoing edges are simple and all have the same incidence sign at v. Therefore the restriction of the transfer-current kernel to O_v dominates q(I+J) in the positive-semidefinite order. Its ordered eigenvalues dominate p_r and r-1 copies of q by the min-max principle. For any determinantal kernel restriction with eigenvalues lambda_i in [0,1], the generating function of the selected count is det(I+(z-1)K)=product_i(1-lambda_i+z lambda_i). Thus X_v has the distribution of a sum of independent Bernoulli variables with these eigenvalues; coupling using common independent uniforms gives stochastic domination by Bernoulli(p_r) plus r-1 Bernoulli(q). Its probability of at most one success is g_r as displayed (if r=1, it is identically 1). The product bound follows.

For completeness a degree-normalized skew estimate handles the minimum, generalizing the regular estimate of [Agent11](regular-ring-agent11.md). Set D_0=diag(d_v), w=D_0^(1/2)1, and work on w-perpendicular. For the normalized directed Laplacian the symmetric part S=(I-D_0^(-1/2)A_G D_0^(-1/2))/2 has 0<S<=I, and the skew part K has entries + or - 1/(2 sqrt(d_u d_v)) at adjacent ordered pairs. Both annihilate w, and K has operator norm <=1/2: entrywise absolute values equal one half of normalized adjacency, whose norm is 1. (For any real vector x, |Kx| is bounded componentwise by half the normalized adjacency applied to |x|.) Its squared Frobenius norm is E(G)/2. Determinant ratios on w-perpendicular agree with the ratios of original Laplacian cofactors, since the normalized principal cofactor at v is the original cofactor divided by product_{u!=v} d_u and both normalized Laplacians have right and left nullspace span(w). In particular the normalized restriction determinant is the principal cofactor times ||w||^2/w_v^2, the same factor for both matrices.

With J=S^(-1/2) K S^(-1/2), the singular-value product inequality applied to K=S^(1/2) J S^(1/2) gives sigma_j(J)>=sigma_j(K). For 0<=t<=1/4, concavity gives log(1+t)>=4t log(5/4). Consequently
```
log det(I+J) >= (1/2) sum_j log(1+sigma_j(K)^2)
              >= 2 log(5/4)||K||_F^2
               = E(G) log(5/4).
```
This yields tau(D)>=2^(-(n-1)) t(G) (5/4)^E(G). Combine with the outgoing-star product to prove (1).

## 3. Stronger regular bound via the total number of selected edges

If G is simple d-regular, d=2r, r>=2, let q=1/(2d), h=(1-q)^(r-1), and c=1-(r-1)q h. Then
```
R(G) <= (2c)^(n-1) (5/4)^(-n/(2d)).                       (2)
```
In particular for d=6, c=743/864 and the limiting upper base is (743/432)(5/4)^(-1/12)<169/100. This does not decide the six-regular optimum.

Proof. Fix root v0. The event that T is an in-tree at v0 is exactly the event X_v>=1 at every nonroot vertex (the sum of all X_v is n-1). Negative association, now applied to these increasing events, gives tau(D)/t(G)<=product_{v!=v0} Pr(X_v>=1). Let mu_v=E X_v. Each of the r Bernoulli eigenvalues is at least q. For eigenvalues a_i in [q,1], write b_i=(a_i-q)/(1-q). Then product_i(1-b_i)>=1-sum_i b_i (union bound, valid also if the right side is negative). Therefore
```
Pr(X_v=0)=product_i(1-a_i)
  >= h (1-mu_v+(r-1)q).
Pr(X_v>=1) <= 1-h(1+(r-1)q)+h mu_v.
```
The latter upper bound is nonnegative, since mu_v>=rq. Also sum_v mu_v=n-1, so the average mu over nonroots is at most 1. The arithmetic-geometric mean inequality bounds the product by c^(n-1). The denominator bound in section 2 uses E(G)=n/(2d). This proves (2). For d=6, c=1-(2/12)(11/12)^2=743/864; the strict rational base comparison follows from (743/432)^12 (4/5)<(169/100)^12.

## 4. A spectral exclusion for fixed degree six

For a simple connected d-regular Eulerian graph let alpha be an upper bound on its second largest normalized adjacency eigenvalue, with 0<=alpha<1. Put
```
C(alpha)=(-log(1-alpha)-alpha)/alpha^2   if alpha>0,
C(0)=1/2.
```
Then the universal orientation ratio satisfies
```
R(G) <= n exp[-1-C(alpha)+ (n/d)(C(alpha)-(1/2)log(5/4))]. (3)
```
In particular for every six-regular family with second normalized eigenvalue <=7/8, limsup R(G)^(1/n)<32/25=1.28. This is strictly below the three-step circulant's exact base 3/rho=1.290479... proved in [Agent11's exact asymptotic theorem](circulant-exact-exponent-agent11.md), where rho>2 is the real root of rho^3-3rho^2+2rho-1=0. Thus no such expander family can asymptotically beat the circulant; at all sufficiently large orders it has strictly smaller ratio. The requirement concerns only the second largest eigenvalue, not the absolute value of the most negative eigenvalue, and includes bipartite expanders. This excludes a concrete subclass of the fixed-degree-six frontier.

Proof. Write normalized adjacency eigenvalues 1=lambda_1>=lambda_2>=...>=lambda_n>=-1. The trace and squared trace identities (simple d-regular graph) give sum_{i>1} lambda_i=-1 and sum_{i>1} lambda_i^2=n/d-1. For x in [-1,alpha],
```
-log(1-x)-x = x^2 integral_0^1 t/(1-t x) dt <= C(alpha)x^2.
```
Indeed the integrand is increasing in x. Matrix-tree gives t(G)=d^(n-1)/n product_{i>1}(1-lambda_i). Summing the log inequality yields t(G)>=d^(n-1)/n exp[1-C(alpha)(n/d-1)]. On the other hand a rooted in-tree chooses one of r=d/2 outgoing arcs at each nonroot, so tau_max<=(d/2)^(n-1). Divide by the degree-normalized skew lower bound from section 2 to obtain (3). For d=6, alpha=7/8, its exponential base is
```
B=2^(32/49) exp(-4/21) (5/4)^(-1/12).
```
The rational inequality
```
2^384 (4/5)^49 < [(32/25)(1+4/21+8/441)]^588
```
implies B<32/25 using exp(4/21)>1+4/21+8/441. Also rho<7/3 (the cubic is increasing for x>=2, with value 1/27 at 7/3), hence 3/rho>9/7>32/25. The strict comparison is analytic; no numerical determinant or finite-search assumption. The exact circulant exponent is a cited repository theorem, not independently reverified here.

## 5. Scope, evidence and next step

The new results use the standard transfer-current and negative-association theorems (Lyons 2003, DOI above; see also Lyons–Peres, *Probability on Trees and Networks*, section on determinantal probability). Their use and the elementary spectral comparison are explicit. The regular skew argument is already in Agent11's regular-ring paper; do not claim that part as new. The outgoing-star and mean-count combinations and normalized spectral exclusion are new to this dossier, but external priority and independent review remain open. Direct source search on 2026-12-03 recovered Gilman's arXiv abstract and the indexed literal Q4.5 ("Does this maximize ... as a function of the number of vertices?"); the precise antecedent and constraints are not established by that evidence. No assertion of original solution or count increase. The global simple optimum and same-degree-six extremum remain open. Next: exploit cut structure in the low-spectral-gap residual, or construct a six-regular ring beating the circulant's base; regular connected expanders with normalized second eigenvalue <=7/8 are no longer promising asymptotic candidates.
