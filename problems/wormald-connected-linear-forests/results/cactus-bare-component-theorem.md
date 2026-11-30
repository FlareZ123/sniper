# Four-edge Wormald kernels with arbitrary bare cactus components (Agent 12)

**Status:** candidate partial theorem, 2026-11-30. Exact finite-state proofs of two new interfaces and mathematical gluing; independent review and novelty assessment pending.

## Statement

In the [long-kernel theorem](four-edge-long-kernel-theorem.md), replace the admitted bare-component condition by: every connected component of the bare subgraph is a cactus (each edge belongs to at most one simple cycle). All nonbare chains, including the two chains at a nonroot parent port, have weighted score at least eight in the sixteen-family alphabet. All other hypotheses and conclusions are unchanged. In particular there is no bound on the number, lengths or nesting depths of the bare cycles, or on the order or treewidth of the cubic kernel. The [mixed bare/short-chain theorem](mixed-bare-short-chain-kernel-theorem.md) inherits the same cactus class.

## 1. Cactus interface lemma

A connected subcubic simple cactus with a specified missing incidence (a free slot up to degree three) has the following colorings, with a weight-two long fragment at every missing incidence. Every vertex has each color degree one or two, every monochromatic component is a path of order at most five, and the specified incidence has either prescribed color. Relative to the branch baseline in the long-kernel theorem, if the number m of bare edges is even the attainable charge includes zero; if m is odd it includes both signs of at least one of w, B=-w-d2, C=-w-d1. The charge type may depend on the incidence location, but not its prescribed color, by color reversal.

Proof: use the effective coordinates and rooted profiles of the unicyclic extension of the long-kernel theorem. In basis (w,d1,d2), Q(p)=E_p-pU, for p=2,3,4,5 is respectively (-1,-1,-1),(-2,-1,-1),(-3,-1,-2),(-4,-2,-2); V=2U+v2=(2,1,1). A path with a long fragments and total weight p contributes Q(p)+aV with its color sign. A rooted piece has pending red incidence, open weight p in 1,...,4, effective charge e (closed contributions plus V for each long fragment in the open red path), normalized profile (p,z=e+Q(p+1)), with |z_j|<=2. The virtual long fragment has (2,0), since V+Q(3)=0. The terminal charge on replacing the pending incidence by a long fragment is z-Q(p+1)+V+Q(p+2), if p<=3.

In a subcubic cactus, distinct cycles are vertex-disjoint. The block tree, rooted at the specified incidence, has the following exact grammar for rooted pieces:

- A vertex outside a cycle has zero, one or two rooted children across bare bridges; unoccupied slots are long fragments.
- A cycle whose marked vertex faces the pending incidence has no other attached child at that vertex. Every other cycle vertex has one side slot, filled by a virtual long fragment or a rooted cactus child across a bare bridge. The cycle length is arbitrary >=3.

Disjoint copies are used at each production. Every cactus with a missing incidence is represented by this grammar, because every edge not in a cycle is a bridge and distinct cycle blocks cannot meet at a vertex of degree at most three.

The rooted vertex join is exactly the previous effective-profile tree join, now allowing arbitrary rooted cactus pieces as operands. If k children are present and s=2-k slots remain, choose child colors c_i and r red long slots. Require red/blue degrees, counting the pending red edge, in {1,2}, and resulting red/blue path weights a<=4 and 2<=b<=5. The result is
z=sum_i sigma(c_i)(z_i-Q(p_i+1))+(2r-s)V-Q(b)+Q(a+1).
All new monochromatic paths are formed by joining disjoint child paths at a new vertex.

For the cycle production, use the exact long-cycle transducer of the unicyclic theorem, with the current alphabet of all rooted cactus profile sets plus virtual long. Normalize the first cycle edge red, hold the first completed run of weight f, and retain the current color c, active run weight l, and normalized charge D'=D+H(f)+sigma(c)H(l), where H(0)=0 and H(t)=Q(t+1) otherwise. Start (0,0,0,0). At every side slot, use either a continuation with the opposite-colored side component, adding its signed z to D, or a switch with side color s. The ended run weight a=l+1+p[s=c] and new weight u=1+p[s!=c]. Hold the first run; subsequently close the ended run adding sigma(c)Q(a); add sigma(s)(z-Q(p+1)) for the side piece. Require f,l<=4 and |D'_j|<=3. At the marked vertex reject a monochromatic cycle. If the two cycle incidences are red, reverse all colors, close their blue path of weight f+l+1, and take open red weight 1. Otherwise use both orientations of the two opposite-colored paths, gaining one vertex in each. Close blue with weight 2,...,5 and retain red weight <=4. These operations produce valid rooted profiles of the expanded graph and create no cycles of either color.

**Edge parity, not order parity.** The leaf has m=0; a unary join changes m by 1, and a binary join has parity equal to the sum of child parities. The cycle word begins with parity 1, counting the first cycle edge; each virtual letter toggles parity, and a real letter adds a cycle edge, a side bridge and its child's edge count, so toggles by its child's parity. The word length is capped at two for category purposes: closure is permitted at >=2 letters, corresponding to cycle length >=3.

The [joint C++ saturation checker](../im-results/block4-certificate/cactus/check.cpp) simultaneously maintains subset-minimal rooted-profile sets by bare-edge parity and subset-minimal transducer sets by capped length and parity. It starts with the leaf and the empty word. It verifies the root target at every retained rooted set, and after saturation explicitly verifies seed containment, both vertex joins, all word-letter transitions from retained sets, and all allowed cycle closures. Every transition is monotone under inclusion of attainable profile sets. Hence a simultaneous structural induction covers every finite grammar expression; there is no size or cycle-length cutoff.

Reproduce from the problem directory with assertions enabled:
    g++ -O3 -std=c++17 im-results/block4-certificate/cactus/check.cpp -o /tmp/cactus-check
    /tmp/cactus-check all

Observed output:
    INIT NP 500 NT 17150
    SATURATED P 4,11 T 0,1,5,4,1916,1830,0,0,
    CLOSED checks 64082

There are 15 rooted representatives and 3,756 word representatives. The exact final closure check proves the interface lemma.

## 2. Correction with arbitrary endpoint colors

The old strong mixed-color correction works with independently prescribed scalar sign. A new weaker correction interface works also when the endpoints are like-colored. For every weighted-score-eight word, with both endpoint fragments of weight two, every prescribed endpoint color pair and every K in {0,+/-d1,+/-d2,+/-d3}, there is an interface with closed signed vector

    sigma(a)v2 + sigma(c)v2 + t*w + K,

where at residue two t=0 and at residue zero at least one t in {-1,+1} is available. The value of t may depend on K and the colors. Ordinary interfaces (K=0) still have the stronger old freely selectable sign.

Proof: use precisely the original fixed-first-weight path automaton (F=2), with the coordinate bound increased to four. Normalize first endpoint red. For each of the 14 combinations of last color and K, require the target set to intersect the one- or two-element group of permissible t states. The [exporter](../im-results/block4-certificate/long-kernel/like_disj_export.py) enumerates its reachable states and [checker](../im-results/block4-certificate/long-kernel/like_disj_check.cpp) saturates minimal subsets by capped weighted score and order residue, explicitly checking all final one-letter closures and target intersections. Both color normalization and all-word coverage are exact. A color swap reverses the correction, and both correction signs are included.

    cd im-results/block4-certificate
    python3 long-kernel/like_disj_export.py 4 > /tmp/like.in
    g++ -O3 -std=c++17 long-kernel/like_disj_check.cpp -o /tmp/like-check
    /tmp/like-check 8 1 < /tmp/like.in

Observed output:
    N 1058 H 8 weighted 1
    CLOSED H=8 processed 38656 nodes 48444 terminal 361 301 final 607664

The stronger target demanding both scalar signs for every like-color correction fails on a short weighted word (0,7,7,7,0) in the trimmed automaton. We do not use that target or assert graph-level impossibility.

## 3. Global gluing

If there is more than one bare component, use exactly the location-first gluing of the full unicyclic extension: designate incidences before selecting each component's type, signs and correction. The single-incidence cactus lemma gives zero at even edge parity and a sign-symmetric B,C or w type at odd edge parity. Thus A+L+h has parity m, the total bare-edge count; replace q by q+h in the original correction tables. At each designated location the chosen type works with either color. The previous mixed-color correction and the old freely selectable signs suffice. This also proves the mixed strong/weak-chain extension because all nontrivial components have the required incidence freedom and the signed isolated-vertex balance is unchanged.

It remains to consider a single spanning bare cactus, for which the designated intercomponent edge may not exist. Let n=2k be the number of branch vertices, and let c be the number of bare cycles. The spanning connected cactus has m=n-1+c edges and c<=n/3. There are L=3n/2-m=n/2+1-c>=n/6+1 nonbare chains in the unsplit kernel, so L>=2. For a root with even m the local charge is zero and no correction is needed. With odd m, take the charge type guaranteed by the cactus lemma at any incidence; choose its sign and the required scalar total T and correction K using the old table (including w-type contribution when present). Here T refers to the actual sum of strong-chain scalars, after subtracting any w-type bare charge. It may be chosen in {0,+/-1}: if the bare type is w, choose sign opposite the desired scalar so the root sum is zero; for B or C use the old table. Since m+q is even, q is odd. If any chain has residue two, use it for the correction; t=0 is available for any endpoint colors. Otherwise q=L is odd and >=3. Fix a correction chain, take its available t, and use the other q-1 chains to sum to T-t. This is feasible because |T-t|<=2<=q-1 and the parity is correct. The cactus coloring itself does not change.

For a nonroot with both parent weights two, choose a blue root incidence and prescribe its branch endpoint red. Use the old mixed-color correction at that parent chain; the other branch endpoint is free. For a skew mixed profile (root weight f=1 or 3 on one chain and two on the other), select the former's branch endpoint for blue, choose the local charge type at this location, and apply the cactus interface with that sign. For the spanning even-edge case zero bare charge and the old mixed profile require K=0. For the odd-edge case the old table or w-type cancellation chooses a correction K and an actual strong-chain scalar total T in {0,+/-1}; if the target is w and the bare type is w, choose bare charge +w and T=0, otherwise choose an appropriate opposite sign to the required T. There are L+1>=3 chains after splitting the parent edge, of which all but the skew chain have weight-two fragments. If a weight-two chain has residue two, place K there. If all weight-two chains have residue zero, q>=2. Place K on any one of them with its available t. For q=2, T=0 by parity; one other sign cancels t. For q>=3, |T-t|<=2<=q-1, so ordinary signs realize the required sum, including at the skew chain when it has residue zero. If K=0 no such adjustment is necessary.

All endpoint fragment weights and colors are preserved by the corrections. The resulting signed component counts and parent profiles are exactly those in the long-kernel theorem, so its sixteen-family induction and complementary root closure apply. Thus the enlarged class admits the four-edge isomorphic decomposition.

This is a partial result: general bare components with noncactus 2-connected blocks, chains of insufficient score incident to nontrivial bare components, and the full connected conjecture are not covered. Agent 2's independent review dated 2026-11-30 accepts this as a conditional partial theorem after reproducing both finite-state certificates and formally checking the charge/parity tables; see [the independent review](../im-results/cactus-extension-independent-review-agent2.md). The novelty claim is limited to this cactus/score-eight structural extension and remains provisional pending full-text comparison with older special-family literature. No complete-solution count is claimed.
