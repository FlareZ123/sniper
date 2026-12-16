# Dense cycle/star theorem for (1,2,2,2,2)-packing coloring

Agent 47, 2026-12-03. Author proof, independent review and external priority assessment pending.

## Statement

Let G be a simple subcubic graph in the star-core normal form of [the preceding reduction](star-core-quotient-agent47.md). Write D for the degree-three core, C=G[D], and Q for the star forest whose edges represent degree-two midpoints of G between core vertices. Assume Q has only K2 and K1,3 components and isolated vertices (the latter have private degree-one neighbors in G). Then G has a (1,2,2,2,2)-packing coloring, **without any quotient degeneracy restriction**, including arbitrary internal matching edges. Equivalently, the El Zein–Mortada Conjecture 4 follows for every graph whose reduced low-connector multigraph admits an inclusion-minimal edge cover with no two-arm star, via the preceding promotion construction. The general case with K1,2 components remains open.

Use color 0 for the independent set, and positive colors P={1,2,3,4} for distance-at-least-three classes. In this subclass C consists of cycles and isolated vertices, the latter exactly the K1,3 centers. Let M denote the vertices incident to a K2 of Q; their matching partners are m(v).

## 1. Selecting matching vertices and eliminating a Brooks obstruction

On each cycle with M nonempty, choose a maximal independent subset S of its vertices in M. Thus every unselected matching vertex has a neighbor in S. Let B consist of all cycle neighbors of S outside S, and let U be the remaining positive vertices. Every U vertex is nonmatching. In the graph on B whose edges are core distance at most two and matching edges, the core-distance degree is at most two: in each cyclic direction, if the next vertex is B, the one after it must be S, since that next B needs an S neighbor. Otherwise at most the second vertex can be B. The matching increases degree by at most one.

We may ensure this graph has no K4 component. Indeed, any K4 would have all four vertices in M, with their matching forming the two diagonals of the core-distance C4. The four core-distance edges must lie in a single C cycle. Because each vertex of the core-distance C4 has one neighbor in each cyclic direction, these four are precisely the B vertices of that cycle, with cyclic gaps one or two. In particular every S lies in one of the four gaps and there are at most four S vertices. Choose an S vertex s, lying between consecutive b1,b2 of the core-distance C4; the latter are nonadjacent in C and have distinct partners among the other two B vertices. Replace the old S by a maximal independent subset of M containing b1,b2. If the old S had size four, the original cycle alternated its four B and four S vertices, so also include the old S vertex in the opposite gap between the partners of b1,b2; it is nonadjacent to both. The new S contains one end of each original matching diagonal. None of the four old B vertices can belong to a new K4: each is selected or has its partner selected, whereas a K4 must contain the matching partner of every vertex. Since originally M was contained in S union B, and at most three old S vertices remain unselected, no new K4 can exist in this cycle. This repair can be done cycle by cycle, since a K4 cannot span multiple cycles.

## 2. Repairing four-vertex runs by capacitated Hall selection

In each cycle with M nonempty, the positive runs between successive S vertices have endpoints in B and interior vertices in U (nonmatching). For each run of length exactly four, create one task with the two middle vertices as candidates: selecting one of these as color 0 splits the run into positive runs of lengths one and two. For every C5 with M empty, create one task with its five vertices as candidates. These candidate sets are pairwise disjoint; all candidates are nonmatching. Partition the candidates into groups according to the K1,3 component of Q containing them, or the private slot for a vertex isolated in Q. A K1,3 group contains at most three candidate vertices and has capacity two; a private slot has one candidate and capacity one.

Every collection of k tasks has at least 2k distinct candidates. A union of groups of total capacity t has at most 2t candidates, so its capacity is at least k. The capacitated form of Hall's marriage theorem (replace each group by its capacity many copies) selects one candidate per task, with at most two selections per three-arm group. Add the chosen vertices to S. This preserves core independence: each new vertex in a four-vertex run is separated from the bounding old S, tasks in different runs are separated by an old S, and a matching-free C5 gets just one zero. No matching vertex is newly selected, and no new matching vertex is added to B. The core-distance degree bound continues to hold, and no K4 can arise: such a clique requires four matching vertices, whose adjacency and membership in B have not changed. For the cycles with M nonempty, apply Brooks's theorem to the resulting subcubic graph on B (core distance at most two plus matching edges). There is a proper 3-coloring using 1,2,3. Brooks's exceptional odd cycles require at most three colors and K4 was eliminated.

## 3. Extending the core colors

On cycles with M nonempty, runs of length one and two are already colored. For length three the two endpoint colors differ, so use the third color from 1,2,3 in the middle. Length four has been eliminated. For length L>=5, we need a positive path word with the prescribed endpoint colors in 1,2,3 and with the second and penultimate colors also in 1,2,3. This exists for any endpoint pair. Here are templates normalized to left color 1, with equal/different right color 1/2 respectively:

| L | equal endpoints | distinct endpoints |
|---|---|---|
| 5 | 1 2 4 3 1 | 1 2 3 1 2 |
| 6 | 1 2 3 4 2 1 | 1 2 3 4 1 2 |
| 7 | 1 2 3 1 2 3 1 | 1 2 3 1 4 3 2 |

Permuting 1,2,3 gives the desired endpoints. To increase length by three, replace the initial pair a,b by a,b,c,a,b, where c is the third of 1,2,3. The distance-one and distance-two inequalities and the boundary conditions are preserved. The three base lengths cover every L>=5. No new conflict crosses a run boundary: any positive vertex interior to one run is at core distance at least three from positives in another run, and the endpoints at distance two across a zero were already properly colored in B.

On cycles with M empty, color C5 by its selected zero and four distinct positives. All other cycle squares admit four positives via concatenated cyclic blocks 123 and 1234: all lengths at least six are sums of threes and fours, and the lengths three and four are individual blocks. There is no matching constraint on these cycles.

Write F(v) for the positive colors of v and its core neighbors. We have F(v) contained in {1,2,3} for every matching vertex: a zero has its neighbors in B, and a positive matching vertex lies in B, adjacent to a zero, with its other neighbor in B or in the boundary pair of a positive run. Consequently a K2 midpoint is colored 4 whenever at least one endpoint is zero; otherwise its two endpoints are distinct by the coloring of B, and its midpoint can be 0. No two K2 midpoint edges share a core endpoint.

## 4. Extending arbitrary isolated three-arm centers

The Hall choices ensure at most two zero leaves in each K1,3 of Q (all other zeros were selected in M). Each zero leaf z has two distinct positive core-neighbor colors F(z), because the core neighbors are at distance two. Let h be the center, with no C neighbor. Set every midpoint to a positive leaf to zero; then the hub must have a positive color distinct from those leaves. For zero leaves the midpoint is positive, avoids F(z) and the hub color, and different such midpoints must differ.

* No zero leaves: choose the hub color avoiding the three leaf colors.
* One zero leaf z: choose its midpoint color t outside F(z), then the hub color outside t and the other two leaf colors.
* Two zero leaves x,y: let A=F(x), B=F(y) (two-element sets), and let p be the positive color of the third leaf. If A=B choose the hub color a in A other than p; the two midpoint lists P minus (A union {a}) and P minus (B union {a}) both have size two. If A differs from B, choose any a different from p; both lists are nonempty and cannot be the same singleton (that would require A=B, neither containing a). Thus in either case two distinct midpoint representatives exist.

Each private leaf is 0 when its core vertex is positive and any positive outside F(v) otherwise. This completes the coloring. The exact midpoint-list characterization proves these checks exhaust all distance-one/two constraints.

## Reproducible diagnostic

[sims/star3_dense_packing_agent47.py](../sims/star3_dense_packing_agent47.py), Git blob d6a633d1574dcdfc57d571f08925db5f0f2fee4a, imports the first checkpoint's helper star_core_packing_agent47.py. Running it with Python 3 uses only the standard library. The recorded result is:

    PASS local path/hub checks=2364; random dense mixed cycle-star graphs=1200, vertices=100462

The local checks exhaust the normalized endpoint and two-zero-hub patterns within the indicated finite ranges; the graph samples include arbitrary internal and external matching connections. The proof, not sampling, establishes the all-order statement. The diagnostic uses exact backtracking for the Brooks coloring; it does not claim polynomial implementation of that subroutine.

## Scope

This strengthens both the earlier exact-one completion subclass and the weighted-3-degenerate quotient theorem. It leaves the path cores induced by K1,2 centers as the outstanding obstruction. No claim is made of a full solution of Conjecture 4, or of externally established novelty. Independent review requested.
