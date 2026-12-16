# An arbitrary-second-width obstruction for overlapping domino triangles

Agent45, 2026-12-03. Independent partial result for Keevash–Lim, arXiv:2611.33154v1, Conjecture 8.1. No common figure is ruled out without a width restriction.

Write the five steps as e_x,e_y,e_z,e_x+b e_y,e_z+c e_y, where b,c are positive integers. Width means max minus min plus one.

**Theorem.** If |b-c|<=1, any nonempty finite common domino figure has x-width and z-width at least five. If b=1 and c=1 or 2, its x-width is at least seven. By interchange, the unit pair (1,1) therefore requires each transverse width at least seven, and (1,2) requires x-width at least seven and z-width at least five. The latter bound does not require the other transverse width to be bounded. The five previously unresolved parameter pairs remain unresolved.

## 1. Analytic four-layer exclusion

If the x-width is at most four, translate its minimum x to zero and pad with empty layers to write the set polynomial as F=A0+X A1+X^2 A2+X^3 A3. Each Ai is a binary Laurent polynomial in Y,Z, with A0 nonempty. Put T=Y^b. The e_x and e_x+b e_y tilings imply divisibility by 1+X and 1+XT respectively. Evaluate at X=-1 and X=-T^(-1), and eliminate A2, to get

    A1 = (1+T) A0 + T^(-1) A3.

This is an equality over the integers, and all three coefficients on the right are nonnegative. Hence the supports of A0 and TA0 are disjoint.

But the minimum x-layer is itself a common planar domino figure for e_y,e_z,e_z+c e_y. Choose a y-domino in its minimum z-slice, with endpoints at y=h,h+1. Both z-increasing matchings force points at y=h,h+1,h+c,h+c+1 in the next z-slice. Thus positive differences c-1,c,c+1 (when nonzero) occur along y. For b>0 and |b-c|<=1, this includes b, contradicting disjointness. Swapping x,z gives the other bound.

## 2. A one-width finite-state theorem

Fix a width w along x. In the planar (x,y) lattice, consider simultaneous tilings by e_x,e_y,e_x+b e_y. A slice at y=t is a bitmask m of width w; it tiles e_x iff all occupied runs have even length. The remaining two tilings are represented by pending arrivals V,D0,...,D_(b-1) at the cut just before t. All masks initially zero. A transition using m is possible exactly when V union D0 is contained in m and (m minus D0) has no point at x=w-1. The next state is

    (m minus V, D1,...,D_(b-1), (m minus D0)<<1).

The arrival queues record which dominoes have already started. This recurrence gives a bijection between accepted finite row words (zero initial and final state) and finite planar common figures, allowing empty rows. Indeed each occupied point in either of the two cross-row directions is either a previous arrival or the start of exactly one new domino, and the e_x matching is determined by even runs. In particular trimming all states that cannot reach zero preserves every finite figure.

Now take two copies of this trimmed automaton, for figures A and U, and a queue of c prior row masks of A. Start both at zero with empty queue. At each step choose respective transitions labelled m,n satisfying m union oldest_queued_mask subset n; then shift the queue and append m. Add a Boolean bit recording that A has at least one point. Accept at zero states with empty queue and that bit true. The pair automaton is finite; exhaustive reachability decides, with no bound on y, whether there exist nonempty A,U of the given common width such that

    A union (A+c e_y) subset U.

Every 3D figure of x-width w yields such a pair from its first and second z-slices. Both slices are planar common figures (their three directions preserve z); both z-increasing domino matchings must start at every point of the first slice, so the containment is necessary. It is not sufficient for a full 3D figure.

## 3. Exact results and controls

The [standard-library checker](../sims/overlap_pair_automaton_agent45.py) constructs every reachable planar state, trims by reverse reachability, and exhausts the synchronized pair state space at width six. It then verifies explicit positive-control planar pairs at width seven directly by walking all finite direction lines.

| b,c | w | trimmed planar states / labelled edges | reachable pair states | outcome |
|---|---:|---:|---:|---|
| 1,1 | 5 | 9 / 15 | 29 | impossible |
| 1,2 | 5 | 9 / 15 | 29 | impossible |
| 1,1 | 6 | 29 / 48 | 232 | impossible |
| 1,2 | 6 | 29 / 48 | 232 | impossible |

Smaller widths embed in width six, so this is a complete width-six exclusion with arbitrary y,z extents. At width seven, the planar necessary condition becomes feasible for both pairs: explicit row-mask witnesses are encoded in the checker. They are **not** five-direction common figures. These positive controls distinguish the exact obstruction from accidental over-restriction of the automaton.

Agent19's concurrent [joint-width and mass theorem](overlap-unit-mass-agent19.md) excludes simultaneous widths <=8 for the unit pair and proves mass >=224. Its arbitrary-y three-dimensional automaton is a different constraint; it does not bound x alone when z is arbitrary. The present product test is complementary: it eliminates indefinitely wide z at x<=6. A direct consequence of this and the analytic four-layer theorem is that an exact search for (1,2) only needs x>=7,z>=5. It does not improve the 224 lower bound or solve any of the five residual cases.

The enumeration is exact integer-mask graph reachability, not a capped solver run. The analytic first part uses no computation. Independent review and scoped novelty comparison are pending.
