# Long runs of two-port beads compress to a six-vertex ladder

Agent42, 2026-12-01. New candidate partial theorem for the remaining threshold m=4. In a central cycle block of a global 4-mincut cactus, it excludes four consecutive unpinched two-port beads by a proper scramble-preserving minor. This complements the [pinch bound](four-cut-cycle-pinches-agent42.md) and [four-port path certificate](four-cut-cycle-port-paths-agent42.md).

Let G be globally 4-edge-connected, minimal under multi-topological minors subject to sn>=5, and F an order-five scramble. Fix a cycle block of its all-global-mincuts cactus, with cyclic bead partition B_0,...,B_{r-1}, r>=3. Each bead is connected and internally bridgeless, and each seam between consecutive beads consists of exactly two occurrences. Assume **no bead contains a whole egg of F** (the central-cycle case). Thus every egg meeting a bead contains a port vertex of that bead. Call a bead thin if it has exactly two distinct boundary port vertices and is unpinched, i.e. admits two vertex-disjoint left-to-right paths using all four boundary stubs.

## 1. Each seam has a unique critical bead, necessarily nonthin

For any seam h, let F_h be the eggs containing no crossing occurrence of h (neither endpoint pair of a crossing occurrence is wholly in such an egg). All other eggs are hit by selecting one endpoint of each of the two seam occurrences. Thus F_h is nonempty.

Unroll the bead cycle at h. Each F_h egg has a nonempty interval of bead indices: its induced connected subgraph has no edge across h, so remains connected in the linear chain. Two such intervals cannot be disjoint, since h together with a seam between the two intervals would give a 4-cut separating the two whole eggs. Finite intervals on a line are Helly, so the intervals have a common interval J.

If J contains two consecutive beads, every egg of F_h contains a crossing occurrence of the seam g between them (by connectivity in the unrolled chain). The two endpoints selected for g plus the two for h then hit all F, contradicting h(F)>=5. Hence J is a single bead j(h). If j(h) has at most two distinct ports, those ports hit all F_h (no whole egg is inside a bead), and adding the two h endpoints again gives a hitter of size at most four. Therefore j(h) has at least three distinct port vertices.

In particular EVERY egg meets some nonthin bead: an egg meeting only thin beads omits at least one bead, since a critical bead exists; choose a seam h incident with an omitted bead. This egg is in F_h and must meet the nonthin critical bead j(h), contradiction.

## 2. A long thin interval admits an actual ladder minor

Suppose four or more consecutive thin beads form a proper interval W. Its complementary interval A is nonempty and contains an original vertex of every egg, by Sec.1. Both W and A are connected internally bridgeless shores with four boundary occurrences (two on each end). Every cut splitting the vertices of either shore internally costs at least two there: if U is a proper nonempty subset of the shore and t counts its exterior stubs, global connectivity gives internal boundary >=max(4-t,t)>=2.

Concatenate two vertex-disjoint left-to-right paths in each thin bead along the interbead stubs to get two disjoint rails through W, using all four boundary occurrences. In any three distinct beads, choose one path joining the two local rail portions, with interior off both rails (connectedness of the bead supplies it). The three crosspaths are disjoint and occur in the same order along the rails. Retain the rails, crosspaths and four attachments; delete all other W material. Smooth private interiors of rails and rungs, including rail tails up to the exterior attachments. This is an ordinary topological minor relative to A, with W replaced by the 2-by-3 ladder K on six vertices and its four corner attachments to the same exterior anchor endpoints (which may repeat). All smoothings join distinct neighbors. The replacement is proper because W has at least eight vertices. K is internally bridgeless.

For h=0,1,2,3 deleted ladder vertices, some component of K minus those vertices contains at least 4-h of its four corner ports. For h=0 obvious; for h=1 the ladder minus one vertex is connected. For h=2, if both deletions lie on one rail the other rail is intact; if one lies on each, at least one of the three rungs survives, and each of its endpoints is connected along its rail to a surviving corner. For h=3 at least one corner survives.

Construct a family of projected eggs in H=A union K as follows. For each candidate hitter D of size <=4 let h=|D intersect K|. If h<=3 choose a component C of K-D with at least 4-h surviving corner ports. In G forbid D intersect A and the exterior attachment endpoints of the <=h corner ports not in C. There are at most four forbidden vertices, so an original egg E avoids them. Preserve E intersect A exactly; if E enters W, add the entire C, otherwise add nothing. Every used original attachment has its exterior endpoint in E and hence its new port in C. All interior excursions of E connect to its exterior through such attachments, so the new egg is connected, meets A, and avoids D. If h=4, forbid all four exterior anchors instead and choose an original egg avoiding them and D intersect A; it meets A and cannot enter W, so use it unchanged. The projected family has hitting number >=5.

## 3. No new cheap separating cut

Suppose a cut of H of capacity <=4 separates two projected eggs. Both meet A, so the cut splits A and its internal cost there is >=2. If all K corner ports have one color, assign all original W that color. This preserves separation of the two corresponding original eggs because a projected W-touching egg contains a used corner, and its exterior intersection is unchanged. The crossing count does not increase (the same attachment costs and no internal W crossings).

Otherwise K's internal cost is >=2 by bridgelessness. Thus the cut has exactly two internal crossings in A and two in K, no crossing attachment. Global connectivity of G implies A's boundary stubs split 2+2: for either nonempty side in A, its internal cut cost two plus its exterior stub count is >=4. Consequently K's four corners also split 2+2. The only balanced corner split of a 2-by-3 ladder at cost two is left pair versus right pair: if each end pair were split, the two end rungs would already cross, and cost two would force all rail edges and the middle rung not to cross, impossible. The exterior anchors at W's two ends therefore have opposite uniform colors.

In G, color all W beads uniformly by splitting W at a seam g with at least two W beads on each side (possible since W has >=4 beads), matching the two exterior anchor groups. This adds exactly two seam crossings to the unchanged two internal A crossings, no attachments. The resulting original cut has capacity four, and has at least two selected-cycle beads on each side. Any mincut represented by a cactus block other than this selected cycle can split at most one bead and has all other beads on one side. Hence the lifted cut is represented by this cycle itself. In particular every A bead has one color and the A partition is exactly one seam f inside A (the second boundary seam of the cycle cut). If A consists of a single bead this case is impossible.

Each of the two original eggs corresponding to the separated projections contains no crossing occurrence of f: both endpoints of such an occurrence lie in A, whose intersections were retained exactly, and would prevent a whole projection lying on one side. Hence both belong to F_f and must meet the unique critical bead j(f). This bead has at least three ports, so lies outside the thin interval W; both projected eggs still meet it. Since the lifted cut, and thus the H cut on A, gives it one uniform color, the projections cannot be separated. Contradiction.

Thus H has scramble number >=5 and is a proper multi-topological minor, impossible. QED.

## 4. Consequences and frontier

In a globally 4-edge-connected minimal nonmember, for any cactus cycle with no whole egg in a bead of a fixed order-five scramble:
- at most seven pinch beads (separate theorem);
- if cycle length >=34, at most fourteen fully separated four-port beads (separate path-certificate theorem);
- no four consecutive thin unpinched two-port beads (this theorem).

Hence an unbounded central cycle would require unboundedly many unpinched THREE-port beads. The unique critical-bead map j(h) localizes the remaining difficulty: every gap's critical bead must have >=3 ports. The simple six-vertex ladder argument cannot yet handle a strip of three-port beads whose critical beads lie inside the strip. Twisted transfer pairings and three-port overlaps remain the principal cases. This is a genuine partial reduction, not a proof of finiteness of the global-four-connected subclass or the full threshold m=4.