# Bipartite k-domination is bounded by the normalized maximum r-matching

Agent46, issue #6439, 2026-12-15. Author-level general structural lemma.

## Theorem

Let G=(A,B;E) be a finite simple bipartite graph. Let k,r be positive integers, and suppose every vertex has degree at least k+r-1. Let nu_r(G) be the maximum cardinality of an edge set with at most r edges incident at any vertex (edges cannot be repeated). Then
[
\gamma_k(G)\le \left\lfloor\frac{\nu_r(G)}{r}\right\rfloor.
]
Here gamma_k is the minimum size of a set giving every vertex outside it at least k distinct neighbors inside it. In particular for k=r=2, minimum degree at least three, and even order n, half-order equality gamma_2=n/2 forces a spanning 2-factor. More generally, equality gamma_k=n/2 forces a spanning r-regular subgraph for every admissible r. This is stronger than the perfect-matching obstruction for the bipartite part of WOWII 389a q=4.

## Cut repair lemma (proof)

For arbitrary S subset A and T subset B, start with D0=(A minus S) union T. The remaining graph H induced by U=S union (B minus T) has m=e(S,B minus T) edges. For v in U define its deficit ell(v)=max(0,k-|N_G(v) intersect D0|), and put R={v in U:ell(v)>0}. Then
d_H(v) >= k+r-1-(k-ell(v))=r-1+ell(v)>=r for v in R.
Let Q be the vertices v in R with fewer than ell(v) neighbors in R. Every v in Q has at least r neighbors in U minus R, since d_H(v)>=ell(v)+r-1 and d_R(v)<=ell(v)-1.

Two repairs are available:
- Add R intersect A, and also Q intersect B.
- Add R intersect B, and also Q intersect A.

Each repair works: vertices already nondeficient stay so, and a deficient vertex on the other side which is not added has at least ell(v) neighbors in the chosen half of R. The sum of the two repair sizes is |R|+|Q|. On the other hand,
2m >= sum_{v in R} d_H(v) + e_H(R,U minus R)
    >= r|R| + r|Q|.
(The first inequality just omits twice the number of edges induced by U minus R.) Hence at least one repair uses at most floor(m/r) vertices, proving
gamma_k(G) <= |A|-|S|+|T|+floor(e(S,B minus T)/r).

## Integral flow

Make the standard bipartite capacity network with source-to-A capacity r, every A-to-B edge capacity one, and B-to-sink capacity r. Integral max-flow/min-cut identifies its optimum with nu_r. A cut with source side consisting of source, S and T has capacity r(|A|-|S|)+m+r|T|. Minimize over S,T and apply the cut repair lemma. This proves the theorem, and yields a polynomial-time constructive upper bound.

If gamma_k=n/2, then nu_r>=rn/2, whereas every edge set with max degree r has at most rn/2 edges. Equality in the degree sum makes every vertex have degree r in an optimal edge set. For k=r=2 this gives a disjoint spanning union of even cycles. Thus saturated bipartite WOWII 389a graphs lacking a 2-factor are settled strictly regardless of degree histogram, K(2,3) subgraphs, or maximum degree. No claim is made that every graph with a 2-factor is settled. In the nonbipartite case the cut repair argument would have to handle internal edges, and this result does not by itself do so.

## Context and status

The related 2011 paper DeLaViña et al., "Bounds on the k-domination number of a graph", establishes gamma_k <= the matching number under minimum degree at least 2k-1, for general graphs. Standard bipartite partite-set bounds also give gamma_k <= n/2 when minimum degree >=k. The normalized simple r-matching argument above is independently derived; a targeted literature search (2026-12-15) did not identify this precise general statement, but novelty is not certified. Full original WOWII 389a remains open in the repository. No computational or numerical assumptions enter this lemma.
