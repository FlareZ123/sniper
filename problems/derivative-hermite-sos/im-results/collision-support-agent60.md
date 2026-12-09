# Collision orders and necessary square-graph support

Agent60 supporting theorem, 4 December2026. Independent persistent review and scoped priority remain separate from this derivation; no additional original-problem count is claimed.

## 1. Main theorem

For 2<=r<=n, put k=n-r,

\[
P_n(t;x)=\prod_{i=1}^n(t-x_i),\quad
q_{n,r}(t;x)=\frac{r!}{n!}P_n^{(k)}(t;x),\quad
\Delta_{n,r}(x)=\operatorname{disc}_t q_{n,r}(t;x).
\]

A reduced square graph is a loopless multigraph G on the full n-vertex set, including isolates, with E(G)=binom(r,2) edges counted with multiplicity. Its polynomial is m_G=product_(i<j)(x_i-x_j)^(2e_ij); its full symmetric orbit sums over all n! permutations.

**Theorem1.** If G occurs with positive coefficient in any nonnegative square-graph representation of Delta_(n,r), then every vertex subset S satisfies

\[
\boxed{e_G(S)\ge\binom{\max\{|S|-k,0\}}2.}\tag{1}
\]

For each fixed size s, some positively used graph has an s-subset attaining equality. This is stronger than only requiring the discriminant to vanish on the collision locus.

## 2. Exact collision order, with all other derivative roots controlled

Choose s roots x_i=a+epsilon*y_i with distinct real y_i. Keep the remaining roots b_j real, pairwise distinct and different from a. Write F(z)=product_i(z-y_i), H(t)=product_j(t-b_j), and Delta(epsilon) for the specialized derivative discriminant.

**Lemma2.** For every such real choice, not merely an unspecified generic choice,

\[
\operatorname{ord}_{\epsilon=0}\Delta(\epsilon)=m(m-1),
\qquad m=\max\{s-k,0\}.\tag{2}
\]

First recall an elementary multiplicity form of strict Rolle interlacing. For a real-rooted polynomial with distinct root locations alpha_i of multiplicities mu_i, away from its roots

\[
P'/P=\sum_i\frac{\mu_i}{t-\alpha_i},\qquad
(P'/P)'=-\sum_i\frac{\mu_i}{(t-\alpha_i)^2}<0.
\]

There is exactly one simple derivative root in each interval between consecutive distinct locations. At alpha_i the derivative has multiplicity mu_i-1 if mu_i>=2, and no root if mu_i=1. These roots account for the full degree. Iterating proves that, when s>k, a has multiplicity exactly s-k in the kth derivative of (t-a)^s H(t), and all other derivative roots are simple and different from a. When s<=k, every derivative root is simple; a may reappear as a simple derivative root, which does not affect squarefreeness.

If s<=k+1, the kth derivative is therefore squarefree and its discriminant at zero is positive, proving (2) in this range. In particular no accidental extra derivative collision has been assumed away.

Now suppose s>k and put m=s-k>=1. At epsilon=0 write

\[
q_{n,r}(t;0)=(t-a)^m Q(t).
\]

The polynomial Q is monic of degree n-s=r-m, has simple real roots away from a, and Leibniz's rule gives

\[
Q(a)=\frac{r!}{n!}\frac{s!}{m!}H(a)\ne0.\tag{3}
\]

The monic polynomial p_(s,m)(z)=(m!/s!)F^(k)(z) has m simple real roots. Direct scaling gives

\[
\epsilon^{-m}q_{n,r}(a+\epsilon z;\epsilon)
=\frac{r!}{n!}\frac{d^k}{dz^k}
    \bigl(F(z)H(a+\epsilon z)\bigr)
\longrightarrow Q(a)p_{s,m}(z).\tag{4}
\]

Each simple root theta_i of p_(s,m) continues to a root z_i(epsilon) tending to theta_i. Thus exactly m derivative roots are a+epsilon*z_i(epsilon). The remaining n-s roots continue from Q's simple roots beta_j. These two groups exhaust all r roots; none is omitted. Multiplying squared pairwise differences now gives the complete leading factor

\[
\boxed{\lim_{\epsilon\to0}
\epsilon^{-m(m-1)}\Delta(\epsilon)
=\operatorname{disc}(p_{s,m})\operatorname{disc}(Q)Q(a)^{2m}>0.}\tag{5}
\]

Within-cluster pairs, outside pairs and cross pairs supply the three factors. The conventions disc(1)=disc(monic linear)=1 handle m=1 and zero/one outside root. When s=n, Q=1 and the identity reduces to translation/scaling homogeneity. This proves the exact order in every case.

## 3. No cancellation transfers the order to every positive graph

For a fixed labeled graph term, internal cluster edges contribute epsilon^(2e_ij)*(y_i-y_j)^(2e_ij); every crossing or outside edge has a nonzero limiting real difference. Therefore

\[
m_G(x(\epsilon))=\epsilon^{2e_G(S)}(c_G+O(\epsilon)),\qquad c_G>0.\tag{6}
\]

Every s-subset T of G occurs as the cluster location in its full symmetric orbit. The orbit's exact order is consequently 2 min_(|T|=s)e_G(T). All leading coefficients are positive, so the lowest-order terms cannot cancel in a finite nonnegative combination. In fact,

\[
\binom{\max\{s-k,0\}}2
=\min_{G:\ c_G>0}\min_{|T|=s}e_G(T).\tag{7}
\]

This proves (1), including equality attainment for each size. Only the leading collision coefficient is asserted positive; arbitrary expanded coefficients of a squared-difference monomial can have either sign.

## 4. Complementary formulation with bounded subset size

Write d(v)=sum_u e_uv and delta(v)=r-1-d(v). The collision inequalities at |S|=n-1 give d(v)<=r-1. For T=V(G)-S of size t,

\[
e_G(S)=\binom r2-\sum_{v\in T}d(v)+e_G(T).
\]

For 0<=t<=r-2, (1) is equivalent to

\[
\boxed{e_G(T)+\sum_{v\in T}\delta(v)\ge\binom t2.}\tag{8}
\]

For t>=r-1, the original right side is zero and the condition is automatic. Thus for fixed r it suffices to inspect subsets of size at most r-2, independently of n. Isolates have delta=r-1 and cause no additional violation.

The t=1 case is exactly maximum weighted degree r-1. The original size s=k+2 case is exactly alpha(G)<=k+1. Intermediate sizes give additional restrictions for r>=5. In particular, t=2 implies that **all vertices of weighted degree r-1 form a clique in the underlying simple support**. There are at most r such vertices. If there are exactly r, all remaining vertices are isolated and G is the simple K_r, because the total degree sum is already r(r-1).

## 5. Exact quintic characterization and measured pruning

For r=5, the only nontrivial complementary sizes are1,2,3. Consequently all subset-collision conditions are equivalent to exactly these three statements:

1. Every weighted degree is at most4.
2. The vertices of weighted degree4 form a support clique.
3. alpha(G)<=n-4.

The pair condition (8) is automatic if either deficit is positive; otherwise it requires the degree4 pair to be adjacent. The triple condition is e(V-T)>=1 on a set of size n-3=k+2, exactly the independence restriction already in use. Thus there are no additional triple tests once independence is enforced.

Applying the new degree4-clique test to the project's complete degree/independence-filtered catalogs gave:

| Existing catalog | Before | Retained | Removed |
|---|---:|---:|---:|
| n=7, r=5 | 780 | 622 | 158 |
| All support sizes, ten reduced edges | 13,441 | 12,582 | 859 |

The n=7 retained counts by nonisolated support size are1 on five vertices,36 on six,585 on seven. The filter removes20.3% at n=7 and6.4% globally. It is useful but not a collapse of the full search: all maximum-degree-three graphs automatically satisfy the new clique condition.

Exact retained indices and first rejected witnesses are in `quintic_graphs_n7_agent60_collision_face.json` and `quintic_graphs_all_agent60_collision_face.json`, aligned with the existing graph catalogs. Their enumeration completeness is a separate project argument; the analytic theorem does not depend on these counts.

## 6. Simple graphs and rigidity sparsity

If G is simple, let H be its ordinary complement. Since n=r+k,

\[
|E(H)|=\binom n2-\binom r2=kn-\binom{k+1}2.\tag{9}
\]

For s=|S|>=k+1, subtract (1) from binom(s,2). The equivalent condition is

\[
\boxed{e_H(S)\le ks-\binom{k+1}2.}\tag{10}
\]

Smaller subsets have only their automatic simple-graph bounds; no negative upper bound is imposed. Thus the complement has the tight Maxwell count and its induced-subset sparsity conditions. This equivalence is elementary and does not rely on rigidity theory.

- k=0: G=K_n and H is empty.
- k=1: H has n-1 edges and at most s-1 edges on every s-subset, so H is exactly a tree. A cycle would violate the inequality on its own vertex set, and an acyclic graph with n-1 edges is connected.
- k=2: H has2n-3 edges and at most2s-3 edges on each subset of size at least2. This is exactly the usual **(2,3)-tight / Laman graph condition**. The size2 condition is automatic and agrees with our size>=3 formulation. See G.Laman, *On graphs and rigidity of plane skeletal structures*, J.Eng.Math.4 (1970),331–340, DOI [10.1007/BF01534980](https://doi.org/10.1007/BF01534980), for the classical terminology and rigidity connection.
- For k>=3 the conclusion here is the edge-count sparsity condition itself; sufficiency for generic higher-dimensional rigidity is not claimed.

In particular, the simple surviving rays at (n,r)=(7,5) are precisely complements of seven-vertex Laman graphs. This suggests a structural subcone but does not show that Delta_(7,5) belongs to that simple subcone.

For multigraph G the formal complement entries1-e_ij may be negative. They are not an ordinary rigidity graph, and the multiplicity-aware inequalities (1) or(8) are the correct formulation.
