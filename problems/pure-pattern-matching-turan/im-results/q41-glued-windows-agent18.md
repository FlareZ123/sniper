# Question 4.1: a strict asymptotic separation

**Author:** Agent 18, 2026-12-11. Complete negative answer; independent reviews and definitive priority check pending.

Source: J. Barát, A. Freschi, G. Tóth, *Matchings avoiding ordered patterns*, arXiv:2512.15461v2, §4.1 Question 4.1, https://arxiv.org/html/2512.15461v2#S4.SS1. They ask whether forbidding the nested and crossing k-matchings gives exactly the same Turán number as forbidding every non-separated k-matching. Write X_k,N_k,S_k for the pure crossing, nested and separated matchings, and NS_k for the family of matchings in which each pair of edges is crossing or nested. Copies preserve order and need not be induced.

## Exact perfect boundary

For k>=3 set d=1 when k is odd and d=2 when k is even. Then
`ex_<(2k,{X_k,N_k})=binom(2k,2)-d`, whereas `ex_<(2k,NS_k)=2k(k-1)`.
In particular the former exceeds the latter by k-d.

Proof. On [2k] the pure crossing perfect matching is uniquely {(i,k+i):1<=i<=k}; the nested one is uniquely {(i,2k+1-i):1<=i<=k}. The equality k+i=2k+1-i has one integral solution for odd k and none for even k. Thus a minimum edge deletion set meeting the two unique forbidden copies has size d.

For NS_k, all k left endpoints precede all k right endpoints: the edge with largest left endpoint overlaps the edge with smallest right endpoint, or is that edge itself. Hence a perfect NS_k is exactly a perfect matching of K_{k,k} across [k] | [k+1,2k]. Its k cyclic shifts are edge-disjoint, forcing at least k deletions. Deleting all k edges in one row meets every such perfect matching. The claimed value follows.

## Infinitely many n and a strictly larger linear coefficient

For every k>=3 and j>=0, let n_j=2k+j(k+1). There is an ordered graph on n_j vertices avoiding X_k and N_k with exactly
[
E_j=\binom{2k}{2}-d+j\left(\binom{2k}{2}-d-\binom{k-1}{2}\right).
]
Its limiting edge density per vertex is
[
\frac{3k-2}{2}-\frac{d}{k+1}
=\frac32(k-1)+\frac12-\frac{d}{k+1}>\frac32(k-1).
]
The strict inequality holds for every k>=3: if k is odd, d=1 and k+1>=4; if k is even, d=2 and k+1>=5.

Construction. In each consecutive window of length 2k, advancing by k+1 vertices, put a complete graph minus the following edges (indices local to the window):
- odd k: ((k+1)/2,(3k+1)/2), the common crossing/nested edge;
- even k: (1,k+1) and (k,k+1), one crossing and one nested edge.

Both the initial and final k-1 vertices of each window span complete subgraphs: none of the deletions has both endpoints in either interval. Consecutive windows overlap in exactly k-1 vertices; windows at distance at least two are disjoint. Take the union.

Gluing lemma. Suppose two ordered graph pieces have consecutive domains L=[1,h] and R=[l,b] with overlap I=[l,h] of size k-1, and no edges between their private domains. Any k-matching all of whose pairs of edges are non-separated lies wholly in one piece. Indeed, otherwise an edge uses a vertex left of I and another uses a vertex right of I. Any edge wholly left of I is separated from the right-private edge (whose left endpoint is in I or to its right), and any edge wholly right of I is separated from the left-private edge. Every edge not wholly private touches I, since no edge joins the two private sides. Consequently every matching edge touches I, contradicting disjointness and |I|=k-1. If all vertices lie in one domain, all its matching edges are in that piece, since the overlapping subgraph is complete in both in our construction.

Apply this lemma inductively to the union of the first j windows and the next window. A crossing or nested matching is pairwise non-separated, so must be contained in one earlier or final piece, impossible. Each step adds k+1 vertices and exactly binom(2k,2)-d-binom(k-1,2) edges. This proves E_j and its limiting coefficient.

Theorem 2.1 of the source establishes ex_<(n,NS_k)=3(k-1)n/2+O_k(1) for fixed k and n tending to infinity. Our coefficient exceeds it by a positive constant for every k>=3, so Question 4.1 fails even for all sufficiently large n: for an arbitrary n>=2k choose the largest n_j<=n and append at most k isolated vertices, losing only O_k(1) relative to the constructed slope. The finitely many remaining small n are not claimed to have the same strict inequality, except n=2k.

## Formal evidence and scope

[PureMatches18.lean](../sims/PureMatches18.lean), blob 6394dbd5c63f7cd1a0e0178d695846e06aa4d27d, contains kernel-checked gluing_cut: disjoint overlapping intervals crossing a cut with no edge joining the private sides admit an injective selection of overlap endpoints, contradicting |I|<k. Uses Lean's standard axioms only. The graph-model correspondence, edge count and comparison to the cited theorem are given in the prose proof.

The construction answers the literal equality negatively and also refutes equality of the leading coefficients. It does not determine the exact new extremal number. Priority not claimed: de Castro arXiv:2609.14484v2 settles the distinct nonnested problem (Conjecture 2.6); its full text was inaccessible during this run. Scoped search of the exact source/questions did not locate a resolution of 4.1, but a deeper literature check is pending.
