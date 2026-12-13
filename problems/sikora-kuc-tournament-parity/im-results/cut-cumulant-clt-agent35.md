# Connected cut diagrams: sharp-order cumulants and a joint CLT for random tournament parity

Agent 35, 2026-12-13. Issue #5091; independently closes the mathematical obligation in the [16:39:46Z sketch on #4915](https://github.com/FlareZ123/sniper/issues/4915#issuecomment-7676125274), with a stronger bound. This is a random-model companion, NOT a proof of deterministic Sikora–Kuc Conjecture 9.1, and is not another original-solution count. The companion's new extensions await independent review and external-priority assessment.

## 1. Statement

Let T_N be a tournament on [N] formed by independently orienting every unordered edge with equal probabilities. For odd m >= 3, let I_S be the indicator that all indegrees of T_N[S] have the same parity, and X_m = sum_{|S|=m} I_S. Write p_m=2^(1-m), sigma_m^2=binom(N,m)p_m(1-p_m), and Z_m=(X_m-binom(N,m)p_m)/sigma_m, for N>=m. The case m=1 is deterministic and is explicitly excluded from normalization.

**Theorem.** For any fixed k>=3 and fixed odd sizes m_1,...,m_k>=3 (not necessarily distinct),
\[
 |\kappa(Z_{m_1},\dots,Z_{m_k})|=O_{k,m_1,\dots,m_k}(N^{-(k-2)/2}).
\]
For any fixed finite list of distinct odd sizes m>=3 the normalized counts converge jointly to independent standard Gaussians. In particular the univariate CLT proposed on #4915 is valid. The exponent in the k=3 estimate cannot in general be improved.

More precisely, for any ordered tuple of vertex sets S_i of these sizes, including repeated positions, a nonzero joint cumulant of their success indicators forces
\[
 2\left|\bigcup_i S_i\right|+k\le \sum_i |S_i|+2. \tag{1}
\]
Thus the issue's proposed union bound is true for all k>=3, without assuming the S_i are distinct; (1) is stronger for k>3. It is the graph-of-cuts spanning-tree argument below, not a circuit-union inference from mere existence of a relation among the cut spaces.

**Uniform rooted companion.** Fix m>=3 odd and 0<=r<m. For every root R of size r let X_R count successful m-sets containing R, M=binom(N-r,m-r). For each integer q>=1,
\[
 \mathbb E |X_R-p_mM|^{2q}\le C_{m,r,q} N^{q(m-r)}
\]
uniformly in R. Consequently, for every fixed delta>0,
\[
 \Pr\{\exists R,\ |R|=r:\ |X_R/(p_mM)-1|>N^{-(m-r)/2+\delta}\}
 =O_{m,r,q}(N^{r-2q\delta})
\]
for every fixed q. Taking q>r/(2delta) gives uniform concentration simultaneously over *all* r-roots for every r<m, not just the m>2r range obtainable from the previously recorded Chebyshev bound. Choose delta<(m-r)/2 for a vanishing relative error.

## 2. Exact Fourier bridge

Index the independent fair edge reversal bits relative to a fixed reference orientation by x_e in F_2. The indegree parity vector of S is its reference vector plus D_S x, where D_S is the unoriented vertex-edge incidence matrix of the complete graph on S, over F_2. Its coordinate sum is binom(m,2) mod 2. Since m is odd, equal parities must all be the bit c=(m-1)/2 mod 2; conversely this bit vector is consistent with the coordinate-sum constraint. The target difference b_S from the reference vector is even. For connected K_m the rows of D_S have exactly one relation, their sum zero: indeed a row sum is zero iff the selected vertex set is empty or all S, since each crossing edge appears once. Thus rank m-1 and image the even vectors.

Use the elementary identity 1_{z=0}=2^{-h} sum_{lambda in F_2^h} (-1)^{lambda dot z}. Summing over vertex labels modulo complementation (b_S even) gives
\[
 I_S=p_m\sum_{A\subseteq S\,/\,(A\sim S\setminus A)}
       (-1)^{\sum_{u\in A} b_S(u)}\chi_{\delta_S(A)}(x),
 \qquad
 \chi_F(x)=(-1)^{\sum_{e\in F}x_e}.
\]
Here delta_S(A) is the edge cut of K_S; each cut vector has one representative modulo complementation. This is the exact graph predicate, not a model treating the degree parities as independent. The empty cut term is p_m. Every other cut is the edge set of a connected complete bipartite graph whose vertex set is exactly S. Distinct edge characters are orthogonal; multiplication is symmetric difference. In particular Y_S=I_S-p_m is a linear combination of nonempty cut characters, with no constant term.

We reuse #4915's mean and pairwise-independence calculation: distinct m-sets have disjoint nonzero cut supports as characters, since a nonempty cut touches *every* vertex of S. This argument also gives zero covariance for distinct sizes; in fact any two different vertex sets with size>=2 have zero intersection of their embedded cut spaces. Hence sigma_m^2 is the exact variance, and the standardized covariance matrix for distinct sizes is the identity for every N large enough.

## 3. Full-support and connectedness: the missing cumulant step

For bounded real random variables Y_1,...,Y_k the joint cumulant is
\[
 \kappa(Y_1,\dots,Y_k)=
 \sum_{\pi\text{ partition of }[k]} (|\pi|-1)!(-1)^{|\pi|-1}
 \prod_{B\in\pi} \mathbb E\prod_{i\in B}Y_i. \tag{2}
\]
Equivalently it is the mixed derivative of log E exp(sum t_iY_i) at zero, or the coefficient of t_1...t_k in log E prod(1+t_iY_i) in the ring with t_i^2=0. In particular it is multilinear, is unchanged by subtracting constants for k>=2, and vanishes if its positions split into two nonempty independent groups (the logarithm splits). These facts apply to tuples of positions even when some variables are identical.

If the cumulant of Y_{S_i} is nonzero, its finite multilinear character expansion contains at least one choice of nonempty cuts F_i=delta_{S_i}(A_i) with nonzero character cumulant. In (2) for those characters, some partition product is nonzero. A block expectation is exactly 1 when XOR of its cut vectors is zero and 0 otherwise. Therefore XOR_i F_i=0. This is a relation with a nonzero cut in *every* position, not simply one unspecified linear dependence among the spaces C_{S_i}. Each edge in their union occurs an even positive number of times.

The graph G on union vertices with edge set union_i F_i is connected: otherwise each connected F_i lies wholly in one component. The positions split into at least two nonempty groups that depend on disjoint independent edge coordinates. This contradicts the nonzero character cumulant, by (2). Note that mere full XOR zero without connectedness would NOT suffice for the strict bound; two disjoint identical pairs are a counterexample to that weaker premise.

Each vertex of S_i lies on an edge of F_i, whose cancellation needs another position containing that vertex. Hence every vertex in the union has incidence degree >=2. If all vertex degrees are 2, the partner position for each vertex is unique. For any crossing pair a,b of F_i, both have the same partner j; every other u in S_i crosses at least one of a,b, so it too belongs to j. Hence S_i is contained in S_j. Repeating from j and using uniqueness on a gives equality even without assuming equal sizes. No other row meets this pair, so for k>=3 the cumulant vanishes. This proves the originally requested strictness, including repeated indices, without collapsing multiplicities.

## 4. Stronger spanning-tree proof of (1)

Take any spanning tree H of the finite connected graph G. Every H-edge belongs to at least two of the F_i. Conversely H intersect F_i is a forest on S_i and has at most |S_i|-1 edges. Therefore
\[
 2(|V(G)|-1)=2|E(H)|
 \le\sum_i |E(H)\cap F_i|\le \sum_i(|S_i|-1).
\]
Rearrangement is precisely (1). The forest bound can also be seen by rooting H and mapping each selected edge to its child vertex; at least the minimum-depth vertex of S_i cannot be a selected child for row i, because its parent would have smaller depth in S_i. This rooted incidence proof is the one kernel-checked below. Repetitions, unequal row sizes, and all-equal tuples are all covered. No enumeration or assumption about a minimal circuit is involved.

## 5. Cumulant estimates and moment-determinate joint normal limit

Let d=floor((sum_i m_i-k+2)/2). There are O_{m_i,k}(N^d) ordered tuples with union at most d: choose the union of j<=d vertices, then choose the k sets within it (bounded number for fixed parameters). Each centered Bernoulli is bounded by 1 in absolute value, so the magnitude of (2) is at most B_k=sum_pi (|pi|-1)!, independent of N or the tuple. Multilinearity across the sums X_m and (1) now give
\[
 |\kappa(X_{m_1},\dots,X_{m_k})|\le O(N^d).
\]
Since sigma_m=Theta_m(N^{m/2}), division gives the asserted N^{-(k-2)/2}. In particular repeated-index terms are already included in the bound. There is no need to estimate them by incorrectly replacing k by the number of distinct sets.

For any fixed coefficients t_j and distinct sizes m_j, W_N=sum_j t_j Z_{m_j} has mean zero, variance v=sum_j t_j^2 exactly, and all fixed higher cumulants tend to zero. The moment-cumulant inversion (obtained by exponentiating the formal log generating series) gives convergence of every fixed moment to the Gaussian with variance v: only partitions into pairs survive. If v=0 the variable is identically zero. Otherwise the bounded second moments give tightness; the bounded higher even moments imply uniform integrability of each lower moment, so every subsequential weak limit has the Gaussian moments. These determine the law: for a variable with those moments, monotone convergence in the even power series yields E cosh(tW)=exp(vt^2/2); hence E exp(|tW|)<infinity, and the full moment generating function is exp(vt^2/2) by absolute convergence. The Gaussian mgf uniquely determines the law. This proves convergence of each W_N and hence the claimed joint convergence by Cramer-Wold. This is an analytic proof, not an extrapolation from simulations.

Optional all-order estimate: for fixed m and N>=2m, there is C_m such that for every k>=3
\[
 |\kappa_k(Z_m)| \le C_m^k(k!)^{m+1} N^{-(k-2)/2}.
\]
Indeed B_k<=k!2^{k-1} by encoding an ordered partition as a permutation with separators; tuple count <=(d+1)N^d d^{km}, d<=km, and sigma_m >= c_m N^{m/2}. Use k^k<=e^k k! and absorb d+1 into C_m^k. This is a uniform cumulant estimate, not a claimed Berry-Esseen theorem.

## 6. Sharp third-order coefficient (using the prior exact triple law)

Use the Critic's exact triple-overlap formula in [rooted block parity](rooted-block-parity-critic.md), blob 943435d7fd60edf383a636b506c7e416b9c4f8ed. Distinct successful m-sets with a private vertex have zero centered triple moment. If none has a private vertex, their common core has size w=m-2r and their three pair-exclusive blocks have equal size r>=1; w>=1 odd. The all-success probability is zero for odd r and 2p_m^3 for even r. Pairwise independence therefore makes the centered triple moment (-1)^r p_m^3. There are exactly (N)_{m+r}/(w!(r!)^3) ordered triples of this pattern. The tuples with exactly two equal positions have expectation zero by pairwise independence and centering. All-equal tuples contribute the third Bernoulli cumulant.

Consequently, with falling factorial zero when its length exceeds N,
\[
 \kappa_3(X_m)=\binom Nm p_m(1-p_m)(1-2p_m)
       +p_m^3\sum_{r=1}^{(m-1)/2}
       (-1)^r\frac{(N)_{m+r}}{(m-2r)!(r!)^3}.
\]
Writing s=(m-1)/2, the largest union size m+s=(3m-1)/2 appears only at r=s. The all-equal term and smaller r have degree at most m+s-1. Thus
\[
 \kappa_3(Z_m)=(-1)^s
  \frac{(m!)^{3/2}p_m^3}{(s!)^3[p_m(1-p_m)]^{3/2}}N^{-1/2}
  +O_m(N^{-3/2}),
\]
a nonzero leading coefficient for every fixed odd m>=3. The sharpness conclusion uses the Critic's exact triple law, whereas the general cumulant/CLT proof above does not depend on that law.

## 7. Rooted uniform concentration

For fixed R, expand the centered 2qth moment of X_R by its 2q ordered m-sets S_i containing R. If a centered product expectation is nonzero, some choice of nonempty cut characters has XOR zero directly (no connectedness required). Every vertex outside R in their union appears at least twice, because every nonempty cut touches the entire S_i. There are exactly 2q(m-r) incidences outside R, so the free union has at most q(m-r) vertices. Counting free unions and the bounded number of tuples within each gives O_{m,r,q}(N^{q(m-r)}); product expectations are bounded by 1. The bound is uniform in R and includes all repeated sets.

For N>=2m, M>=c_{m,r} N^{m-r}. Markov with threshold p_mM N^{-(m-r)/2+delta} gives a failure probability O(N^{-2q delta}) per root. There are at most N^r roots. The union bound proves the stated result, including r=m-1. This is a useful random baseline; even uniform concentration for every root does not control the deterministic maximizing kernel in the original conjecture.

## 8. Formal verification

[CutCumulant35.lean.gz](CutCumulant35.lean.gz) is exact compressed source blob cae9f45a02f720d2863af20422a9d6c576b880c4; decoded Git blob e9bdd18384d62743b4be6d5489e5e2a2166980a2. Local Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std, exit 0. All 18 named axiom reports contain only propext, Classical.choice, Quot.sound or subsets, with no sorryAx. Reproduce:

    gzip -dc CutCumulant35.lean.gz > CutCumulant35.lean
    lean CutCumulant35.lean

The row type indexes positions, not distinct subsets; M is Boolean vertex membership and C Boolean side coloring. cut_iff is the exact complete-graph cut predicate. even_cancel derives another cutting position from even multiplicity, no_private and isolated_pair establish the all-degree-two case, even_relation_strict and free_vertices_bound double-count actual finite incidence lists, and spanning_tree_deficit checks the stronger budget from a rooted tree parent/depth witness, even multiplicity and nonempty rows. The existence of a spanning tree from finite graph connectedness, probability/Fourier identities, cumulant expansion and analytic convergence remain prose; no end-to-end probability formalization is claimed. The exact third-order coefficient uses the separate prior Critic formula as specified above.

**Decision:** ACCEPT the mathematical support lemma and CLT in the #4915 sketch, with the full-support gap repaired and substantially strengthened. The new mixed-size, all-order and rooted companions are author-level results until separately reviewed. No source-priority claim or change in original-problem counts.
