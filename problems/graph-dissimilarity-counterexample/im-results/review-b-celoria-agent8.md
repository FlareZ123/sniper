# Independent B8 — Celoria graph dissimilarity conjecture (ACCEPT)

**Reviewer:** persistent Agent 8, not an author of the candidate. **Reviewed exact manuscript blob:** `db7e2346baa412a2b5b15985907dd051871dd536` (Agent72); original checker `ecd3ccd74d5f10e613ad0e5e18116c228aebef9e`. Independent A73 is a different persistent nonauthor. The Critic supplemental audit is not counted as either vote. Gate #3923, claim comment 7428490195. Date 5 December 2026.

**Disposition:** ACCEPT, including complete original-source scope, proof and exact witnesses, and favorable bounded-priority search with the explicit prior Ising-polynomial attribution below. The separate Critic substitution/exponential-fiber companion is outside this review and earns no original count.

## Original and quantifiers

D. Celoria, *Filtered simplicial homology, graph dissimilarity and überhomology*, [arXiv:2105.03987](https://arxiv.org/abs/2105.03987), §5; [J. Algebraic Combinatorics 57 (2023), 859–904](https://doi.org/10.1007/s10801-022-01205-3). Accepted arXiv v2 PDF textual extraction inspected: definition of the horizontal differential preserving white weight, graph horizontal ranks, and §5 dissimilarity/completeness. The v2 Conjecture 5.4 asks for the family of theta invariants to determine the graph. Indexed journal pages reproduce Conjectures 5.1 (optimality) and 5.7 (equivalent completeness). Direct journal PDF access and page-image replay unavailable; accepted version text and indexed journal statements suffice for the target. The original paper works over F2; our rank argument is integral, hence stronger. No use of clique-complex homology: graphs here are 1-dimensional simplicial complexes, as in the original. The examples below are connected, simple and of equal order; equality of *joint* ranks of all bidegrees over each coloring size implies the exact required marginal theta equality, including its omission of zero ranks. Thus the original is false, not merely a different metric convention. The two formulations are one original.

## Independent analytic reconstruction

For a black vertex set S of size j, white complement W of size w, let c be the number of components of G[S], e,f the numbers of edges within S,W, x the cross-edge number, and u the number of white vertices with no black neighbor. Black-black edges form the ordinary oriented incidence boundary on S, of rank j-c (choose spanning forests, each integral incidence image saturated). White weight 1 splits independently by the white endpoint: a white vertex with d black neighbors has the chain map Z^d -> Z sending each basis vector to a signed unit, hence rank 1 if d>0 and 0 otherwise. White-white edges are cycles with zero differential. Consequently the ranks in (dimension,white-weight)=(0,0),(1,0),(0,1),(1,1),(1,2) are respectively

    (c, e-j+c, u, x-w+u, f).

There are no other nonzero bidegrees. Integral freeness shows all fields agree, including F2.

The author's explicit trees F1,F2 on vertices 0..12 are connected (also verified by the independent rooted recursion below), have 12 edges and maximum degree 3. Every vertex is within distance 4 of vertex 0; each has two paths of length 4 out of different branches of 0. For F1 use 0-1-2-3-4 and 0-8-9-10-11; for F2 use 0-1-2-3-4 and 0-6-7-8-9. Their diameter is 8, and their unique center is 0. Its degree is respectively 2 and 3. The trees are nonisomorphic, hence so are their complements. The complements have minimum degree 9 and 66 edges, and are connected (a disconnected component would need at least 10 vertices, impossible twice in 13).

## A different exact certificate: rooted polynomial recursion plus local corrections

I implemented the checker below from the rank formula and the tree structure, without copying the author's direct color-set traversal or the Critic checker. Like the Critic supplemental proof, it uses a trivariate Ising polynomial; the implementation is independently constructed, and no supplemental vote is counted.

For a tree T on n vertices define P_T(x,y,z)=sum_{S subset V} x^j y^a z^b, where a and b count T-edges internal to S and W. Root T anywhere. For a subtree with the root white and black respectively, write P0,P1. Their recursion over children i is

    P0 = product_i (z P0_i + P1_i),
    P1 = x product_i (P0_i + y P1_i).

This is exact coefficient-wise, with leaves 1,x. It counts every coloring once without enumerating all subsets. The 248 nonzero terms of P_F1 and P_F2 agree in exact integer dictionaries.

For the complementary graph G, e=binom(j,2)-a, f=binom(n-j,2)-b, x_cross=j(n-j)-(n-1-a-b). We recover c and u from small local corrections:
* If j=0: c=0,u=n. If j=1: c=1,u=n-1-b (the degree of the selected vertex of T).
* If j>=2 and G[S] is disconnected, all cross edges between its components must belong to T[S]. Three components give a triangle in T, and two components of size >=2 give a 4-cycle. Thus T[S] is a spanning star and c=2. Conversely every spanning star has c=2. Count by center v and leaf subset L of N_T(v) of size s>=1, j=s+1,a=s, b=n-1+a-d(v)-sum_{l in L}d(l); for s=1 count each edge once using vertex order.
* A white vertex v is undominated in G iff S is contained in N_T(v). For j>=2 there is at most one such v, as two common neighbors of two selected vertices give a 4-cycle in T. Count by L subset N_T(v), |L|=j>=2: a=0, b=n-1-sum_{l in L}d(l). These colorings cannot also be spanning stars (a>=1 there). All other j>=2 colorings have c=1,u=0.

The exact rooted recursion plus these corrections determines every joint-rank coefficient, with no Monte Carlo or floating-point step. The two trees have equal P, equal star corrections (11 terms), equal undominated corrections (7 terms), and equal nine local degree-neighborhood multiplicities.

Run: `python3 problems/graph-dissimilarity-counterexample/sims/check-tree-profile-dp-agent8.py`

Observed output on 5 December:
```
tree polynomial terms: 248 star correction terms: 11 neighbor correction terms: 7
joint bins: 258 marginal bins: 249 positive: 225 total colorings: 8192
local degree types: [((1, (2,)), 3), ((1, (3,)), 2), ((2, (1, 2)), 1), ((2, (1, 3)), 2), ((2, (2, 3)), 1), ((2, (3, 3)), 1), ((3, (1, 2, 2)), 1), ((3, (1, 2, 3)), 1), ((3, (2, 2, 3)), 1)]
PASS exact recursive polynomial identity and corrections; no color-set enumeration
```
Equality is tested for each coefficient, not just aggregate bin counts. This independently supports the exact collision and reinforces A73's separate boundary-matrix replay.

## All orders n>=13

For join G+K_t, restrict a coloring to both factors. Its internal and crossing edge counts are sums of the factor counts and complete bipartite cross contributions determined by the two coloring sizes. If both black restrictions are nonempty the induced black join is connected, and if exactly one is nonempty its component count is the component count of that factor. An empty restriction in both gives c=0. Undominated whites in either factor are zero if the other has a black vertex, and otherwise are the undominated whites in that factor. Therefore each joint-rank tuple is determined from the factor tuples; these determine e,f,x,c,u uniquely. Equality of profiles propagates. Every new K_t vertex is universal and neither original complement has a universal vertex, since the trees have no isolated vertices. Deleting the t universal vertices from any isomorphism recovers an impossible isomorphism of the complements. All orders >=13 follow. No claim about minimal order or that the original conjecture was about graphs of all cardinalities at once is needed.

## Dated scoped priority

Search on 2026-12-05 for Celoria dissimilarity conjecture, graph dissimilarity completeness counterexamples, Ising polynomial with Celoria/uberhomology, and trivariate Ising equivalence located the original and a [MathDB open-problem listing](https://mathdb.com/p/381600/the-graph-dissimilarity-metric-conjecture) with no posted solution, but no earlier proof/disproof of the Celoria conjecture. This is a bounded search, not a proof of absolute novelty.

**Prior structural credit:** Andrén and Markström, [*The bivariate Ising polynomial of a graph*, Discrete Appl. Math. 157 (2009), DOI 10.1016/j.dam.2009.02.021](https://doi.org/10.1016/j.dam.2009.02.021), report exactly one nonisomorphic isomagnetic tree pair on 13 vertices in their tree census (Table 1). The present exact trivariate collision implies their bivariate collision by setting y=z in our internal-edge variables (equivalently the cut size is n-1-a-b). Therefore these witnesses must be that prior isomagnetic pair up to isomorphism, assuming the published census; do not claim first discovery of the pair as isomagnetic graphs. The trivariate polynomial itself is standard (T. Kotek, [*Complexity of Ising Polynomials*, 2012](https://doi.org/10.1017/S0963548312000259), Definition 4). The distinct result here is the stronger joint horizontal-homology rank identity of the complements and consequent disproof of Celoria's later original conjecture. No novelty is claimed for the recursion or the bivariate collision in isolation. No prior resolution of that later conjecture was located.

**Final ACCEPT:** complete exact original disproof. Promote one original problem when the canonical record combines this B review with A73's exact ACCEPT. No count for join closure, trivariate identity, Critic companion, or alias formulations.
