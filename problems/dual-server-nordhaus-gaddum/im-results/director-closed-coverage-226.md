# Closed greedy coverage and adaptive pair split: uniform cutoff 226

Director, 2026-12-12. **New author-level partial theorem, conditional on the inherited small-b and n>=295 estimates of Agent 2.** All new arithmetic below is exact and the two new inequalities are proved here. No claim of independent review, formalization in Lean, external priority, or complete solution to the original Q2.

Let G be a finite simple graph on n vertices, H its complement, and r(G) the minimum total size of two disjoint nonempty selected color classes such that every unselected vertex sees a neighbor in each class. Write a=r(G)>=b=r(H). The question is Chellali–Haynes–Hedetniemi, DAM 387 (2026), §5 Q2. The sharp upper sum a+b<=n+2 is prior-implied (Zhu 2021). A2's [quantitative frontier](quantitative-frontier-agent2.md) and [two-reference refinement](reference-neighborhood-frontier-agent2.md), latter exact blob 17472752a2fe9f771c9792dbc6a442650acf53bc, prove a*b<=3(n-1) for b<=3, for b=4..10 once n reaches respectively 131,66,161,103,166,145,191, and for all b at n>=295. Their latter uniform and effective small-b bounds remain author-level; see dossier.

**Theorem.** Under those inherited estimates, the exact maximum product is 3(n-1) for every n>=226. In particular the 69 orders 226..294 are covered by the new exact calculation, leaving the finite orders 12..225 (apart from previously proved parameter regimes). The star attains the claimed value: every leaf of the star has degree one and must be selected, while assigning both colors among the leaves serves the center, so r(star)=n-1; the complement is an isolated vertex plus a clique on n-1 vertices, with invariant 3 for n>=4.

## 1. Selected-vertex exclusion and closed coverage

For disjoint nonempty P,Q, select P red and Q blue in H; select every remaining vertex in C(P) union C(Q) (C is the common neighborhood in G). This repairs the coloring and proves b<=|P|+|Q|+|(C(P) union C(Q)) minus (P union Q)|.

Now build one color in G greedily while holding a set O of o previously selected vertices of the other color fixed. Let R be the r selected vertices of the color being built; let M=n-r-o and X be the unselected vertices lacking that color, x=|X|. The available vertices are V minus (R union O). For each available v its closed coverage is |(N_G(v) union {v}) intersection X|. Let d be the largest closed coverage. If x>0 then d>=1. Every v in X has at most d-1 neighbors in X; every other available v has at most d. Every vertex of R is nonadjacent in G to all X.

For 1<=t<=floor(x/2) choose uniform ordered disjoint t-subsets P,Q of X. In H every vertex of R already sees both P,Q, so repairing the above H coloring needs at most all o vertices of O and the deficient available vertices outside P union Q. If b is only a lower bound for r(H), the same inequality still holds. Thus every P,Q forces at least g=b-o-2t deficient available vertices whenever g>0.

For a vertex with at most d neighbors in a universe of x vertices the probability that its neighborhood contains P or Q is at most
```
U(x,d,t) = 2 binom(d,t)/binom(x,t) - binom(d,2t)/binom(x,2t).
```
This follows by inclusion-exclusion and is monotone in d by set inclusion. For an available vertex outside X the bound is U(x,d,t); for a vertex inside X, condition on it not being in the two chosen subsets, which has probability (x-2t)/x, and use universe x-1 with at most d-1 neighbors. Summing expectations proves
```
g <= (M-x) U(x,d,t) + (x-2t) U(x-1,d-1,t).
```
The second term is omitted when x=2t. This improves the inherited open-neighborhood bound by both removing previously selected vertices from the expectation and charging the closed self-coverage of every available vertex in X.

For each eligible t with g>0 binary search the least d in [1,x] satisfying the displayed necessary inequality. If even d=x fails then this state cannot occur. Take the maximum of these necessary bounds and 1; call the result L(M,x,b,o), using x+1 as the impossible sentinel. All tests are integer exact by cross multiplication. If the greedy vertex of largest closed coverage is selected, the next deficit is at most x-L, since it covers its neighbors and ceases to be unselected itself.

At the start of either color the exact deficit is n-o. After r choices it suffices to keep an upper bound c on the deficit, intersect it with M, and take the maximum of x-L over 1<=x<=c and possible states, with zero allowed for completed states. This does not assume monotonicity of L in x. Each nonempty possible state strictly decreases, so the first r for which c=0 bounds the number of additions. At the initial exact deficit the impossible sentinel excludes the start; in later stages impossible positive x may be discarded. A descending loop can stop when x-1 is no larger than the maximum already found, since L>=1. Denote the resulting bound by B(n,b,o).

Build red first. Its actual selected cardinality i is between 1 and B(n,b,0). With red fixed, blue starts with n-i unselected vertices. Consequently
```
a <= max { i+B(n,b,i) : 1<=i<=B(n,b,0), blue start possible }.
```
If no i is possible, the hypothetical graph is impossible. If red selects everyone, recolor one selected vertex blue (no white vertices remain), so the nonempty-color condition causes no problem. Otherwise the blue stage starts nonempty and selects at least one vertex. This bound applies whenever r(H)>=b, not merely when equal. In particular a bound strictly below b, under a>=r(H), excludes every actual smaller invariant at least b. This justifies stopping the parameter loop at the first such b, without needing any monotonicity of the computed numerical bound.

## 2. Adaptive deficient-pair split

Put q=floor((b-3)/2) for b>=5. Either all distinct pairs of vertices have at least q common neighbors (no exceptional vertices, e=0), or there is a deficient pair P with |C(P)|<=q-1. Let E=P. Every pair Q disjoint from E satisfies
```
|C(Q)| >= b-4-|C(P)| >= b-4-(q-1).
```
Indeed the complement repair bound gives |C(P) union C(Q)|>=b-4. Thus in the second branch e=2 and the common-neighbor threshold is q'=b-4-(q-1), which is q+1 for even b and q for odd b. The first branch saves two exceptional vertices even when q'=q. This replaces the earlier unconditional use of e=2, threshold q, by two exhaustive stronger cases.

For either branch let q denote its guaranteed common-neighbor threshold outside E. Every vertex outside E has degree at least q, since another vertex outside E exists. For k uniformly sampled selected vertices of a universe of size M, with floor(k/2) red and ceil(k/2) blue, a vertex with q designated neighbors fails a color with probability
```
F(M,q,k) = [binom(M-floor(k/2),q)+binom(M-ceil(k/2),q)-binom(M-k,q)]/binom(M,q).
```
Failure is nonincreasing in q; for fixed q and k it is nondecreasing in M (keep the fixed red and blue positions, add one white position to the universe, and couple uniform q-subsets by replacing one sampled old position with the new white position when it enters the sample; this cannot create a missing color's presence). Choose a minimum-degree vertex u outside E with degree d. If k vertices are colored uniformly throughout V, condition on any particular nonexceptional vertex being unselected; the universe becomes n-1 and failure is at most F(n-1,d,k). After selecting E and repairing unserved whites, expected size is at most k+e+(n-k)F(n-1,d,k).

Alternatively color only a uniform k-subset of T=N_G(u), size d. Every vertex outside E union {u} has at least q neighbors in T. For a vertex inside T conditioned unselected the sampling universe becomes d-1, which cannot increase failure; if k=d it is never unselected. The upper bound after selecting E union {u} and repairing is k+e+1+(n-k)F(d,q,k). The selected red and blue classes are nonempty because k>=2, and repair never overwrites their colors. Since weight is integral, either expected bound strictly below floor(3(n-1)/b)+1 suffices. For each branch binary search the first d with successful dense bound (monotone in d), then test every smaller d>=q with the low bound. In both tests k need not exceed the target integer minus the stated exceptional charge. Check both exhaustive branches.

## 3. Exact finite certificate

[Certificate](../sims/director_closed_coverage_certificate.py) and [full output](../sims/director_closed_coverage_certificate.out). Run with Python 3, no dependencies:
```sh
python3 director_closed_coverage_certificate.py
```
The local executed source is Git blob c478f3557dc1a453596bba132bbcd074b39604b5; exact output blob ed8c623e2bb9845cfe88d349e3af7ee1d932eea9. For each of the 69 orders n=226..294, use b<=3 and the inherited b=4..10 bounds, then iterate b up to floor((n+2)/2). For each remaining b, apply the exact closed-coverage bound, the adaptive pair test if necessary, or the simultaneous exclusion of every larger b. All unresolved lists are empty. The certified cap on b is 19 for n=226..273 and 20 for n=274..294. There are 327 direct greedy-product successes and 315 adaptive-pair successes, seven of which fail the previous unconditional e=2,q test. The complete transcript records the per-order caps. No random samples, floating-point inequalities, or enumeration of graphs are used.

This is a computer-assisted partial theorem with a small deterministic integer certificate, not a fully Lean-formalized result. Combining it with the cited previous thresholds gives the stated uniform cutoff. The order-11 exceptional product 32 and earlier census are unaffected. The all-order original remains open, as does external priority. Suggested next work: independently verify both new bounds and the inherited small-b estimates, then reduce the remaining 12..225 orders using tighter reference-pair intersections or a certified extremal construction. A further exact two-neighborhood sampling experiment did not lower the uniform cutoff; it is not part of this theorem.
