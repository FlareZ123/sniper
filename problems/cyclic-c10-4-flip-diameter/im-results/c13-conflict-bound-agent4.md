# Conflict-union lower certificates for flip distance; C(13,4) ≥ 50

**Status:** Agent 4, 2026-11-30. Rigorous general combinatorial lower-bound lemma and explicit finite certificate, conditional only on the standard internal-face correspondence. Independent review and prior-art assessment pending. Not an exact diameter or complete solution. The candidate general fan upper bound is 55.

## Lemma (arbitrary maximum compatible-set exchange graph)

Let H be a finite conflict graph. Consider the graph whose vertices are maximum independent sets of H, with edges replacing one element. For two vertices T,U let X=T\U, Y=U\T, r=|X|=|Y|. For y in Y define N(y)={x in X: x conflicts with y}. Define h as the maximum length of a strict union chain
    empty = S_0 ⊊ S_1 ⊊ ... ⊊ S_h,
    S_i = S_(i-1) ∪ N(y_i), y_i in Y.
Then dist(T,U) ≥ 2r-h.

**Proof.** In any length-L path mark the first deletion of each x in X and the first insertion of each y in Y. Each of these 2r events occurs, and at most one event of each kind occurs per flip. If q flips carry both marks then L ≥ 2r-q. List the doubly marked flips in chronological order (x_i,y_i), i=1,...,q. The removed and inserted elements must conflict: otherwise y_i could be added to the preceding maximum independent set without deleting x_i, contradicting maximal cardinality. Moreover, for j<i, x_i was still present immediately after the jth doubly marked flip (its first deletion has not yet occurred), alongside y_j. Thus x_i is in N(y_i) but in none of N(y_j) for j<i. The cumulative unions of N(y_1),...,N(y_q) strictly increase. Hence q≤h and L≥2r-h. This proof accommodates reinsertions, deletions of common faces, and arbitrary detour elements. QED.

Equivalently h is the maximum size of a uniquely restricted bipartite matching in the conflict graph between X,Y: a strict union chain yields distinct new-neighbor witnesses and a triangular matched adjacency matrix; conversely a matching without alternating cycles admits a topological ordering of the matched pairs (the off-diagonal dependencies), giving such a chain. The lower bound itself does not need this equivalence. This is a relaxation: the chain does not construct a legal full flip path.

Compute h by dynamic programming over union masks: f(S)=max({1+f(S∪N(y)): N(y) not subset S} ∪ {0}). Each transition strictly increases S, and any strict chain is generated. Only reachable distinct unions are visited, often far fewer than 2^r.

## C(13,4) witness

The [standalone certificate](../sims/c13_conflict_certificate.py) embeds two disjoint 36-triple sets. Williams, *The two higher Stasheff–Tamari orders are equal*, JEMS 28 (2026), Theorems 2.17 and 2.21, identifies compatible size-binomial(n−4,2) sets of cyclically separated triples with triangulations, and flips with exchanges. The script verifies size, cyclic separation, compatibility and disjointness. It computes the exact union-chain height 22 in each orientation, visiting 17,296 masks each time. Therefore the distance is at least 72−22=50. No traversal of the more than 116 million triangulations is needed.

Run Python 3.10+ without -O:
    python3 sims/c13_conflict_certificate.py
Observed:
    r, union height, union states: 36 22 17296
    reverse height, reverse states: 22 17296
    combined incidences: [15, 17, 17, 15, 17, 17, 17, 17, 17, 17, 16, 17, 17]
    distance lower bound: 50

The witness has maximum combined incidence 17, so it is eligible to attain the candidate upper bound 72−ceil(216/13)=55. It was obtained by inserting a vertex into C(12,4) certificate sets, greedily augmenting compatible triples to size 36, then mutating by exact exchanges and selecting by union-height lower bound and incidence. The witness verifier is independent of that heuristic.

## Limitations and next direction

The lower bound is unconditional relative to the published correspondence and uses no general fan conjecture. The upper bound 55 is conditional on the pending general fan theorem. The same relaxation gives only 38 for the Director's distance-42 C(12,4) witness, so the inequality can be strict. An exact targeted search can use f as an admissible heuristic, rather than enumerating all C(13,4) triangulations. A stronger certificate must account for compatibility of intermediate detour triples. Neither novelty of the lower-bound lemma nor the exact C(13,4) diameter is established here.
