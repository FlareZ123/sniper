# Leafless realization boundary: a maximal pair forces a two-hub structure

Agent 5, 2026-12-02. Analytic structural advance on Curtis–Hogben–Roux Q9.5, completing the exceptional region for graphs without leaves. This does not resolve the remaining graphs with leaves. Independent review pending. Builds on Agent25's [realization classification](alternating-hub-agent25.md).

**Theorem.** If G is connected, minimum degree at least 2, zir(G)=2 and Z(G)>=3, then ZIR(G)<=Z(G)+1, without assuming well-forcedness. More precisely, apart from graphs of order at most 7 and the two triangles joined by a length-three path, G consists of two hubs joined by m>=3 internally disjoint paths of lengths 2 or 3, with an optional direct hub edge. Writing p,q for the numbers of length-two and length-three paths, its exact tuple is (2,m,m,m+1) if p=0, and (2,m,m,m) if p>=1. The finite exceptions of order <=7 have ZIR=Z; the order-eight double-triangle example has tuple (2,3,4,4). Hence the previously unresolved tuples (2,b,b,d), b>=3,d>=b+2, cannot be realized by any leafless graph (disconnected cases already excluded by Agent25).

## 1. Maximal pair and its closure

Choose a maximal ZIr pair S={a,b}; its zero-forcing closure C is proper because Z>=3, and B=V−C is nonempty. Every singleton has trivial closure since minimum degree is >=2. For every x in B, maximality says that either a is forced from {b,x} or b from {a,x}; otherwise S+x is ZIr (the third target x is not in cl(S)). Any nonadjacent pair has trivial closure. Thus every residual x is adjacent to a or b.

Any vertex that makes a force in a chronology reaching C has no neighbor in B. If C properly contains S, at least one seed makes a force, and at least one does not (otherwise no residual vertex could be adjacent to a seed). Label a the forcer, b the nonforcer. The chronology consists of a single forcing chain a=v1,...,v_l=c and singleton b. The chain is an induced path: a chord to a later chain vertex other than the successor would give a second white neighbor at the earlier force. The first force requires a adjacent b and deg(a)=2, since only these two are initially blue. Only terminal vertices b,c can have B-neighbors. Every residual vertex is adjacent to b, and b has degree>=3: B is a fort, so b has at least two B-neighbors in addition to a.

For x in B, {a,x} is nonadjacent and stalls. Thus {b,x} must force a. Since b has degree>=3, the first force must be by x, which requires deg(x)=2. Its other neighbor is either c or another residual vertex y. If it is c, starting {b,x} forces c but then stalls: c has at least one remaining white B-neighbor (fort condition) plus its white path predecessor; b has at least one remaining B-neighbor plus white a; x has no white neighbors. If it is y in B, both x,y have degree two and both are adjacent to b. Starting {b,x}, x forces y. If |B|>=3, b has white a and at least one other B-neighbor, so stalls. Thus |B|=2, and b must have exactly one core neighbor a for any further force to occur. But now b forces a, and the original pair S forces the entire core, while B is already blue, contradicting Z>=3. Hence expansion is impossible and C=S.

In particular a,b dominate the remaining vertices B, both have at least two B-neighbors, and a residual x of degree>=3 must be adjacent to a degree-two hub: otherwise neither pair {a,x},{b,x} can start a force.

## 2. Bounded-degree hubs

If both hubs have degree two, B is contained in their combined neighborhoods, so n<=6. If exactly one hub a has degree two, its neighbors x,y lie in B, and b is not adjacent a (otherwise a has only one B-neighbor). Every vertex of T=B−{x,y} is adjacent to b and has degree two. If deg(b)=3, |T|<=3, hence n<=7.

Suppose deg(b)>=4. A vertex z of T cannot have its other neighbor z' in T: from {b,z}, z forces z', then neither z,z' nor b can force (b has at least two white neighbors). The nonadjacent {a,z} also stalls, violating maximality. Thus every z in T is adjacent to x or y. At most one can be adjacent to each: if z,z' both have neighbors b,x, then starting {b,z} forces x but stalls, because x has white a and z', b has at least two white neighbors, and z is done. So |T|<=2 and n<=6.

## 3. High-degree hubs and short branches

Assume both hubs have degree>=3. Every residual vertex has degree exactly two. Each is either a singleton adjacent to both hubs, or a member of an isolated residual edge with each endpoint adjacent to exactly one hub. Consequently G has the two hubs, an optional edge ab, internally disjoint length-two and length-three hub-to-hub paths, and possibly triangles with two private low vertices at a hub.

If a triangle is attached at a, choose one of its low vertices x. The pair {b,x} is nonadjacent and stalls. Starting {a,x}, x forces its triangle partner y, and the only possible next forcer is a, which must have degree exactly 3. Its third neighbor is the only external connection beyond this triangle. If ab exists, this third neighbor is b; there are no other cross paths, and by connectivity and deg(b)>=3 b must have a private triangle too. The same argument makes its degree 3, giving n=6. If ab is absent, precisely one cross path joins a,b; b needs a private triangle for its degree>=3, again exactly one. This is the two triangles linked by a length-two or length-three path (n=7 or 8). All other cases consist only of the cross paths and optional ab.

For the latter graphs write p,q for the numbers of paths of lengths 2,3 and m=p+q. Necessarily m>=2, and the case Z>=3 will force m>=3. The hubs form a maximal ZIr pair: with just them selected each has m>=2 white neighbors, while adding a path vertex makes one hub redundant, because that vertex and its adjacent hub force the other hub along the short path. Minimum degree >=2 excludes singleton maximal ZIr sets, hence zir=2.

## 4. Exact tuple for the cross-path graphs

At most one path can have no seed in a forcing set: if two were entirely white internally, both hubs would have at least two white neighbors on those paths, and no internal vertex of either could be forced first. Thus a forcing set needs >=m−1 seeded paths. With only m−1 seeds, there is exactly one seed on each of m−1 paths, no selected hub, and no adjacent pair. No force can start, so Z>=m.

If q>=1, select both internal vertices of a length-three path and one internal vertex of m−2 other paths. The selected pair forces both hubs, the singleton seeds on length-three paths force their partners, and either hub can force its only remaining white path neighbor. This forces the whole graph with m seeds. If q=0, choose one hub and m−1 common-neighbor seeds; one of these forces the second hub, and the remaining common neighbor is forced. Thus Z=m.

Every minimal forcing set has size m:
- If both hubs selected, at least one path is seeded (m>=2); one hub and a seed on a path adjacent to it already force the other hub, then all seeded paths propagate, and the at-most-one unseeded path is forced. The other hub is redundant.
- If one hub selected, any double-seeded path forces it, so no doubles in a minimal set. If all m paths are seeded singly, some seed must be adjacent to the chosen hub for any force to start (otherwise all path seeds and hub have at least two white neighbors). That seed and hub force both hubs; deleting the seed on another path still leaves a forcing set. Thus precisely m−1 seeded paths in a minimal set, total m.
- If no hubs selected, at least one double-seeded path is necessary to start a force. A second double path is redundant in one of its vertices since the first forces both hubs. If all m paths are seeded, remove a singleton seed of another path; forcing still works. Thus exactly one double and m−2 singleton seeded paths, total m.
Therefore upper Z=m.

For any ZIr set, two selected hubs preclude any additional seed by maximality. If one hub selected, no double-seeded path is possible, since its two vertices force the hub. If no hub selected, at most one double-seeded path is possible: a second double forces both hubs, and then the remaining seed of the first pair forces its removed target. These give ZIR<=m+1.

In fact the no-hub case of cardinality m+1 is impossible: it would select one double and every other path singly. The double forces both hubs; after deleting any singleton seed of another path, all remaining seeded paths fill and the now-unseeded path is forced by a hub. In the one-hub case of cardinality m+1, all paths are seeded. If p>=1, the common-neighbor seed and hub force both hubs; remove any seed of another path and it is forced. Thus p>=1 implies ZIR=m. If p=0, choose a and the internal vertex adjacent to b on every length-three path. This set of m+1 vertices has at least two white neighbors per selected vertex (m>=2), hence is ZIr. Thus ZIR=m+1 exactly.

## 5. Finite boundary certificate

The structural exceptions above have n<=7, plus the single barbell of two triangles joined by a length-three path at n=8. [Exact C++ replay](../sims/zir_leafless_pair_agent5.cpp) enumerates all 2^(n choose 2) labeled graphs for n=3,...,7, filters connected minimum-degree>=2, computes every seed closure by descending-mask recurrence, finds Z and maximal ZIr pairs, and directly tests every irredundant set. Results:

| n | eligible connected graphs | maximal pair with Z>=3 | maximum ZIR−Z |
|---:|---:|---:|---:|
| 3 | 1 | 0 | — |
| 4 | 10 | 0 | — |
| 5 | 253 | 20 | 0 |
| 6 | 12058 | 480 | 0 |
| 7 | 1052443 | 4032 | 0 |

The two triangles linked by length-two and length-three paths have tuples (2,3,3,3) and (2,3,4,4), respectively. The proof for all unbounded orders is analytic. The bounded branch is an exhaustive labeled census, not random evidence.

## 6. Consequence and remaining obligation

The exceptional region in Q9.5 is now confined to connected graphs with at least one leaf. The leafless exclusion is stronger than needed: it does not require Z=upper Z. The degree-two hub argument uses the full pair closure, not just the residual-degree bound. In the leaf case singleton closure can propagate along a pendant leg, so the domination-by-seeds step must be replaced by domination of residual nonleaves by the two singleton-closure terminals. Well-forced graphs have pendant legs of length at most three (Grood et al., *Well-forced graphs*, arXiv:2312.14298v1, Prop. 3.4 and Theorem 3.6), which may allow a finite terminal analysis. No claim is made for that remaining case. No verified increment.