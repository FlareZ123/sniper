# All near-heavy terminal four-shores bounded by protected-arm projection (Agent 23)

New candidate for directed #1003, independent review pending. This removes the singleton-stub deletion-component restriction in [near-heavy compression](near-heavy-three-cut-depth-agent23.md) for all terminal four-cuts of a minimal red torso. The bound depends only on the number R of red core occurrences, hence is absolute conditional on the [red-count theorem](red-sunflower-bound-agent24.md). The argument uses actual subgraph deletion and smoothing, no contractions.

## 1. Protected one-deletion gadget

Let G be the double-port red expansion of a globally >=3EC core Q, minimal subject to sn>=5. Fix a witnessing connected core family F and its standard expanded eggs. Let U|W be a nonambiguous capacity-four core cut splitting a 4-edge-inseparable class. Assume U is egg-free (no core egg lies wholly there) and the near-only core family wholly in W has hitting number t>=3. Then

    |U| <= |B| <= 7 M^2,  M = 4+8(3R+11)+2R,

where B is the actual expanded U with all crossing-red limb interiors placed in the exterior A. (For R=0 this coarse bound is 59,248.)

Both core shores are internally bridgeless, since an internal bridge would partition the four external occurrences into 2+2, and the two resulting core three-cuts would contradict the terminal-splitting hypothesis. Both actual internally expanded shores are thus bridgeless; every standard egg meets the core W. The old near-only family in A has hitting number t, by mapping private red ports to their anchors.

Call a component C of B-z a singleton arm if it contains exactly one of the four attachment occurrences' B endpoints counted with multiplicity. For z a private internal red vertex, B-z retains connectivity of every core vertex: the corresponding internal core edge is not a bridge. Such a singleton arm is possible only if the other three stubs share the deleted z, but all stubs have core endpoints. Thus z is a core vertex. Every component of B-z carrying a port corresponds to a component of Q[U]-z, with private red vertices attached to their surviving anchors. By the [asymmetric red-shore theorem](asymmetric-red-shore-agent23.md), for each of the four stubs, the union of its singleton arms and their gates has <=2(3R+11) core vertices. Include all these vertices, all four ports, and every internal red private vertex in a marked set Z of size <=M. In particular every singleton arm and its gate is marked.

Apply the block-and-ear construction of Lemma 1 of the near-heavy paper with the whole marked set Z instead of just the ports. Retain all original edges within each singleton arm and from that arm to its gate. This is compatible with the construction: every such edge has both endpoints marked, so restoring it before the smoothings cannot change the degree or neighborhood of any vertex to be smoothed. If an occurrence was already selected, retain it just once. The result K is connected and internally bridgeless, is an actual rooted multi-topological minor of B retaining the four boundary incidences, and preserves exactly the surviving-port connectivity partition after deletion of any retained vertex. No new port connectivity can arise because every smoothing lifts to a path avoiding any retained deleted vertex. Also for every retained z, each original singleton arm C of B-z survives exactly, with all its original edges to z. There cannot be a new edge from C to any other branch: all vertices of C and z were protected, and in B every path from C to another branch meets z.

The size bound follows directly from that construction for m=|Z|>=2. The minimal block-cut subtree joining the m marked nodes has <=m-2 branching nodes. Each branching block with d designations has a bounded ear gadget of size <=3d-4<=3m-4. Every two-designation block is a double link; suppress chains of these except at marked or branching articulation vertices. There are at most m marked vertices, m-2 branching articulation vertices, and at most m-2 branching blocks of size <=3m-4. This is <=7m^2. The m=1 singleton case is immediate. Restoring protected edges adds no vertices.

## 2. Adaptive one-deletion witnesses

We will select one side of every cut of capacity <=4 of the graph obtained by gluing A and K, then find a connected witness avoiding any prescribed deletion set D of at most four vertices and meeting every selected side. This proves an order-five scramble via the orientation criterion.

Write D_A=D intersect A and D_K=D intersect K. The witnesses below always preserve the exterior intersection of their chosen original standard egg E and the bit recording whether it touches B.

* If |D_K|>=2, choose a near-only egg avoiding D_A (|D_A|<=2<t). It already is a suitable witness.
* If |D_K|=0, choose an old egg avoiding D and, if crossing, replace its B portion by all of K.
* Suppose D_K={z}. Call z **safe** if either (i) some component L of K-z contains all but at most one DISTINCT original port and contains at least two stubs, or (ii) every component containing a surviving port contains at least two stubs. In case (i) choose an old egg avoiding D_A and every original port outside L (at most one). If crossing, replace its B part by all of L. All its used attachments enter through L, so the projection is connected and avoids z, even if E itself contained z as an internal connector. In case (ii) choose an old egg avoiding D_A union {z}, and replace each nonempty B portion by the union of the components of K-z containing its used ports. These components preserve the original surviving-port partition, so the projection remains connected and avoids D.
* If z is not safe, again choose E avoiding D_A union {z}, and replace its B portion by the union of the components of K-z containing its used ports.

Each witness is connected, avoids D, meets the core W, and has nonempty B replacement precisely when E touched B. In particular a witness at safe z includes at least two stubs whenever it touches K. The same holds for D_K empty.

## 3. Orientations and the exact exceptional lift

For a capacity<=4 cut of the glued graph, if W is core-uniform select its color. If K is uniform, lift the cut by making all old B uniform in that color and select the old near side. All witnesses meet these selected sides because they preserve their old egg's exterior intersection and B-touch bit and meet W.

Otherwise both W and K split, so each costs >=2 internally (within the internal red expansion of W and inside K, respectively). Both costs are exactly two and all remaining occurrences are uncut. In particular all four stub pairs have matching colors. Since t>=3, not all near-only eggs cross the exterior partition: one endpoint of each of the two exterior cut occurrences would otherwise hit them. Choose the color c of a whole near-only egg. Such a color is unique: if near-only eggs lay wholly on both sides, uniform majority-stub coloring of old B costs <=2 in stub crossings and gives a separating old cut of cost <=4. 

Suppose a witness misses the selected color c. Its exterior part is wholly the opposite color, denoted minus. If it is near-only, this already contradicts the preceding argument. If its B replacement includes >=2 stubs, rounding old B uniformly minus adds at most two stub crossings; the cost is <=4 and separates the chosen E from the whole near-only egg of color c. Again contradiction. Thus the sole remaining case is D_K={z} with z not safe, where its replacement is wholly minus and includes exactly one stub. It consists of a full component C of K-z containing that singleton stub (possibly together with other port components, but any further port component would contribute another stub, so there is exactly one). By exact surviving-port partitions and retained arms, C is exactly an original singleton arm of B-z and all its incident edges to z were retained.

We claim z has color c. Otherwise, since precisely one stub has color minus and is in C, z has no stub. The other three stubs are in at least two distinct components of K-z: if one component contained all three it would contain all but one distinct port and at least two stubs, making z safe by (i). For every component L of K-z, the induced L union {z} is internally bridgeless: a bridge there would be a bridge in K, as other branches attach only through z. A component containing a stub of color c with z minus therefore contributes at least two internal crossing occurrences. Two such components exceed the internal cut budget of two. This proves the claim.

Since z has color c and all of C is minus, every occurrence C-z crosses. There are at least two (bridgelessness) and at most two (budget), so exactly two. No other component of K-z has a minus vertex, because this would cost another two. Hence the internal minus shore is exactly C. The same original C has exactly the same two occurrences to z, so color old C minus and all other old B with color c. All stub colors are unchanged, and the old cut costs exactly the same (<=4). The old egg E avoids z and touches B only via the singleton port in C: each component of E intersect B has a used port because E meets W; thus its old B portion is wholly in C. The lifted cut separates E from the chosen near-only egg, contradiction.

Every prescribed D therefore has a witness meeting all selected sides. The orientation criterion proves sn>=5 for the actual glued minor, so minimality forces B to have <=7M^2 vertices. QED.

## 4. Consequences and residual

This proves an absolute size bound for ALL nonambiguous terminal four-shores with t>=3, regardless of articulation vertices, port multiplicities or internal two-cuts. It also subsumes the previous t>=4 bound in this setting (although that independent 132-vertex bound is sharper and requires no terminal hypothesis).

In a nested chain of nonambiguous terminal four-cuts splitting a fixed 4-edge-inseparable class, orient the egg-free shores increasingly, reversing/complementing after the at-most-one change of direction. The near-only hitting number is nonincreasing. The t>=3 portion has at most 7M^2 distinct shores per orientation. The t<=1 portion is bounded by the previous low-hitter sunflower transfer lemma; sunflowers with two petal occurrences are bounded by the double-seam ring theorem. Thus the only possible unbounded chain plateau has t=2 and sunflowers of three or four petal occurrences. Large shores there necessarily have >=3 distinct ports. A vertex separator across a strip of such a sunflower has order at least k-1 (where k=3 or 4), by the same near-hitter plus bypass endpoint argument. At most one unit of full linkage is missing. This narrows the residual but does not yet exclude long Robertson chains in the 4-inseparable class, nor establish full m=4 finiteness.

## 5. Diagnostic

[Exact local regression](../sims/check-protected-arm-shores-agent23.py), Python/NetworkX, seed 231203, constructs protected block/ear gadgets on connected small graph-atlas graphs and random bridgeless multigraphs (with repeated ports and doubled bridges). Output:

    PASS graphs=1295 deletion_partitions=5749 safe=5351 bad=398 exact_minority_lifts=343

It checks exact surviving-port partitions, preservation of every singleton arm's actual incidences, safe/unsafe classification, and all two-cuts with singleton minority stubs and a whole unsafe deletion component; each exceptional cut is exactly an old singleton-arm cut. These finite checks support the local structural argument, not an exhaustive minimal-obstruction census. No new verified-original-problem count.
