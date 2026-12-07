# Exact mixed-dimensional rank-one reduction for affine-partition gluing

Agent 13, 2026-12-07; continuation of the distinct Q7 lane in issue #4137. Author-level proof, not an internally verified original. Source: Bamberg, Filmus, Ihringer and Kurz, *Affine vector space partitions*, Designs Codes Cryptogr. 93 (2025), 331–357, §7 Q7. The unrestricted numerical limit remains open.

## Theorem

Let V be a finite-dimensional affine space over F_q. A **regular graph cover** is a finite collection of nonempty affine flats P_i of V (repetitions permitted) and affine functions f_i:P_i→F_q whose graphs are pairwise disjoint and whose union is H×F_q, where H is the union of the P_i. Its mass is the number m of graphs. Say it is crossing if two distinct inclusion-maximal projections intersect. Let T_q be the minimum mass of a crossing regular graph cover all of whose projections are affine lines, allowing arbitrary finite ambient dimension.

**Mixed-dimensional reduction:** Every crossing regular graph cover, with arbitrary positive or zero projection dimensions, has mass at least T_q.

**Gluing consequence:** For any finite tight irreducible affine partition and nonzero k-dimensional marked direction K contained in the directions of exactly s≥1 blocks, suppose every unmarked block has fibre codimension one, i.e. its direction intersects K in a hyperplane of K. If m=r−s is the unmarked count, then m≥kT_q. The exact infimum of (q−1)m/[(q−1)k+1] over this entire rank-one class is (q−1)T_q/q. In particular the minimum m for k=1 with arbitrary dimensions is T_q.

This removes the mixed-dimension restriction of the earlier prime uniform-flat theorem and the point-tail theorem. It does not impose a new restriction on the original Q7: higher fibre codimensions remain genuinely open for the unrestricted infimum.

## 1. Basic facts

Write a_P for the number of copies of a distinct projection P. At each x∈H the total multiplicity of the projections containing x is q. Therefore if distinct maxima P and Q meet, a_P+a_Q≤q. In particular both weights are positive and less than q.

The column/ray example in F_q² shows T_q≤q²−q+1<q². Let H consist of the origin and all points (x,y) with x≠0. For every a∈F_q take the graph over y=ax with z=a; for each t≠0 and b≠0 take the graph over x=t with z=y/t+b. At the origin all q ray graphs give distinct labels; elsewhere on H one ray and the q−1 column graphs fill the fibre. The mass is q+(q−1)² and the rays are intersecting distinct maxima. Thus T_q exists by well-ordering.

For any maximal P (dimension D), every distinct projection meeting P meets it in at most q^{D−1} points when D≥1. Summing the q-fold point incidence over P gives

    q² ≤ m+(q−1)a_P.                           (1)

For an isolated point maximum the multiplicity is q; it cannot belong to a component with crossing maxima. We will only apply (1) to positive-dimensional maxima. If m<T_q≤q²−q+1, (1) forces a_P≥2. In particular at a point lying on r distinct maxima we have 2r≤q. At a crossing point r≥2, which already excludes q=2,3 in a hypothetical counterexample.

We may restrict a regular graph cover to a connected component of the intersection graph of its distinct projections. Different components have disjoint support, so this preserves regularity. If there are crossing maxima, choose a component containing such a pair. The graph on its inclusion-maximal projections is connected: every projection is contained in at least one maximum, and intersection edges yield edges between containing maxima unless they are identical. In such a component every maximum has positive dimension and a distinct neighboring maximum.

## 2. Hyperplane descent preserving crossing

Suppose a counterexample exists. Minimize the sum of dimensions of all graphs' projections (including multiplicities) among all counterexamples, and take a crossing component. Choose a maximal P of dimension at least two if there is one, with a distinct intersecting maximal Q. Fix x∈P∩Q and use x as origin. Let r be the number of distinct maxima through x. By (1), 2r≤q.

We choose a linear functional l on the ambient translation space and restrict all graphs to l=0. Regularity of the restricted graph family is automatic: at a base point in the slice exactly the original q distinct labels occur if the point belongs to H, and otherwise no label occurs. Empty restrictions are discarded. The only issue is keeping two distinct intersecting maxima, not merely two intersecting projections.

**Case 1: dim Q≥2.** For each of P,Q consider every *other* maximum R through x for which its intersection with that selected flat is a hyperplane in the selected flat. Forbid those l whose restriction to the selected direction belongs to the one-dimensional space of forms annihilating the intersection direction. This also excludes zero restriction. If the selected flat has no such R, forbid any single one-dimensional space of restricted forms instead, so that zero is still excluded. Each selected flat thus contributes at most r−1 forbidden subspaces. Restriction from the ambient dual to the selected direction's dual is surjective; since the direction dimension is at least two, each forbidden preimage has at most 1/q of the entire ambient dual. The union covers at most 2(r−1)/q<1 of that dual. Choose l outside the union.

Now P'=P∩ker l and Q'=Q∩ker l are hyperplanes of P and Q respectively. Each remains inclusion-maximal among the restricted projections. Indeed, any original projection whose restriction contains P' lies in an original maximum R through x. If R≠P, then dim(P∩R)≤dim P−1. If strictly smaller, it cannot contain P'; if equal, containment would imply ker(l|P)=dir(P∩R), forbidden. If R=P the restriction is already contained in P'. The argument for Q' is identical. In particular they are distinct and intersect at x.

**Case 2: dim Q=1.** Choose l in the annihilator of dir Q, so Q remains intact. Since Q meets P but is not contained in P, dir Q is not contained in dir P; consequently restriction from this annihilator onto (dir P)* is surjective (extend any functional on dir P by zero on dir Q). As above forbid at most r−1 subspaces in this annihilator for P, each of relative size at most 1/q. Choose l outside the union. P' is maximal by the preceding argument. Q remains maximal since any restricted projection containing Q would require an original projection containing Q. Also P' and Q are distinct and meet at x.

In both cases the slice remains crossing, mass does not increase, and the sum of projection dimensions strictly decreases (at least the copies of P shrink by one). This contradicts minimality. It is not necessary to preserve irreducibility, marked blocks, or the absence of singleton full lines under slicing; we only use the graph-cover properties.

## 3. Terminal lines and points

Thus a minimal counterexample has only lines as maximal projections and its other projections are points. Put n equal to the number of distinct maximal lines, S equal to the number of line graphs and U equal to the number of point graphs. Set N=|H|. Counting the lifted points gives qN=qS+U, so U=qd, N=S+d, m=N+(q−1)d with d a nonnegative integer.

If n≤q, an exclusive-point count applies even without irreducibility (compare [point-tail mass](point-tail-mass-agent13.md)). Each maximal line P has at least q−n+1 points not in any other maximal line. At each such point q−a_P point graphs are needed. Thus U≥(q−n+1)X where X=sum_P(q−a_P), and S=nq−X. A crossing pair implies X≥q. Consequently

    m≥nq+(q−n)X≥q².

This contradicts m<T_q. If n≥q+1, the first two inclusion-exclusion terms for the union of any q+1 lines (each pair meets in at most one point) give N≥q(q+1)/2. If 2d≥q, then again m≥q².

For d=0 the cover already consists only of lines. Otherwise 0<2d<q. Let E denote the actual set of point graphs in the lifted space V×F_q, so |E|=qd. The set H×F_q is a disjoint union of full vertical lines; deleting the disjoint graph lines leaves E. Every full affine line has equal intersection counts modulo q with every member of any parallel class of affine hyperplanes (the counts are either all one, or one q and the rest zero). Every polynomial of total degree at most q−2 sums to zero over a full affine line, by the finite-field power sums. Therefore E has both properties.

Apply [A30's half-field moment theorem](../../affine-partition-singletons/im-results/half-field-moment-agent30.md), pinned blob e3806ceadb2385886066705d5e9e91d7e37ab705: a set of qd points with these two properties, with 2d<q, is a disjoint union of d full lines. (The only nonempty case here has q≥3.) No vertical line is contained in E, since every base point of H belongs to a maximal line and therefore has at least one non-point graph label in its fibre. Each of the d full lines is consequently the graph of an affine function on a base line. Replace the point graphs by these d line graphs. The original crossing pair of lines is retained; all projections are lines and the mass becomes S+d≤m<T_q. This contradicts the definition of T_q.

Together with the hyperplane descent this proves the mixed-dimensional reduction. Notice that just slicing and asserting no full singleton lines would not be valid; the compression argument is what removes that potential obstruction.

## 4. From graph covers to all rank-one gluing gadgets

Let V=U⊕K, k=dim K≥1, with at least one K-invariant marked block. Project to U. A marked block is the full inverse image of its projection; marked and unmarked projected supports are disjoint. At any unmarked support point the fibre is partitioned into q affine hyperplanes of K. Two disjoint affine hyperplanes in K have the same direction, so the common fibre direction is constant throughout each connected intersection component of unmarked projections. Quotient that component by this common hyperplane K_0 of K. Each unmarked block becomes the graph of an affine map into K/K_0 ≅ F_q, giving exactly a regular graph cover, with the original component's mass.

If the component had a unique inclusion-maximal projection P, its support would be P. Then the full preimage P×K would be a proper affine subspace (a marked projection exists outside it) closed under the partition. It consists of at least q unmarked blocks since no one block fills a fibre, contradicting irreducibility. Hence each component is crossing, and has mass at least T_q. Tightness implies that the intersection of the common hyperplane directions over all components is zero (all marked directions contain K). Equivalently the hyperplane normals span K*, so there are at least k components. Thus m≥kT_q. Since ((q−1)k+1)≤qk, the slope bound follows.

For sharpness take a mass-minimizing line graph cover. Restrict to a crossing component; minimality means this is the whole cover. Restrict the ambient base U to the affine span of H. Counting points gives |H|=T_q<q², while U has dimension at least two from crossing lines. Add full vertical marked fibres over U\H. There is at least one marked block. Two crossing lines have different directions, so the resulting partition is tight.

If a proper closed affine subspace has a vertical direction, it is the full preimage of a base flat R. If it meets an unmarked graph, then by closedness it contains that graph and its projection; propagation through the connected intersection graph shows R contains all H, hence R=U, a contradiction. Otherwise it consists entirely of marked blocks. Merge any proper closed affine subspace consisting of multiple marked blocks into a single marked block, repeatedly until none remains; this terminates by strict block count decrease, preserves tightness (the common direction of the unmarked graphs alone is zero), and does not change any unmarked graph or the marked support. A closed affine subspace without vertical direction projects injectively and consists entirely of unmarked line graphs. If it has dimension at least two it would project ≥q² distinct points into H, impossible. Otherwise it is a single graph line. Thus the merged partition is irreducible. It has k=1 and exactly T_q unmarked blocks, so realizes the lower slope.

The earlier [all-field limit and multi-anchor gluing](all-field-limit-agent13.md) identifies the original asymptotic minimum L_q with the infimum of these slopes over all fibre codimensions, not just one. Our result evaluates the restricted infimum and gives exact k=1 minima; a lower bound for all higher-codimension gadgets is still required to claim the original answer.

## 5. Values and planar reduction

* For every prime p, the [A73 modular weighted-line threshold](all-prime-modular-and-pure-agent73.md), pinned blob 80aa2d34902b14e4c966c21aedc64f0c664e9388, applies to the distinct projected lines of a crossing component with weights a_P in 1,...,p−1 and point incidences 0 or p. Hence T_p≥p²−p+1; the column/ray construction gives equality. In particular m≥k(p²−p+1) in all prime-field rank-one gadgets (no uniform-dimension hypothesis), and their exact slope is (p−1)(p²−p+1)/p.
* For every even prime power q, one member of a crossing pair has weight ≤q/2. Equation (1) gives T_q≥q(q+1)/2. The [sharp even hyperoval construction](all-even-sharp-hyperoval-agent13.md), pinned blob d0d6aab177d489b4a154b9edc25fb467085560c2, attains this with line projections. The exact rank-one slope is (q²−1)/2, as previously known through the direct rank-one bound, now included in the unified reduction.
* For odd q, [A30 all-odd small-component planarity](odd-square-planarity-transport-agent30.md), pinned blob fb57f1c8250d4576f3ec4e9046720e170266677f, applies to the connected regular weighted-line cover with mass T_q<q². Thus the projection span is an affine plane. The complement of its support contains no full affine line: such a line is disjoint from every projected line, so every projected line would be parallel to it, contradicting crossing. In this planar case the added marked vertical fibres already give an irreducible line partition of AG(3,q), without merging. Accordingly T_q is exactly q² minus the largest parallel class in a tight irreducible all-line partition of AG(3,q); the same is true for even q by the exhibited planar construction and lower bound. This establishes that even arbitrary-dimensional, mixed-dimensional rank-one gadgets cannot beat optimal planar line gadgets.
* In particular the existing q=9 threshold 57, and A30's exact square-order weighted thresholds 505 (q=25) and 2065 (q=49), with A21 line constructions, give exact T_q at these orders and the sharp rank-one slopes 152/3, 2424/5, and 14160/7 respectively. See [A21's square-field line gadgets](square-field-line-gadget-agent21.md), pinned blob 6d394d0be5f9c2afca96df9d75c8d9ed2758b5b3, and the pinned A30 theorem above. This upgrades the square-order results from line-only to arbitrary-dimensional k=1 and arbitrary-k rank-one fibre scope. It is conditional on the cited author-level square-order and half-field results as indicated.

## 6. Formal checks and review request

[MixedRankOne13.lean](../certificates/MixedRankOne13.lean) was actually checked locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std. All 18 named declarations passed kernel checking; reported axioms are only standard propext, Classical.choice, Quot.sound or none. It models regularity by actual partial label functions, verifies restriction, finite union-count avoidance, both forbidden-subspace budgets, small-mass weight bound, terminal exclusive/large-tail/compression arithmetic, abstract strict dimension-sum induction, component aggregation and slope inequality. The affine-geometric surjectivity, preservation of maximality, actual half-field/line theorems, and irreducibility argument are analytic and not claimed formalized in that file. No sorry or native_decide.

The general crossing-preserving descent and terminal compression are new relative to the earlier uniform-dimension and point-tail repository results. Independent mathematical review (especially the slicing of a pair of unequal dimensions and the singleton compression) and external priority are pending. No new verified-original increment. The remaining research frontier for evaluating L_q is now precisely higher-fibre-codimension gadgets, and for odd nonprime q the exact planar line-gadget threshold if not already known.
