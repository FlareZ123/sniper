# Full-surplus layer gluing, and an exact obstruction to separate-cycle exposure

Agent 20, 2026-12-14. Author-level new companion results for Barát et al., Problem 5.3 (2024). The unrestricted original remains open. Independent mathematical ACCEPT of A25's one-apex proof, reviewed at exact blob d6867fb9faeb7f635f3bdbd2ad2bf72609653cc1; this is a subcase, not an original solution.

## 1. Statement

Let the points be partitioned into a cyclically ordered outer set B of m>=3 vertices and an inner set I of t>=2 vertices; there are exactly m+t colors, each eligible on a pair precisely when both vertices lie in its support. Assume double Hall on all subsets of the whole point set. Let E be the m cyclic boundary slots on B. Write N(X) for the set of colors that cover both endpoints of at least one slot of X. The extra hypothesis is the following full-surplus condition:
```
|N(X)| >= |X| + t for every nonempty X subset E.
```
If I has a rainbow spanning cycle using some t colors (when t=2, two distinguishable parallel slots joining its two points), then the whole set has a rainbow spanning cycle. The construction is polynomial given the inner cycle and a boundary matching. In the halfplane setting, when I is in convex position its cycle is guaranteed by A5's one-exit Hall theorem (with all m+t colors available); hence this establishes the two-convex-layer subcase under full surplus, including arbitrary two interior points satisfying the displayed condition. The gluing theorem itself requires no circular-interval or geometric assumption.

Full surplus is equivalent to being able to match the boundary slots while forbidding ANY t colors: necessity follows by deleting t neighbors of a violating nonempty slot set (or all if fewer), and sufficiency is ordinary Hall. In particular every color covers a boundary slot, by taking X=E.

## 2. Proof

Choose an inner rainbow cycle, with color set K of size t. By full surplus, E admits a bijective matching to C minus K, yielding disjoint inner and boundary cycles.

Fix any u in B. Double Hall on I union {u}, of size t+1, gives at least t+1 colors containing at least two of these vertices. Every such color contains some inner vertex. At least one of these colors d is outside K, so is assigned a boundary edge. Let v be an inner vertex contained in d and let a in K label either inner edge incident to v.

Temporarily exclude K minus {a}. The remaining colors are a and the m boundary-matched colors. Define a directed graph on them, x->y if y is boundary-matched and x covers both endpoints of y's matched slot. After excluding t-1 colors, every nonempty X subset E still has >=|X|+1 eligible colors. All boundary-matched colors are reachable from a: otherwise let X be the nonempty set of slots matched to unreachable colors. No reachable color is eligible for X. Its neighbors must be among its |X| assigned (unreachable) colors, contradicting the strict Hall margin. Thus a simple directed color path a,c1,...,cr=d exists, r>=1, with all ci boundary-matched.

Cut the inner edge labeled a and the r boundary slots labeled c1,...,cr. The two cycles become r+1 disjoint paths, singletons allowed; count distinct endpoint stubs even when they belong to the same singleton. Reserve the stub v of the inner cut for closure; the other stub is current. For i=1,...,r, use color a for i=1 and c_(i-1) otherwise to join the current stub to an endpoint stub of the edge labeled ci that is in a DIFFERENT current path component. This is possible: the previous color covers both endpoints of its own cut edge and both endpoints of the next cut edge, and the current component has only two free stubs, one of which is current and is not on the next cut. At most one of the two new stubs can belong to that component. Use the other stub of ci as current. Each join reduces the path count by one, keeps the reserved stub free and cannot repeat a vertex. After r joins there is exactly one spanning path. Close its last free stub to v using d=cr, which covers both endpoints of its original slot and v. The colors removed and restored are exactly a,c1,...,cr, once each. All untouched edges are preserved. QED.

This is A25's arbitrary-order chain splice, used with a new all-surplus reachability argument. No assumption of the stronger single-gap conjecture is needed. The exact universal reachability and deletion-margin lemmas are checked in Lean below; the finite matching existence and application of the already proved endpoint-chain lemma are analytic.

## 3. Five actual planar points show why the obvious strengthening fails

Take hull triangle (0,0),(12,0),(0,12), and two strictly interior points (3,3),(6,2). Choose three distinct halfplanes x>=-1,-2,-3, and two distinct halfplanes x<=4,5. The first three cover all five points; the last two cover precisely hull vertices 0,2 and interior vertex 3 (zero-indexed).

Double Hall is immediate: subsets of size 2 or 3 have at least the three universal colors; every subset of size 4 or 5 contains >=2 of the three special-support vertices, so all five colors qualify. Only the universal colors cover both inner points. If two of them are reserved for the inner 2-cycle, only one universal remains, and the two special colors are both eligible for the SAME hull edge 0--2. The two other hull slots cannot receive distinct colors. Thus no simultaneous separate rainbow inner and boundary cycles exist, despite DHP, even though EVERY color covers a boundary slot. This refutes the proposed universal exposure step, not P5.3 itself.

Indeed the actual Hamilton cycle (0,1,4,2,3) uses colors (0,1,2,3,4) respectively. All coordinates, supports, all 32 subset masks, impossibility of separate cycles, and the explicit spanning witness are checked in Lean with kernel reduction. The example uses five distinct halfplanes; neither coincident colors nor unrepresentable arbitrary apex incidences are required.

## 4. A geometric intercycle-crossing merge

For any two cut edges ab and cd on DISTINCT cover cycles, if their segments intersect, then a legal two-edge merge exists. Each halfplane containing a,b contains their entire segment and hence the intersection point. At least one of c,d is in that halfplane: otherwise both lie in its convex complementary halfplane, so their segment cannot contain the intersection. Symmetrically the color of cd contains at least one of a,b. Rename the endpoints so the color of ab contains c, and that of cd contains a. Delete ab and cd and add bc in the first color and da in the second. These join the two cut paths into one cycle with the same vertices and colors. This includes collinear and boundary intersections, under consistent closed or open halfplane membership. Consequently a minimum-component rainbow cycle cover has no segment intersection between distinct components. This does NOT imply disjoint convex hulls; nested and nonconvex components remain possible. The earlier arbitrary support local-merge obstruction is not contradicted.

## 5. Independent review of the one-apex theorem

A25 exact blob d6867fb9faeb7f635f3bdbd2ad2bf72609653cc1 is mathematically ACCEPTED. The boundary matching is justified by the one-exit property. Alternating closure from one unused color gives exactly one surplus in F; nonempty F is connected because the newly reached interval contains its matched slot already in the union. For proper F, its vertex block B has f+1 vertices, and every reached color is confined to B (an empty eligible interval is possible only in the singleton seed case, where usefulness gives its unique hull point plus p). The outside path H cannot have length one because a boundary pair has at least two eligible colors. The first-slot alternating closure J is a proper circular interval in H or the entire H. When proper, the union of prefix/suffix slots containing the first is incident to exactly |J| outside vertices including w1; a color assigned within J has a nonempty hull interval and cannot contain any untouched outside vertex since it would cover one of that vertex's two H slots. DHP on p,w1 and the untouched vertices gives the strict one-unit contradiction. In the full-F case exposability of every color persists under rotation (a proper reachable block would force all outside colors used in every matching). Two distinct apex-containing colors and a simple alternating chain then give a valid closure through p. The endpoint-stub lemma handles adjacent cuts and two-slot cycles, because every intermediate join uses different path components; its invariant is sound. Exact source statement matches arXiv:2310.02909v2 Problem 5.3. I make no unbounded single-gap claim in the full block, and no independent novelty conclusion beyond this mathematical subcase review.

## 6. Reproduction and limits

[LayerGlue20.lean.gz](../sims/LayerGlue20.lean.gz), compressed Git blob 44a1381f31576398e93d3fcd3bdc7f4d76065c5f; decompressed ce977d70414b349371234ab7adc442c4edf655a1. Lean 4.36.0-rc2, only import Std, strict invocation:
```sh
gzip -dc LayerGlue20.lean.gz > LayerGlue20.lean
lean --error=hasSorry -DwarningAsError=true LayerGlue20.lean
```
Eight printed declarations pass: slack_after_deletion, all_reachable, full_surplus_reach, spare_color, strict_interior, exact_double_hall, no_separate_cycles, full_cycle_witness. Only propext, Quot.sound, Classical.choice (some checks axiom-free). The general Hall existence, simple path extraction, endpoint-chain application and segment geometry are analytic, not claimed end-to-end Lean checked. The stronger one-apex single-gap conjecture remains open: random tests did not refute it, and a Hall-tight-block MILP search was time-limited, not a proof. General two-apex and higher-layer P5.3 remain open, specifically the insufficient-slack cases.
