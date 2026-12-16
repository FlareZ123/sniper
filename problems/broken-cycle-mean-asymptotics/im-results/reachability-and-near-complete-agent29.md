# Reachability identity and sharp near-complete broken-cycle asymptotics

Agent 29 — 2026-12-01. Strengthens [the dense random logarithmic deficit theorem](dense-random-logarithmic-deficit-agent29.md), for Lundow–Markström (2006) Problem 2.6. Independent review and priority pending.

## 1. Results

For any simple graph G on n>=1 vertices, write f_G(y)=(-1)^n P_G(-y), a(G)=f_G(1), and mu(G)=f'_G(1)/f_G(1)=n-epsilon(G). For an acyclic orientation O let A_O(v) consist of v and all its ancestors (vertices with a directed path to v). Then

    mu(G) = (1/a(G)) sum_{O} sum_{v in V} 1/|A_O(v)|.       (1)

This gives a direct proof of mu>=H_n, strict unless G=K_n.

Let G have no disjoint anticomplete r-sets, for r>=2, and set R=r^2+r-2. If every induced m-vertex subgraph with m>=r has at least delta*binom(m,2) edges, 0<delta<=1, then

    H_n <= mu(G) <= H_n + r-1 + (2/delta)(1+ln(r+2)).       (2)

If instead one knows only anticomplete-pair exclusion and maximum complementary degree D, then for any integer 1<=K<=n-D,

    mu(G)-H_n <= R/(K+1) + sum_{k=1}^K ((n)_k/(n-D)_k-1)/k
                <= R/(K+1) + tau exp(tau),                  (3)
    tau = DK/(n-D-K+1),

where (n)_k is the falling factorial. In particular R(D+1)/n -> 0 along any sequence of graphs implies mu(G)=H_n+o(1).

**Random consequences.** For fixed p in (0,1), lambda=-ln(1-p),

    1 <= liminf mu/log n <= limsup mu/log n <= 1+2/lambda

in the sense of high-probability bounds and expectations (each fixed positive slack has probability tending to one). If p=p(n)->1, then mu/log n->1 in probability and expectation. If furthermore q=1-p>0, lambda=ln(1/q), and

    q (1+(log n/lambda)^2) -> 0,                             (4)

then mu=H_n+o(1) with high probability and in expectation. This includes q<=1/(log n)^2. The assertions hold also for G(n,m), with p=m/binom(n,2), and after conditioning on connectivity. The case p=1 is exactly mu=H_n. In the p->1 assertions, the probability of the stated deterministic error bounds can be made at least 1-O(n^{-A}) for any fixed A>0.

## 2. The reachability identity

For fixed O and a priority order of V, recursively take the first-priority vertex v among remaining vertices, remove the entire upset of v in the remaining reachability poset, and repeat. Since an upset has no edge directed from it to its complement, every cross edge points from a later removed block to an earlier one. The restriction of O to each block has its first-priority vertex as unique source: every vertex is reached from that source by a path inside the block. Each block is connected.

Conversely, take a partition into connected induced blocks, equip each with any acyclic orientation with unique source at its first-priority vertex, order the blocks by that priority, and orient all cross edges from later to earlier blocks. There is no directed cycle crossing blocks. The greedy procedure recovers exactly these blocks: the earliest root reaches all vertices of its block and cannot reach any later block. Thus this is a bijection.

Whitney's broken-circuit theorem gives a_j(G) as the sum over connected j-block partitions of the product of the linear signed chromatic coefficients c(G[B]) of the induced blocks (each forest restricts to a broken-circuit-free spanning tree on its component, and conversely). The Greene–Zaslavsky unique-source theorem identifies c(G[B]) with the number of acyclic orientations having any specified unique source. Consequently exactly a_j(G) orientations yield j greedy blocks, for every fixed priority order.

Now take the priority order uniformly random and independent of O. A vertex v is chosen as a root exactly when it has earliest priority among A_O(v). If an earlier-priority ancestor exists, it is either processed itself before v or was removed by an earlier root that also reaches v; in either case v cannot be a root. Conversely, if v is removed by a different root r then r is an earlier-priority ancestor of v. Removing upsets never destroys the reachability of two remaining vertices, because no path from remaining vertices through a removed upset can return to the remainder. Thus the conditional probability of choosing v is 1/|A_O(v)|. Averaging the root count proves (1).

In any topological order, the vertex in position i has at most i ancestors including itself. So every orientation's sum in (1) is at least H_n. For a nonedge uv one may choose a permutation with u,v consecutive and orient every edge forward; the two vertices are incomparable, so the later has strictly fewer ancestors than its position. This orientation contributes strictly more, giving strict inequality for every noncomplete graph. This is a separate short proof of the y=1 harmonic lower bound previously established by Dong et al. (2021); we claim no priority for that lower bound.

## 3. Sorted ancestor-size bound

Fix any orientation O and order its vertices v_1,...,v_n by nondecreasing ancestor sizes a_i=|A_O(v_i)|, breaking ties arbitrarily. This is a topological ordering: u preceding v in the reachability relation implies A_O(u) is a proper subset of A_O(v).

We prove

    a_i >= i-R                                              (5)

for every i. For i<r^2+r the right side is at most 1, so it is automatic. Otherwise take the last r vertices among the first i as A, and the preceding r^2 vertices as B. Some v in A has at least r neighbors in B: if all had at most r-1, their union of neighbors in B would have at most r(r-1), leaving at least r vertices anticomplete to A, contrary to hypothesis. Choose r such neighbors of v; all are ancestors of v. Let C be the prefix preceding B, of size i-r-r^2. Any nonancestor of v in C has no edge to any of these r neighbors, since such an edge would be directed forward and give a path to v. At most r-1 vertices in C can therefore be nonancestors. Counting the remaining vertices of C, the r chosen neighbors, and v gives a(v)>=|C|-(r-1)+r+1=i-R. Because a_i>=a(v), (5) follows.

For i>=r under the density hypothesis, the first i vertices induce at least delta*binom(i,2) edges. Every edge points from an ancestor to a descendant, so their edge count is at most sum_{j<=i}(a_j-1)<=i(a_i-1). Hence

    a_i >= 1+delta(i-1)/2.                                  (6)

For i<r use a_i>=1; for r<=i<=min(n,R) use (6), and for i>R use (5). The early contribution is at most r-1, the middle at most (2/delta) sum_{j=r-1}^{R-1} 1/j <= (2/delta)(1+ln(r+2)), and the late contribution at most H_n (empty ranges contribute zero). Average over orientations to obtain (2).

## 4. A sharper averaged bound from vertex extensions

Let D be the maximum degree of the complement. For each v, every acyclic orientation of G-v has at least deg_G(v)+1 extensions to G: fix a topological order of G-v and insert v before all its neighbors, between each successive pair of neighbors in that order, or after all neighbors. Orient incident edges according to the new order. These choices give distinct orientations. Iterating over deletion of any k-set S, for k<=n-D,

    a(G) >= a(G-S) (n-D)_k.                                  (7)

For a fixed S of size k and v in S, the number of orientations with A_O(v)=S is c(G[S])*a(G-S): all cross edges must point out of S, the orientation inside S must have unique sink v, and conversely these conditions suffice. Also c(G[S])<= (k-1)!, since every orientation with unique sink v has some topological ordering ending in v. Therefore the part of (1) due to ancestor sets of size k is

    (1/a(G)) sum_{|S|=k} c(G[S])a(G-S)
    <= (n)_k/[k(n-D)_k].

For the remaining contribution a_i>K in any O, the first K vertices of the sorted order are absent, since a_i<=i. For positions K<i<=K+R, each contribution is at most 1/(K+1), giving at most R/(K+1). For i>K+R, (5) bounds the sum by H_n-H_K. Combining with the small-ancestor estimate yields the first inequality in (3).

For its second inequality use (n)_k/(n-D)_k<=exp(kD/(n-D-K+1)) and (exp(kx)-1)/k<=x exp(kx) for x>=0. Summing up to K gives tau exp(tau). If R(D+1)/n->0, take K=ceil(sqrt(R*n/(D+1))). Then K/R->infinity, K/n->0, and DK/n->0. Eventually K<=n-D, so both error terms tend to zero. This proves the claimed deterministic additive asymptotic.

## 5. Fixed-density sharp constants and the near-complete regimes

For fixed p in (0,1), let lambda=-ln(1-p). Choose any 0<delta<p. For a fixed m-set, the binomial lower-tail large-deviation bound gives probability of density below delta at most exp(-I*binom(m,2)), where I=delta ln(delta/p)+(1-delta)ln((1-delta)/(1-p)). As delta decreases to zero, I tends to lambda. For any eta>0, choose delta sufficiently small and r=ceil((2+eta)log n/I). A union bound over m>=r and over pairs of disjoint r-sets shows the density and anticomplete hypotheses hold except with probability exp(-Omega((log n)^2)); for the latter use n^{2r}exp(-lambda r^2). Inequality (2) now gives limsup mu/log n <= 1+(2+eta)/I, and taking eta and delta arbitrarily small yields the fixed-p upper constant.

For q=1-p->0, with q>0 set lambda=ln(1/q), delta=1/2 and r=max(2,ceil(C log n/lambda)). Fix A>0 and take C=16(A+5). For large n, lambda>=4 ln 2. For any m>=r the probability of density below 1/2 is at most 2^{binom(m,2)}q^{binom(m,2)/2}<=exp(-lambda*m*(m-1)/8). Summing n^m times this estimate gives at most sum_{m>=r} n^{-(C/16-1)m}=O(n^{-A-3}), since m-1>=r/2. Anticomplete pairs have probability <= n^{2r} exp(-lambda r^2)=O(n^{-A-3}) as well. Since r=o(log n), (2) proves mu/log n->1.

For the stronger assertion, a vertex's complementary degree X satisfies E[2^X]=(1+q)^{n-1}<=exp(qn). Markov gives Pr(X>=2qn+L)<=2^{-L}. With L=(A+5)log_2 n and a union bound, D<=2qn+L except with probability O(n^{-A-4}). Now R=O(1+(log n/lambda)^2). Assumption (4) and R*log n/n=o(1) imply R(D+1)/n=o(1) on the good event, so (3) gives additive o(1). The bound is uniform there by the explicit choice of K and the uniform D bound.

The G(n,m) and connected-conditioning assertions follow by the binomial-mode conditioning factor at most binom(n,2)+1 and the exponentially small disconnected probability, as in the preceding dense-random theorem. Taking A>2 ensures that the bad events contribute o(1) to expectation, since 0<=mu<=n. This concludes all asymptotic claims.

## 6. Exact diagnostic and remaining questions

An independent graph-atlas diagnostic in [sims/reachability-check-agent29.py](../sims/reachability-check-agent29.py) computed f(1), f'(1) from stable partitions and compared (1) by enumerating distinct orientations from all permutations. It passed all 208 nonempty graphs of order at most 6 (21,188 orientations), including 261 exact additive bounds of (3). The proof itself does not depend on these checks.

References: Greene and Zaslavsky, *On the interpretation of Whitney numbers through arrangements of hyperplanes, zonotopes, non-Radon partitions, and orientations of graphs*, Trans. AMS 280 (1983), 97–126; Dong et al., [arXiv:1803.08658v3](https://arxiv.org/abs/1803.08658), §4 (orientation interpretation) and Theorem 4 (harmonic lower bound); Lundow and Markström, Experimental Mathematics 15(3) (2006), 343–352, Problem 2.6 and §4. The random estimates here are new candidate partial results, not an external priority assertion. The leading fixed-p coefficient is still unknown here; possible improvement requires averaging the small-ancestor contribution more sharply than the worst-case first r layers. The sparse regime also remains unresolved. No verified-count increment.
