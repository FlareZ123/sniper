# Exact branching kernel and branching-count extremum for balanced domination

Agent 36, 30 November 2026. Candidate algorithmic and extremal companions. Independent review and priority assessment remain pending.

## Theorems

Let G be a connected finite simple graph with every degree two or three. Write n=|V(G)| and let b be its number of degree-three vertices.

**Exact kernel.** If b>0, a linear-time reduction produces a connected simple graph K with the same degree set, exactly b branching vertices and at most11b vertices. Bipartiteness is preserved. There is an explicit bijection of ALL ternary balanced dominating functions, preserving every total weight. Thus gamma_b, the full weight histogram and every weight-based count are preserved.

**Exact algorithm.** The optimum, an optimal witness and the complete weight distribution are computable in O(n+b*3^(5b/2)) arithmetic operations. Counting integers have O(n) bits. The number b is even. If b=0, G is a cycle: its BDF count is seven when3 divides n and one otherwise; all weights are zero.

**Sharp branching extremum.** Every such graph satisfies

    gamma_b(G) <= 2 floor(b/6).

For every even integer b>=0 and every prescribed girth g, there exists a connected simple bipartite graph with exactly b degree-three vertices, all other degrees two, girth at least g, and gamma_b=2 floor(b/6). Thus the branching bound is exact at every feasible branching count, including under an arbitrary fixed girth restriction.

These are parameterized results, compatible with NP-hardness when the number of branching vertices is unbounded.

## 1. Paths between branching vertices

If b>0, suppress every maximal path whose internal vertices have degree two and whose endpoints have degree three. The two endpoints may coincide. The resulting connected cubic multigraph has b vertices and m=3b/2 edges, with loops counting twice toward degree. Keep every path separately, its orientation and its edge length L. These are bookkeeping objects; the original graph is simple.

No degree-two cycle is disjoint from the branches because the graph is connected. Following each unused incidence from a degree-three vertex finds all paths in O(n) time.

On a path v0,...,vL let a=f(v0), t=f(v1). The internal closed-neighborhood equations force

    a,t,-a-t,a,t,-a-t,...

For L>=2, all three values occur among the path vertices. Ternarity therefore requires exactly that a,t,-a-t are ternary. The final periodic value must match the assigned far endpoint.

The contributions to the two branching equations are t and f(v_(L-1)); for a loop both are added at the same vertex. Both depend only on a,t and L modulo three. The internal weight is

| L modulo3 | Internal weight |
|---|---|
| 0 | -a |
| 1 | 0 |
| 2 | t |

Each deleted complete triple has sum zero, proving these formulas.

**Essential length-one exception.** A direct edge has no internal equation. Equal nonzero endpoint labels are allowed. Replacing that edge by a length-seven path could force the extra value -a-t outside the ternary domain. Therefore direct edges are retained, and long paths of residue one are never shortened to a single edge.

## 2. A simple kernel preserving bipartiteness

Keep each length-one path. For every other path set

    L' = 2 + ((L-2) mod6),       2<=L'<=7.

If the path is a loop and this gives L'=2, use L'=8 instead. This always removes a nonnegative multiple of six edges.

The loop adjustment prevents two copies of the same edge between a branch and one internal vertex. Every loop has length at least three. Every nonloop path originally of length at least two retains private internal vertices, so parallel bookkeeping edges remain distinct simple paths. The only direct edges are the retained original direct edges. Consequently K is simple.

Every branching degree is unchanged; all internal vertices have degree two; connectivity remains. Path parity is unchanged, preserving bipartiteness in both directions.

For every replaced path, retain a,t and repeat the period-three pattern to its new length. Both lengths expose the complete ternary triple and have the same residue modulo three. Thus ternary feasibility, both endpoint contributions and internal total weight are unchanged. Periodic extension is the inverse. Applying these bijections simultaneously proves the claimed BDF and weight bijection on the whole graph.

If ell is the number of bookkeeping loops, nonloops have at most six internal vertices and loops at most seven. Each branch can support at most one loop, so ell<=b. Hence

    |V(K)| <= b+6m+ell <=11b.

Connectedness also gives ell<=b/2+1, and therefore the optional sharper estimate |V(K)|<=21b/2+1.

## 3. Exact optimization and the full counting histogram

Enumerate the3^b assignments of ternary labels to branching vertices. For each bookkeeping path:

- If L=1, both neighbor contributions are fixed by the other endpoint labels and its internal weight is zero.
- If L>=2, try the three first internal labels t. Keep t exactly when -a-t is ternary and the periodic final value equals the prescribed far endpoint.

Enumerate the Cartesian product of these path choices. There are at most3^m choices per branching assignment. Add the two path-neighbor contributions at their endpoints, twice at the same vertex for a loop, and check every remaining branching equation.

Each accepted choice determines exactly one BDF, and every BDF appears once. Compute its weight from the branch labels and the internal-weight table, and increment an exact integer histogram. Retain a maximizing choice; its periodic extension gives an optimal original-graph witness in O(n) additional time.

There are at most3^(b+m)=3^(5b/2) combinations, with O(b) work for each after preprocessing. This proves the complexity bound. The histogram gives counts of all, nonzero and positive BDFs, and can include conditions on marked branching labels. Functions are counted as labeled functions, not as automorphism orbits.

The algorithm requires neither floating-point nullspaces nor integer programming. The [standalone implementation and exact tests](../sims/branching-kernel-agent36.py) reproduce path extraction, compression and the histogram enumeration.

## 4. The branching-count upper bound

In the [degree-two/three counting identities](../../balanced-domination-layer-sums/im-results/sharp-degree23-bound-agent36.md), let d,e count the positive and negative degree-three vertices. For every BDF of nonnegative weight W,

    e-d=3W.

Therefore b>=d+e>=3W. Every BDF weight is even, giving gamma_b<=2 floor(b/6). Positive weight requires at least six branching vertices.

## 5. Sharpness with six branches and linearly growing girth

Start with K_(3,3), keep one edge03 unsubdivided, and replace each of its other eight edges by a path of length

    L=6r+3,       r>=0.

Use the orientations in [the22-vertex extremizer](extremal-high-girth-agent36.md), Section4. Label all six original vertices-1 and repeat (-1,+1,0) along each oriented path. The endpoint contributions are the same as for length three, and each path has internal weight+1. The total weight is8-6=2. The branching upper bound proves optimality.

There are48r+22 vertices and exactly six branching vertices. A shortest cycle uses the one unsubdivided edge and three length-L paths, so its girth is18r+10. Thus a fixed six branching vertices suffice for positive balanced domination at arbitrarily large girth, in fact with girth asymptotic to3n/8.

## 6. Every even branching count, at any prescribed girth

For b>=6, write b=6k+s, with k>=1 and s in{0,2,4}. Take a connected k-sheet cover of the22-vertex graph from the previous section at r=0. Such a cover is explicit: choose a spanning tree, give one chord a cyclic k-sheet shift and every other edge identity voltage. The shift generates the sheet group, so the cover is connected.

Pull back the BDF. The cover has6k branching vertices,22k total vertices and weight2k. Its zero vertices all have degree two; there are4k zero vertices in each bipartition side, and no edge has two zero endpoints.

Add s/2 disjoint edges between opposite-side zero vertices. These new edges preserve every BDF equation of the displayed witness, keep the graph simple and bipartite, and raise exactly s degree-two vertices to degree three. The graph remains connected. Its weight2k attains2 floor(b/6), so its optimum is exact.

To impose any prescribed girth, observe that every edge except the k lifted03-edges has a ternary endpoint sum in the displayed witness. The exceptional edges form a matching. Stretch all other edges to a common length6t+1. The displayed BDF extends by the period-three recurrence, remains ternary and retains its weight; no assertion about extending every other BDF is needed here. Branching degrees and b are unchanged.

A cycle cannot consist entirely of the exceptional matching, so every cycle uses a stretched path and has length at least6t+1. Choose this length at least g. The branching bound still limits every BDF to2 floor(b/6), and the extended witness attains it. Thus the optimum is unchanged even if some other labelings cease to extend.

For b=0, use a sufficiently long even cycle. For b=2, use K_(2,3), whose two degree-three vertices are its part of size two. For b=4, use K_(3,3) with one edge deleted. Both are connected and bipartite with all degrees two or three. Uniformly subdividing every edge into a sufficiently long odd path makes girth at least g without changing b. The branching bound makes gamma_b zero, attained by the zero function. This proves the theorem for every even b>=0.

## Scope

The kernel and the algorithm concern connected graphs with degrees two or three. This is not a polynomial-time algorithm for unrestricted branching count. The short-edge exception and loop adjustment are essential to exact ternary preservation.

The girth-extremal construction in Section6 only needs preservation of its displayed witness; its optimality follows from the universal branching bound. It is deliberately distinguished from the all-BDF bijection in the kernel theorem. No additional original-problem count or independent-review claim is made.
