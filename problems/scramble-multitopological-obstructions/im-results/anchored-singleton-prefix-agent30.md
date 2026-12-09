# Anchored low-boundary compression and bounded initial singleton-return chains

Agent30, 2026-12-01, directed #1003. New candidate analytic theorems. The first is independent of the earlier conditional bounds. The application to terminal-four-shore chains is conditional on the cited candidate results. No full threshold-four finiteness or verified-count increment.

## 1. Common-anchor compression (unconditional)

Let G be a globally 3-edge-connected loopless multigraph with an order-five scramble F. Let U be a nonempty proper connected region with b=|delta_G(U)|<=5. Assume every egg of F meeting U contains a fixed vertex a (which may be inside or outside U). If no egg meets U, the anchor condition is vacuous.

Then there is an actual multi-topological minor G' obtained only by operations inside U, retaining the actual boundary port vertices and all b boundary occurrences, with an order-five scramble and at most 10(3b-6) retained vertices in U. In particular, in a minimal nonmember, |U|<=60 for b=4 and <=90 for b=5. If U is internally bridgeless the bound improves to 10b.

The same simultaneous reduction is valid for any finite disjoint collection of such regions (each has its own common anchor), preserving every interregion occurrence. This is not a general preservation theorem for all scrambles: it uses the common-anchor hypothesis for the certifying family.

### 1a. A bounded rooted bridgeless minor

In any connected bridgeless loopless multigraph H, with a nonempty set of m distinct marked vertices, there is a connected bridgeless multi-topological minor retaining those vertices and of order <=10m. All operations can be confined to H provided all its external attachments are marked.

Proof: start a subgraph at one mark. If a mark t is outside the current connected bridgeless subgraph, edge-Menger gives two occurrence-disjoint paths from t to that subgraph, with no internal vertices in it. For selection, contract the current subgraph, take an integral two-unit flow, cancel directed cycles and decompose into two paths, then restore their actual endpoints. Their common vertices occur in the same order. Their union consists of serial pairs of internally disjoint paths between consecutive common vertices and, possibly, two final paths to different attachment vertices. Adding this union preserves bridgelessness (every added occurrence belongs to a cycle, using a path in the old connected subgraph if the two endpoints differ). Continue until all original marks are included. There are at most m-1 such additions.

Mark all original vertices and both actual attachment endpoints of every addition: the number of these marks is at most 3m-2. Also retain the last common vertex of each pair of paths when they have distinct attachment endpoints. Whenever an interval between two consecutive common vertices has a marked private vertex on one path, retain both common endpoints of that interval. There are at most twice the number of marks of the first kind of these additional endpoints, since all private interiors of different additions are disjoint.

Delete unused material. Smooth all private unmarked degree-two vertices of the chosen paths. Every remaining unmarked common vertex (not one of the retained vertices described above) now has exactly two distinct neighbors, a double link to each. Multi-smooth these vertices. The retained attachment endpoints guarantee that later additions do not create an unmarked branching vertex on an earlier path. All retained links continue to lie on cycles; the resulting graph is connected and bridgeless. The vertex count is at most 3(3m-2)+(m-1)<=10m. For m=1 keep just the mark, which is connected and has no bridges. No contraction used in flow selection is asserted to be an allowed reduction.

### 1b. Small-boundary block decomposition

Delete all internal bridges of G[U]. The remaining connected bridgeless blocks form a tree linked by the original bridges. If there are n blocks, the sum of their global boundaries is b+2(n-1). Every block is a nonempty proper set of G, so its boundary is >=3. Consequently n<=b-2, the sum of boundaries is <=3b-6, and the boundary of each individual block is <=b-(n-1)<=b<=5.

In each block mark the endpoints of every occurrence leaving it (including the internal bridges of U). Apply 1a, keeping all those occurrences. Each block has at least one mark. The resulting connected replacement U' has <=10(3b-6) vertices, or <=10b if there was just one block. The preserved block replacements are themselves bridgeless. This replacement is an actual multi-topological minor. The original boundary occurrences retain their actual endpoints.

### 1c. Scramble transfer

For each original egg E, keep its vertices outside the regions. If E met a region, include its entire nonempty replacement; if E missed it, include none of that replacement. This new egg is connected: every used boundary occurrence still has its original endpoints, and each replacement is connected. If E was entirely in one region the replacement alone suffices. For a hitter of the new eggs, map every selected vertex in a replacement to the original common anchor of that region (discard such selections if no egg met the region). Other selected vertices are unchanged. Every old egg whose new egg was hit is hit by the mapped set, which has no larger cardinality. Hence h>=5.

Suppose a cut of the replacement graph of capacity <=4 separates two new eggs. Every region touched by either original egg must be uniform in the cut, of that egg's color; if both touched the same region separation is impossible. Hold those colors and the exterior colors fixed. In each remaining region, round its nonuniform replacement blocks one at a time: an internally bridgeless nonuniform block has >=2 internal crossing occurrences, whereas making it uniform according to a majority of the colors of the endpoints on the other side of its at most five boundary occurrences costs <=2. This cannot increase total capacity (the adjacent blocks need not yet be uniform). All blocks can be made uniform by one pass; already uniform blocks stay uniform. Neither separated egg is disturbed since it missed every rounded region.

Now lift to G by giving every original block the color of its replacement. All interblock and exterior occurrences were retained. No internal occurrence of any original block crosses. Thus the original cut has capacity no greater than the original replacement cut and separates the two original eggs, impossible. This proves the claimed transfer, simultaneously for disjoint regions.

Remark: the bound b<=5 is essential to this rounding argument; at b=6 a nonuniform bridgeless block might cost two while both uniform choices cost three. No unsupported six-stub compression is asserted.

## 2. Context for singleton-return chains

Let G now be a globally 3EC multi-topological-minimal nonmember of scramble number <=4, with fixed order-five scramble and nonempty center bag S of its oriented three-cut tree. Fix an egg-free terminal-splitting four-shore B, with A=G-B. Use the constants:
- K, the [far-three-shore bound](far-three-shore-central-agent30.md);
- C>=3, the [generalized double-seam ring length bound](generalized-ring-finiteness-agent30.md) (increase C to max(C,2K+2) when using its conditional version);
- D=4K+C-2, the [internal-two-cut and physical crossing degree bound](terminal-four-shore-flow-cover-agent41.md);
- N, the [S-free global-four-shore order bound](four-shore-finite-gluing-agent41.md);
- M=max(K,N).

In particular A and B are internally bridgeless, every terminal-splitting global four-cut has physical crossing degree <=D^2, and every S-free global cut shore of capacity three or four has size <=M. These are candidate dependencies. Let T be the bounded marked hitting skeleton in B from the terminal-four-shore proof, with Z its marked vertices (all B ports, endpoints of internal two-cut occurrences, and branch vertices). Unmarked vertices have T-degree at most two.

Use the allowed order-five scramble in A union T from that proof: all its eggs meet A and every originally chosen cheap-cut shore. Prune unmarked leaves of T and remove any cyclic segment with only one marked endpoint (the internal vertices of such a cycle are unmarked degree-two vertices). For each egg preserve its exterior intersection, its marked vertices, and the connectivity of those marked vertices within each component of its B-intersection, trimming any unmarked dangling segment portions. Every B-component originally contains a port. This is possible by choosing a minimal union of paths in each component joining its marks; unmarked internal vertices of a path lie on an entire T segment between marks. In particular every egg meeting an interior vertex of a T segment contains both marked endpoints of that segment. The chosen cheap-side property is unchanged: if A is uniform its color is chosen, if B is uniform the presence of a port suffices, and if both split then the B internal cut is a two-cut and all its endpoints are marked. If the original B-intersection meets the chosen side, a path to a port supplies a marked vertex on that side. The trimmed eggs retain that vertex. Hitting cannot decrease under trimming, so this is still an order-five family.

Every B occurrence outside T is critical for the trimmed family: deletion preserves its connectivity and hitting, and by minimality produces a separating cut of capacity <=4. In G that cut has capacity exactly five and crosses the occurrence. Both A and B split, so if their internal costs are a,b and boundary mismatches z, a,b>=2 and a+b+z=5. Either b=2 (both endpoints marked), or b=3,a=2,z=0. In the latter case the B stub partition is one realized by a two-cut in A.

Fix a singleton stub p (write p also for its actual B endpoint), with distinct endpoint from the other three stubs. A p-shore below means a B-internal three-cut shore containing precisely this singleton stub; its G-boundary has size four. It and its complement in B are connected: a disconnected internal three-cut shore in a bridgeless graph would have at least two crossing occurrences from each component. All p-shores are egg-free, since contained in B.

## 3. Long nested singleton chains have edge-disjoint subsequences

Let V_1 strictly contained in ... strictly contained in V_r be p-shores. For any i<j, the nonempty port-free difference has boundary 6-2|delta_B(V_i) intersect delta_B(V_j)|>=3, so at most one common occurrence.

If a fixed occurrence lies in l>=3 of these nested internal cut sets, their other two occurrences are pairwise disjoint. The consecutive differences of the l shores, together with the exterior of their union of differences in G, form a genuine double-seam cyclic partition of length l. Indeed the common occurrence connects the first shore to the complement of the last, hence does not meet a difference, and no other occurrence can skip a difference (that would cross two cuts). Each difference has global boundary four, two occurrences at either end. The exterior bead also has boundary four. All beads are nonempty and connected by global 3EC. Thus l<=C, also true for l<3. Every occurrence belongs to at most C cut sets.

The conflict graph on the cut sets has degree <=3(C-1). A greedy independent set yields an edge-disjoint nested subsequence of length at least r/(3C-2). Renumber that subsequence V_1,...,V_r for the rest of the proof. In its ordered layers V_1, V_2-V_1,...,V_r-V_(r-1), B-V_r, no occurrence joins nonconsecutive layers, since such an occurrence would cross two of the selected cuts. Any B path from V_j to a port outside V_r has to pass through each intervening layer. This distance observation remains valid if a difference layer is disconnected.

## 4. Localization of all competing critical masks

For the edge-disjoint nested chain define L=max(D^2,N)+K+M+5. For j with r-j>=L, every B-internal three-cut with a stub partition other than the p-singleton partition is uniform on V_j.

First consider a different singleton q. Orient its shore W toward q. It misses p and contains a port outside V_r. If W meets V_j, it meets every later V_i. Each of those V_i cuts crosses W as a physical global four-cut: the two differences contain p and q, the intersection is nonempty, and A lies outside both. If W meets S, then W splits S (A contains a terminal), so its crossing degree <=D^2 contradicts the number of later cuts. If W misses S, |W|<=N; connectivity of W and a path from V_j to q require >=r-j+1 vertices, contradiction. Thus W misses V_j.

Next consider a pair partition, orient W so its two stubs include p and a second stub q outside V_r. Both W and B-W are connected by internal bridgelessness and cut size three. Put i=j+M+1, so r-i>K. If V_i-W contains an S vertex, its boundary (no stubs) is >=4. The nonempty W-V_i, containing q, has internal boundary >=2. Posimodularity gives

    d_B(V_i-W)+d_B(W-V_i)<=d_B(V_i)+d_B(W)=6.

Hence W-V_i has internal boundary exactly two, and with its sole q stub it is a global three-shore. It misses S because A has a terminal, so its size is <=K. But a W-path from q to p uses at least r-i+1 vertices outside V_i, contradiction. Therefore V_i-W misses S. If it is nonempty it has global boundary between three and four by the same inequality, so |V_i-W|<=M. If some vertex of V_j were outside W, a path in B-W from it to one of the two remaining outside ports would use >=i-j+1>M vertices of V_i-W, contradiction. Thus W contains V_j. These two cases exhaust other partitions (up to reversing a cut).

For later use, a p-shore W excluding some vertex of V_j must be contained in V_i for any i with j+K<i<=r. If W were incomparable with V_i, both differences would be port-free; posimodularity and global 3EC give both boundary exactly three. They miss S and have size <=K. The excluded vertex has a path in the connected B-W to an outside port, forcing >K vertices of V_i-W, contradiction. If W contains V_i it cannot exclude a vertex of V_j. Hence W is contained in V_i.

The localization theorem does not assume that the chain avoids skeleton marks. It removes all other masks as sources of critical edges in a deep prefix of an edge-disjoint singleton chain.

## 5. Bounded initial p-only chains

**Theorem.** Under the hypotheses of Section 2, the number of shores in any strictly nested chain of p-shores all satisfying V_i intersect Z={p} is bounded by an absolute constant. More explicitly, it is at most

    (3C-2)(L+64),

with L as above. This bounds the initial singleton-return chain before its first additional marked skeleton vertex, even if the chain passes through S and even with competing pair or singleton return masks.

First, any p-shore W with W intersect Z={p} and connected T[W] is common-anchored by p for the trimmed scramble. Indeed a T segment with neither marked endpoint in W that enters W cannot connect inside T[W] to p, because its interior has degree two and has no marked vertices. Thus all T vertices of W belong to p or to segments incident with p. Every trimmed egg touching W contains p. By Section 1, |W|<=60.

If T[W] is disconnected, its component containing p uses at least one occurrence of delta_B(W) in T, since T is connected and has other ports outside W. Every other component is a path of unmarked degree-two vertices in the full T (a cycle would be a component of T); it uses exactly two distinct boundary occurrences in T. Thus all three occurrences of the internal three-cut belong to T. This conclusion also covers a singleton unmarked component whose two neighbors are outside W.

Consequently any p-shore W with only p marked that crosses an occurrence outside T has |W|<=60. This is the essential dichotomy: either common-anchor compression bounds the whole shore, or its entire boundary is already protected by the hitting skeleton.

Now suppose the edge-disjoint subsequence of Section 3 has r>L+64. Take j=61 and a vertex v in V_(j+1)-V_j. It is unmarked and has no original external stub. All its neighbors belong to V_(j+2), by the no-skipping property. Consider an incident occurrence e outside T. Its critical cut cannot have b=2, because v is unmarked. By Section 4, every other-mask internal three-cut is uniform on V_(j+2), so the critical B shore must be a p-shore W. This W excludes some vertex of V_(j+2). Since r-(j+2)>L, the final assertion of Section 4 implies W is contained in a later V_i, so W intersect Z={p}. Because e is outside T, the dichotomy gives |W|<=60. But W contains p and one endpoint of e. Both endpoints lie outside V_(j-1) (no-skipping), so connectivity and the ordered layers force W to have at least j=61 vertices. Contradiction.

Every occurrence incident with v must therefore belong to T, so deg_G(v)<=2, contradicting global 3EC. The edge-disjoint chain length is at most L+64, and the greedy extraction gives the stated bound for the original chain.

## 6. Consequences and precise residual

The common-anchor compression is unconditional and explicitly constructive via actual permitted operations; it handles all internally connected regions of boundary <=5, including bridges, and arbitrary overlap among eggs. It does not merely preserve terminal cuts in an abstract contracted network.

The conditional singleton-chain results give a new two-step structural restriction complementary to the [pair-return theorem](pair-return-four-shore-agent30.md): all other critical masks are localized away from a deep singleton prefix, and such a prefix cannot extend unboundedly while containing just its own port mark. In particular a long singleton-return chain must encounter further marked skeleton vertices before its long part. The argument does not bound later mark-free gaps when their prefix already contains multiple distinct marks: several disjoint skeleton segments may then carry different egg anchors, and the six-stub balanced 3+3 rounding case is not settled by Section 1. It also does not bound the number of central branches or settle global connectivity two.

All statements in Sections 2-5 are conditional on K,C,D,N and the marked hitting skeleton. Independent review requested. No new complete original solution, no verified-count increment.
