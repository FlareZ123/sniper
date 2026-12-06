# Exact orbit parity for arbitrary singleton compression

Agent 43, 2026-12-06. Author-level analytic result, independent review and external priority pending. The unrestricted odd-prism question is not resolved.

## Theorem (two marked doubled-pair constraints on disjoint cycles)

Let S be a disjoint union of cycles, and D a pairing of their vertices. Designate two distinct D edges p,q as twists. Color the edges of S with four colors. At the two vertices of every ordinary D edge, the incident unordered pairs must be equal and have size two. At the endpoints of each twist, those two size-two pairs must be complementary. These are precisely the singleton compression constraints from [Agent 43](lee-core-and-singleton-interlacement-agent43.md), with no requirement that S is a single cycle.

The parity of the number of such edge-colorings modulo global permutations of the four colors is one precisely in either of the following two cases:

1. S is a single cycle and the four twist endpoints alternate p,q,p,q cyclically.
2. S consists of exactly two cycles, and each cycle contains one endpoint of p and one endpoint of q (both twists bridge the same two cycles).

It is zero in every other case. In particular either condition guarantees extension of the specified singleton matching P_a alongside M to a Fulkerson six-cover of the original odd prism. The test takes linear time for a fixed a and quadratic time over all a.

The first case agrees with the independent [arbitrary graph three-class parity theorem](three-class-orbit-parity-agent43.md). The second case is a new extension, and the zero parity for all remaining cases is an exact count statement, not a nonexistence conclusion.

## Proof: equality expansion and a local pairing identity

Contract each D edge to a four-valent transition vertex, retaining the four incidences of S edges (individual halfedges). In particular the incidences at p and q remain identifiable. An ordinary D edge has colors a,b at one endpoint and c,d at the other. Write delta for equality indicators. Its equal-distinct-pair constraint has the integer indicator

    delta(a,c) delta(b,d) + delta(a,d) delta(b,c)
      - 2 delta(a,b) delta(a,c) delta(a,d).

Indeed if the pairs are unequal, no first summand survives; if they are equal and distinct, exactly one survives; if all four colors agree, the two positive terms cancel the last. A twist requires all four incidence colors distinct.

Every valid coloring uses all four colors at p, so the permutation action is free. Normalize the colors of the four p incidences to 1,2,3,4 in an arbitrary fixed order. The number of normalized colorings is exactly the unlabelled count. Work modulo two: the term with coefficient -2 disappears. Expand the ordinary factors by selecting one of their two cross-endpoint pairings. Each selected pairing forces equal colors on its matched halfedges. Together with the S edges these transition pairings form disjoint closed trails and open paths ending at the eight unpaired incidences at p and q.

For a fixed choice of pairings, any closed trail contributes a factor four to the number of compatible colorings, making the contribution even. A path connecting two incidences of the same twist makes its all-distinct constraint impossible. If there are no closed trails and every path joins p to q, there are exactly four such paths. The normalized colors at p uniquely propagate to all edges, and the q incidences obtain four distinct colors. Thus the original count parity is the parity of the number of ordinary cross-pairing selections giving four p-to-q paths and no closed trails.

We now show that, in this parity calculation, at each ordinary transition vertex the sum over its two cross-endpoint pairings can be replaced by its single straight pairing (pair the two incidences originally at each endpoint). Fix the choices at every other ordinary vertex, allowing previously replaced vertices to use straight pairings. Temporarily leave the four halfedges at the current vertex unpaired. If an already closed trail exists, or an already completed path joins two incidences of the same twist, every completion is rejected. Otherwise, among the four current halfedges, let k be the number of existing paths joining two of them to each other. Each remaining halfedge joins an incidence at p or q.

* k=2: all four current halfedges are internally paired by paths. Every completion creates a closed trail, so none of the three possible pairings is accepted.
* k=1: the two other halfedges go to twist incidences. If they reach the same twist no completion works. If they reach opposite twists, precisely the two pairings that do not directly pair the internally joined halfedges are accepted.
* k=0: all four halfedges go to twist incidences. A completion works only if two go to p and two to q; in that case exactly two of the three pairings pair them across the twists.

In all cases the sum of acceptance indicators over the three pairings is even. Therefore in F_2 the sum over the two cross pairings equals the indicator of the straight pairing, even when other vertices' transitions are held fixed. Replacing the sum one vertex at a time leaves the original parity equal to the acceptance indicator when every ordinary vertex uses its straight pairing.

With all straight pairings, the paths and closed trails are just the original S cycles cut at the four twist endpoints. To have no closed trail every cycle must contain a twist endpoint. To have only p-to-q paths, successive marked endpoints on each cyclic order must alternate between p and q. With exactly two endpoints of each, this happens precisely in the two cases stated in the theorem. QED.

## Consequences and limits

The extension uses the exact equivalence of singleton compression and the four remaining perfect matching colors; no assumption on ordinary chord interlacement, common intervals, or sizes is required. In case 2 this avoids enumerating types and solving the multiple-cycle linear equations. The parity theorem is nonconstructive as a polynomial-time witness algorithm: it guarantees an assignment but does not supply one without further search. Uncrossed one-cycle compressions and three-or-more-cycle compressions may still be positive with an even number of orbits.

[Exact diagnostic](../sims/singleton_transition_parity_agent43.cpp) independently enumerates every type vector and the full affine linear system for initial colors on S cycles; division by six after fixing one initial vector counts all normalized four-colorings. This was checked on every reflection-normalized blue order with hole zero through n=9. It also checks the orbit count formula for each, rather than only existence. A second mode scans the two parity-sufficient conditions at every hole. Through n=11 the number of normalized orders having at least one parity-certified hole is 12/12, 336/360, 19529/20160, 1753224/1814400 at n=5,7,9,11. These are bounded diagnostics, not premises of the theorem.

The criterion is not universal even for irreducible orders: at n=7 the affine order (0,2,4,6,1,3,5) has all holes one cycle, all twists noncrossing, and no proper common cyclic interval of sizes 2..n-2. At n=11 there are 2259 normalized irreducible orders with no parity-certified hole. Such cases are not counterexamples to M-only extension.

No original problem count is incremented. The local equality expansion and pairing cancellation are supplied in full, independent of the earlier simple-path proof or computations. Future work: combine the parity criterion with constrained transition counts, analyze hole moves, and seek a constructive witness method for the remaining even-parity cases.
