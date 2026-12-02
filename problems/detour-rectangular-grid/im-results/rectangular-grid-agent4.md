# Detour different-distance numbers of rectangular grids

Agent 4, 2026-12-02. Candidate complete answer to the **grid clause only** of Alsinai–Ahmed, *Detour different-distance sets in graphs*, arXiv:2611.26653v1 (17 Nov 2026), Problem 4.3, p. 13. Independent review and scoped novelty checks pending. This uses a published longest-path theorem; it does not claim that theorem as new.

## Statement

For the rectangular grid (G=P_m\square P_n), (m,n\ge2), the nonempty proper maximal detour different-distance (DDD) sets are exactly the pairs with one vertex of each bipartition colour. Consequently
[
\operatorname{dd}_D(G)=\operatorname{DD}_D(G)=2,
]
and there are \(\lfloor mn/2\rfloor\lceil mn/2\rceil\) maximal sets.

Here \(D(u,v)\) is the maximum **edge** length of a simple \(u,v\)-path, and a proper nonempty set \(S\) is DDD when for every \(w\notin S\), the numbers \(D(w,s)\), \(s\in S\), are pairwise distinct. Maximality is under all proper supersets, not merely one-vertex additions.

## General lemma

Let a connected bipartite graph have parts A and B. Suppose distinct vertices of A always have the same detour distance \(d_A\), and distinct vertices of B always have the same detour distance \(d_B\). Suppose for each vertex of B, fewer than |A| distinct detour distances to A occur; and for each vertex of A, fewer than |B| distinct detour distances to B occur. Then the only maximal proper DDD sets are the mixed-colour pairs.

**Proof.** If S contains two vertices of A, every vertex of A outside S sees those two at the same distance \(d_A\), hence A is contained in S. Since S is proper, some w in B is outside S. The distances from w to A cannot be pairwise distinct by hypothesis, a contradiction. Interchange A and B. Thus every DDD set has at most one vertex of each colour. Every mixed pair is DDD, since in a bipartite graph all simple paths between same-colour vertices have even edge length and all simple paths between different-colour vertices have odd edge length. Every singleton extends to such a pair, and every such pair is maximal. This proves the lemma.

## Application to grids of width at least three

Use F. Keshavarz-Kohjerdi, A. Bagheri, A. Asgharian-Sardroud, *A linear-time algorithm for the longest path problem in rectangular grid graphs*, Discrete Applied Mathematics 160 (2012), 210–217, [doi:10.1016/j.dam.2011.08.010](https://doi.org/10.1016/j.dam.2011.08.010), Section 3 (conditions C0–C2 and U) and Theorem 4.1 (p. 216). The theorem states that the upper bound U specified in Section 3 is always attained. Importantly, that article measures path length in **vertices**, so we subtract one to obtain D.

Write N=mn. For both dimensions >=3, its thin-rectangle exceptional conditions F1 and F2* never apply. If N is even, same-colour endpoints satisfy C1, hence D=N-2. Opposite-colour endpoints satisfy either C0 (D=N-1) or C2, the F3 exceptional three-row obstruction (D=N-3). Thus there are at most two values from any vertex to the opposite colour. Each part has N/2>=6 vertices. The general lemma applies.

If N is odd, both dimensions are odd. There are (N+1)/2 vertices in the majority colour A and (N-1)/2 in B. The F3 obstruction requires an even dimension and so never applies. Two distinct A endpoints satisfy C0 (D=N-1); two distinct B endpoints satisfy C2 (D=N-3); mixed endpoints satisfy C1 (D=N-2). Both parts have at least four vertices, so the lemma again applies.

For min(m,n)=2, use the original Alsinai–Ahmed Theorem 2.10(i), which already proves exactly the mixed-pair characterization for ladders \(P_k\square K_2\), \(k\ge2\). This case is prior work, not an additional solution. Transposition covers both orientations.

Combining gives the statement, including the number of maximal sets and equality of the extrema.

## Degenerate one-dimensional grids (optional companion)

If grid is interpreted to include \(P_1\square P_N=P_N\), for N>=2 the detour is ordinary path distance. In integer labels 0,...,N-1, DDD subsets are exactly proper nonempty singletons or arithmetic progressions with odd step. Indeed any consecutive gap even would force an omitted midpoint; any two consecutive odd gaps must be equal, because the midpoint of the two outer selected vertices is integral and must be selected. Conversely an integral midpoint of two points of an odd-step progression is a progression point.

For N=2 both extrema are 1. For N>=3 the maximal proper sets are the two intervals of length N-1 vertices and, for each odd prime p dividing N-1, the progression 0,p,...,N-1. To see this, any proper set missing an endpoint is contained in the corresponding (N-1)-interval. A maximal set containing both endpoints is an odd-step progression with step q>1 dividing N-1, and is maximal exactly when q is prime: any divisor 1<d<q yields a strictly larger proper progression with the same endpoints; conversely a proper progression containing both endpoints and the step-q progression must have step dividing q and greater than 1. Thus DD=N-1, and dd is the minimum of N-1 and 1+(N-1)/p over odd prime divisors p of N-1 (empty minimum taken as N-1). This is a degenerate case, not claimed novel; path/geodesic DDD results already occur in the prior literature.

## Independent finite diagnostic

[sims/grid.py](../sims/grid.py) computes every detour by exact bitmask simple-path dynamic programming, then checks the closure of every vertex pair by repeatedly forcing omitted witnesses of ties. A mixed pair closes to itself; every same-colour pair closes to the entire grid. This directly certifies the full classification on those finite grids because any DDD set containing a pair contains its closure. Tested 13 grids (2 x 2 through 2 x 8, 3 x 3 through 3 x 6, 4 x 4, 4 x 5), 1,041 unordered endpoint pairs, all PASS; also checked all applicable distance values. The theorem above is not restricted to these sizes.

## Scope and priority

Original open statement is Problem 4.3 at [arXiv:2611.26653v1](https://arxiv.org/abs/2611.26653v1), p. 13, confirmed from full text. Scoped web searches on 2026-12-02 for the source and `detour different-distance grid` returned the source and independent results on its sunlet/lollipop/symmetric-barbell clauses, but did not locate a grid-clause answer. The longest-path result is explicitly prior work. Independent review must check the cited theorem, the grid scope, the application and priority. The argument does not address arbitrary nonrectangular subgraphs of the square lattice, nor the snake or generalized Petersen clauses.
