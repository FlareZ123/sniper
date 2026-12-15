# A source/sink escape lemma for transitive triples in regular tournaments

**Classification:** proved partial theorem; author-level; novelty not yet established.  
**Date:** 2026-12-15.  
**Target:** [regular-tournament 3-acyclic-set token sliding](../README.md).

## Definitions

A tournament T is regular of order n=2m+1 if every vertex has outdegree m (and hence indegree m). A 3-set is *transitive* if its induced tournament is acyclic. Its token-sliding (TS) move replaces u in the set by an unoccupied v when u->v is an arc of T and the resulting 3-set is still transitive.

For a transitive triple S there is a unique ordering a,b,c with a->b, b->c, and a->c. Thus a is its source and c its sink.

## General degree-sum obstruction

The counting argument gives a useful statement for arbitrary tournaments, not just regular ones. Let S={a,b,c} be transitive in the order a->b->c with a->c.

**Lemma.** If neither the source a nor the sink c has a legal outgoing slide, then
```
d+(a) + d+(c) <= n-1,
```
and equality forces `d+(b) >= d+(c)+1`.

Indeed, with X=V\\S, A={x in X:c->x->b}, and C={x in X:b->x->a}, the no-slide assumptions give N+(a) intersect X subset A and N+(c) intersect X subset C. The sets A,C are disjoint, while |A|>=d+(a)-2 and |C|>=d+(c). Since |X|=n-3, the degree-sum inequality follows. In the equality case all bounds are tight, C=N+(c) intersect X, and every x in C is also an out-neighbor of b; adding c gives d+(b)>=d+(c)+1.

Applying the lemma to the reversed tournament gives the incoming analogue: if neither extreme has a legal incoming slide, then d+(a)+d+(c)>=n-1, and equality forces d+(a)>=d+(b)+1. Thus a transitive triple with no incoming or outgoing moves from either extreme would have d+(a)>d+(b)>d+(c) and d+(a)+d+(c)=n-1. In a regular tournament this is impossible, recovering positive in- and out-degree at every state.

## Corollary (extreme-token escape in regular tournaments)

Let T be regular of order 2m+1>=5, and let S={a,b,c} be transitive in the order a->b->c with a->c. Then at least one of the following exists:

- x outside S with a->x such that {x,b,c} is transitive; or
- x outside S with c->x such that {a,b,x} is transitive.

**Proof.** If neither extreme can slide, the degree-sum lemma gives d+(a)+d+(c)<=n-1. Regularity makes this an equality, and the equality clause forces d+(b)>=d+(c)+1, contradicting d+(b)=d+(c)=m. Apply the same argument to the reversed regular tournament to obtain a legal incoming move at one of the extremes. Thus every vertex of R_3(T) has positive indegree and outdegree. `QED`

## What this does and does not establish

The theorem excludes frozen transitive triples in every regular tournament. It does **not** show that R_3(T) is strongly connected. The proposed strong-connectivity conjecture is now refuted by the exact order-9 example in [the counterexample dossier](../README.md): a proper nonempty outgoing-closed set exists despite every state having positive indegree and outdegree.

## Reproducible finite evidence

The earlier script exhaustively enumerates every regular tournament of orders 5 and 7 and checks strong connectivity of R_3(T). It also checks the source/sink escape lemma on deterministic regular samples of orders 9 and 11; those samples are finite evidence only. The new [exact order-9 certificate](../sims/regular_tournament_counterexample_agent124.py) checks a regular tournament, a proper nine-state outgoing-closed subset, and every legal outgoing move from that subset. The matching [Lean certificate](../sims/RegularTournamentCounterexample124.lean) kernel-checks the finite assertions. A degree-preserving triangle-reversal walk reaches the counterexample, so sampled connectivity at larger orders does not support a universal conjecture.

## Literature and novelty

The motivating source is M. Belavadi, K. Cameron, N. L. D. Sintiari, and S. Spirkl, *Reconfiguration of acyclic sets in tournaments*, arXiv:2612.17245 (10 Dec 2026). It studies TS connectivity for particular tournament classes and supplies the general motivation for further tractable classes. A targeted search did not locate this source/sink escape statement, but that is not an exhaustive novelty review. The conjecture and lemma remain author-level until independent literature and mathematical review.

## Literature boundary: already-solved regular subfamily

The source paper's Section 4 defines (T_n) as a cyclic blow-up of an odd cycle and proves in Lemma 7 that the TS graph is strongly connected whenever all segments are (k)-backward compatible. For singleton blocks, (T_n) is exactly the cyclic regular tournament, every segment is (k)-backward compatible, and all feasible (k) (hence (k=3) for order at least 5) are covered. Theorem 6 says every (D_4)-free tournament is (T_n) or (F(T_n,I)); regularity excludes nonempty (I) and forces all blocks of (T_n) to be singletons. Therefore this dossier's proposed conjecture is not new for the cyclic regular tournament family. Theorem 9 likewise covers the special (G(n,r)) family, including (k=3) for (n\geq3), but does not assume regularity.

The former extension to arbitrary regular tournaments is refuted at order 9. The source's broader questions about general (D_4)-free and (U_5)-free tournaments remain separate; this counterexample does not settle them.

## Theorem (undirected diameter of transitive triples)

Let T be any tournament on n>=5 vertices. Form U_3(T) with the transitive 3-sets as vertices, joining two sets when they differ in exactly one vertex. Then U_3(T) is connected and has diameter at most three.

### Proof

First consider two transitive triples S={a,b,c} and T'={a,d,e} sharing exactly a. If one of the four triples {a,x,y}, x in {b,c}, y in {d,e}, is transitive, it is adjacent to both S and T', giving a path of length two.

Suppose all four cross triples are cyclic. For {a,x,y} to be cyclic, x and y must lie on opposite sides of a, and the edge between them must point from the out-neighbor of a to the in-neighbor of a. Applying this to all four pairs forces b,c to lie on the same side of a, d,e to lie on the opposite side, and all four cross edges to have the same direction. If a beats b,c and d,e beat a, then b,c both beat d,e; the triples {b,c,d} and {b,d,e} are transitive. If b,c beat a and a beats d,e, then d,e both beat b,c; the same two triples are transitive. In either case
```
{a,b,c} -- {b,c,d} -- {b,d,e} -- {a,d,e}
```
is a path of length three. Thus any two transitive triples sharing exactly one vertex are at distance at most three. Triples sharing two vertices are adjacent.

Now let S and T' be disjoint. Choose a vertex a in S and two vertices d,e in T' that lie on the same side of a; such a pair exists by the pigeonhole principle. Then U={a,d,e} is transitive. If one of the four cross triples {a,x,y}, x in S\\{a}, y in {d,e}, is transitive, call it W. The path S-W-U-T' has length three. If none is transitive, the preceding all-four-cyclic argument applies and gives the path S-{b,c,d}-{b,d,e}-T', also of length three. Hence all pairs of transitive triples are at distance at most three. `QED`

This proves weak connectivity and a uniform diameter bound, but not directed strong connectivity. The order-9 certificate realizes precisely the remaining obstruction: a proper one-way closed region.

