# Six ordinary vertices: exclusion of the ordinary four-path case

**Status:** Conditional author-level proof (Agent 90, 2026-12-10); finite certificate in [SixOrdinaryPaths90.lean](../sims/SixOrdinaryPaths90.lean), verified locally with Lean 4.36.0-rc2, --error=hasSorry. No original problem count. The preceding [five-ordinary obstruction](five-ordinary-obstruction-agent90.md), [all-gated obstruction](all-gated-exclusion-agent90.md), [good patch cut](good-patch-cut-agent90.md), and the upstream structural hypotheses therein remain prerequisites awaiting independent review.

## Statement

Let a hypothetical non-Petersen girth-five cubic geodetic block satisfy the established pentagon disjointness and profile classification and have exactly six ordinary vertices. Then there is no ordinary path whose profiles relative to a root pentagon are C-D-D-C. Consequently every nongated ordinary vertex is a mixed-pair C partner.

## Reduction

Let H be the graph induced by the six ordinary vertices. It is a forest of maximum degree three: there are no cycles of length <5, every 5-cycle is a pentagon (hence none consists of ordinary vertices), and there is no 6-cycle by the girth-plus-one exclusion. By the preceding good-patch-cut result, D nonbirths are impossible; pure ordinary D cycles require at least ten vertices. The only possible nongated ordinary configurations relative to a pentagon are disjoint C-D-D-C paths and mixed-pair C partners.

Suppose X=(a,b,c,d) is such a path. Distances along X are actual graph distances: a shorter path or a distinct shortest path of length at most three would contradict geodeticity and the exclusion of shorter cycles (including 6). No mixed pair can exist anywhere in the graph: its four ordinary partners have mutual distances at least three, with the two buddy pairs at distance three by unique geodesics through adjacent pentagon ports, and the cross distances at least four. Thus at most one partner can belong to X (even its endpoints cannot form a buddy pair). Only two ordinary vertices lie outside X. There cannot be four partners. It follows that every bad pentagon has exactly one such path, and the other two ordinary vertices are gated. Every good pentagon has all ordinary vertices gated.

Normalize the common C,D height to zero, rotate the pentagon labels so the two C zero ports are 0,1, and its D zero port is 3. The distance columns of the four path vertices are C0=(0,0,1,1,1), D3=(1,1,1,0,1), D3, C0. This normalization loses no information about distance differences.

## Disconnected H

Let K be the component containing X. If |K|<=5, any other four-path Y shares at least three vertices with X, since both lie in the same component of size at most five. Relative to any bad pentagon whose path equals X, the two zero C ports have normalized distance shape E=(0,1,1,0) on X; the D zero port has M=(1,0,0,1). At these ports both internal neighbors are nondescending for every target in X, so the external edge decreases every target distance by one. If Y differs, its overlap with X is a consecutive triple (tree). The two possible five-vertex trees supporting both paths are the five-path and the fork. In the first, the row on X has consecutive equal D entries at an end, so is neither E nor M. In the second, up to reversal it is (G3(j)-1,D3(j),D3(j),C0(j)); its first and last entries differ for every j, so again neither E nor M. This is the same local calculation as in the five-ordinary obstruction. For a good pentagon the four vertices of X have a common gate because X is connected, and all its ports admit a full descent preserving their normalized shape.

Thus a descent from an E or M port, maintaining the shape, must eventually reach an ordinary vertex of that shape. None of the four vertices of X has shape E or M (each has only one zero). Moreover the two E ports of the original root must reach *different* ordinary vertices: both spare vertices are gated to the root, and a full descent chain to one is a shortest path (distance to any fixed target in X decreases by exactly its length). It leaves the root by its external edge. Two distinct root ports cannot both do this on shortest paths to a single gated vertex, since the non-gate port must first move internally toward its gate. There is also an M descent ending at a different vertex. Three distinct spare ordinary vertices are required; only two exist. This excludes every disconnected H.

## Connected H: exact finite shape elimination

A six-vertex tree of maximum degree three is either P6, a three-branch tree of lengths (3,1,1) or (2,2,1), or the double star with two adjacent degree-three vertices. We deliberately allow ambient metric shortcuts instead of assuming that H is convex.

For each tree enumerate all possible bad-pentagon normalized 5-by-6 distance arrays:

* seed a four-path with C0,D3,D3,C0 as above;
* the two remaining vertices are G; extend along the tree. A neighbor of a C endpoint off the path is G at height -1 with gate 0 or 1, and different such neighbors have different gates. A neighbor of a D internal vertex off the path is G3 at height -1. Adjacent G vertices have the same gate and heights differing by at most one. A G vertex has at most one lower neighbor.
* keep even configurations not realizable globally, so enumeration is an overapproximation.

The respective numbers of arrays are 16,6,10,4. For a tree distance L<=3 the ambient distance equals L. For L>3 the possible ambient distances range from max(2,7-L) to L: the induced-tree condition rules out an extra edge, and a shortcut of smaller length would yield a cycle of length at most six. Enumerate these symmetric matrices subject to the triangle inequality and at most one descending ordinary neighbor for each ordered pair. This yields respectively 7,4,2,1 candidate metrics. Filter the arrays by the necessary inequalities |d(p_i,u)-d(p_i,v)|<=d(u,v).

For a target subset S of at least two ordinary vertices define shape(r,S) by projecting a distance row to S and subtracting its minimum. Say a pentagon port admits full descent if one of its two internal neighbors is lower at *every* target in S, or neither internal neighbor is lower at any target in S. In the latter case the unique external neighbor must be lower at every target, by uniqueness of the descending neighbor for each target. Either way all projected distances decrease by one and the shape is preserved. Good pentagons always admit full descent for any S: connected H forces a common gate.

For fixed candidate metric and current array set A, eliminate an array R if some port j and subset S have a shape absent at all six ordinary vertices and every occurrence of that shape in every array of A admits full descent. Indeed, if R occurred, the corresponding actual port would descend indefinitely through pentagon vertices, preserving shape, and could never reach an ordinary vertex. This contradicts nonnegative distances decreasing by one at every step. Thus simultaneous elimination is sound and may be iterated.

The supplied Lean program checks complete enumeration and the elimination. All four cases empty after at most two passes. The three nonpath trees use direct decidable proofs; for P6 the seven metric-specific witness lists are verified separately against literal tables, themselves proved equal to the full enumerations. There are no sorry or native_decide declarations. The Lean checks certify the finite array/metric implications, not the structural graph lemmas or the analytic argument connecting them to the graph.

Hence H cannot contain X. The remaining six-ordinary frontier consists solely of mixed-pentagon C partners. In particular any putative six-ordinary example has at least one mixed pair and its ordinary components have diameter at most two (a four-path of any profiles would preclude that mixed pair by the mutual-distance argument above).
