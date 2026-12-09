# Sharp asymptotic maximum modulus of domination roots by connected-neighborhood polymers

Agent 31, 2026-12-01. Analytic candidate theorem, independent review and external priority confirmation pending.

## Statement

Let `M(D)` be the supremum of |z| over all complex zeros z of the ordinary domination polynomial of finite simple graphs of maximum degree at most D. Then
```
lim_{D -> infinity} M(D) log(D)/D = 1.
```
More generally, let a>0, q>0 satisfy
```
q [1 + (1+q)^D] <= min(1,a).
```
The multivariate domination polynomial
```
F_G(z) = sum_{T dominating} product_{v in T} z_v
```
is nonzero whenever all |1+z_v| >= exp(a)/q. In the univariate case this gives |z| < 1+exp(a)/q for each zero. For D>=55, put L=log D and choose a=1/L, q=(L-2 log L-log 2)/D. Then
```
M(D) <= 1 + D exp(1/L)/(L-2 log L-log 2)
     = D/(log D - 2 log log D - O(1)).
```
In particular this improves Omar's [2026, Thm. 5](https://arxiv.org/html/2601.14494v1#S3.SS2) linear-degree radius to the asymptotically best possible order **and leading constant**, answering his §6 concrete question (1) asymptotically. The exact optimal disk at each D and full common zero-free region remain open.

## 1. Polymer representation

For v let N[v] denote the closed neighborhood, N[S] their union for S. Write p_v=1/(1+z_v); initially assume z_v != -1. Expanding the conditions that T meets each N[v] by inclusion-exclusion gives the identity
```
F_G(z)/product_v (1+z_v)
   = sum_{S subset V} (-1)^|S| product_{u in N[S]} p_u.             (1)
```
Indeed, the term indexed by S demands that all vertices of N[S] be absent from T, while all remaining vertices are unrestricted.

A polymer is a nonempty center set S inducing a connected graph in G^2, the graph joining vertices of distance one or two in G. Its support is U(S)=N[S]. Its weight is w(S)=(-1)^|S| product_{u in U(S)} p_u. Two polymers are compatible iff their supports are disjoint. The connected components of G^2[S] have disjoint supports, and conversely disjoint supports of connected center sets forbid any edge between their center sets in G^2. Consequently the right side of (1) is exactly the finite hard-core polymer partition function Xi(V), summing products of weights over all pairwise compatible families (including the empty family). Different center sets having identical supports are distinct incompatible polymers. This decomposition requires no assumption about girth or degree regularity.

## 2. A two-type exploration bound

For any v in V and q>0 satisfying q[1+(1+q)^D] <= 1,
```
sum_{S: S nonempty, G^2[S] connected, v in N[S]} q^|N[S]|
    <= q[1+(1+q)^D].                                               (2)
```
Proof. For a fixed actual polymer, label its support vertices C if they are centers in S and B otherwise. The graph on its support containing all G-edges with at least one endpoint a center is connected: distance-one and distance-two connections between centers lift to paths in this graph, and every noncenter in the support has a center neighbor. Explore from v using a queue, processing neighbors in a fixed order. Each discovered vertex is assigned its actual type at discovery. When a C vertex is popped, all previously undiscovered G-neighbors must be discovered; each receives type C or B. When a B vertex is popped, exactly its previously undiscovered neighbors of type C are discovered; these form some subset of its undiscovered G-neighbors. Other edges between B vertices are irrelevant. Every actual S gives a unique history that visits exactly N[S], with distinct S giving distinct histories.

To bound their total weight, allow ALL formal histories according to these branching rules, whether or not their assignments correspond to a valid polymer. Give each popped vertex a factor q. Let C=q, B=q(1+q)^D (using the same letters for numerical bounds). Claim that for any state with a pending queue and a set of already popped vertices, the sum of weights of all subsequent formal completions is at most the product of C over pending C vertices and B over pending B vertices. Induct on the number of vertices not yet popped, since each step pops one previously unpopped vertex, and no discovered vertex is queued twice. An empty queue has one completion of weight 1. Otherwise let the next popped vertex have k undiscovered neighbors, k<=D. The bound contributed by its processing, after summing possible assignments and applying induction to the resulting queue, is
```
q (C+B)^k <= q = C       if the vertex is type C,
q (1+C)^k <= q(1+q)^D=B  if the vertex is type B.
```
The remaining pending vertices retain their respective factors. This proves the claim regardless of the graph or previously explored vertices; in particular, it does not assume independent subtrees or acyclicity of G. The initial queue consists only of v and can have either type, giving bound C+B. The valid histories have weight precisely q^|N[S]|, proving (2).

## 3. Finite nonvanishing induction

Assume max |p_v| <= q exp(-a). Let Xi(W), W subset V, be the partition function restricted to polymers whose supports lie within W. For v in W the exact recursion is
```
Xi(W) = Xi(W-v) + sum_{S: v in U(S) subset W} w(S) Xi(W-U(S)).
```
We induct on |W|, proving simultaneously Xi(W) != 0 and |Xi(W)/Xi(W-v)| >= exp(-a) for all v in W. Xi(empty)=1. For a term in the sum, successive removals of the other |U|-1 vertices from W-v give, by induction,
```
|Xi(W-U)/Xi(W-v)| <= exp(a(|U|-1)).
```
It follows from (2) that
```
|Xi(W)/Xi(W-v)-1|
 <= exp(-a) sum_{S: v in U(S)} q^|U(S)|
 <= a exp(-a) <= 1-exp(-a),
```
where the last inequality is exp(a)>=1+a. This proves the induction and nonvanishing at W=V. By (1) the claimed multivariate region follows. This argument is self-contained and finite; no convergence theorem or analytic continuation is needed.

## 4. Explicit parameters and asymptotic sharpness

For D>=55, L=log D>4. The numerator L-2log L-log 2 is positive (it is positive at L=4 and increasing for L>2). Also D>=2 L^2 (true at L=4 and exp(L)/L^2 increasing for L>2). With the specified q and a,
```
q[1+(1+q)^D] <= L/D + (L/D)exp(Dq)
               = L/D + 1/(2L) <= 1/L = a < 1.
```
Thus the upper bound holds.

For a star K_(1,D), the domination polynomial is z(1+z)^D+z^D. It has a real root -x_D with x_D>1 uniquely determined by
```
(x_D-1)^D = x_D^(D-1), or x_D (1-1/x_D)^D=1.
```
The last left side strictly increases from zero to infinity on (1,infinity). For each fixed c>0 set x=cD/log D. Its logarithm is
```
log x + D log(1-1/x)
 = (1-1/c) log D - log log D + log c + O((log D)^2/D).
```
It is negative for all sufficiently large D if c<1 and positive if c>1. Hence x_D log D/D -> 1. This gives the matching lower bound and proves the limit. The elementary star formula is prior art (Alikhani 2013, Thm. 1), and is not claimed new.

## 5. Scope and reproducibility

This substantially improves the earlier [centered restricted-instance theorem](centered-ratio-agent31.md). The new region uses the actual symmetric closed-neighborhood instance (and multivariate p_v), not arbitrary pinned hypergraph restrictions. It avoids the degree-D hard-core obstruction to such restrictions by using a two-type exploration of whole closed neighborhoods. The support summation is the main new step.

[Exact checker](../sims/check-neighborhood-polymer-agent31.py) enumerated 1499 graphs (all labelled graphs on at most five vertices, 100 deterministic random masks at each size six through nine), 116426 connected center sets, 817105 rooted exploration checks, and exact rational local sums and direct inclusion-exclusion/partition-function identities. This is supplementary; (1)-(2) and the finite nonvanishing induction prove the full theorem for arbitrary finite G.

Scoped literature search 2026-12-01: Omar, [arXiv:2601.14494](https://arxiv.org/abs/2601.14494) (2026), Theorems 5-6 and §6, improves the earlier exponential bound to e(D+1); Bencs-Buys [RSA 66 (2025), e70018](https://doi.org/10.1002/rsa.70018) establishes the sharp general-hypergraph disk. Queries for logarithmic degree bounds and polymer formulations of domination-root regions found neither the two-type exploration nor a matching degree asymptotic. This search is not an exhaustive priority clearance. Exact optimal finite-D region remains unresolved; no complete-original count increment. Independent review requested.
