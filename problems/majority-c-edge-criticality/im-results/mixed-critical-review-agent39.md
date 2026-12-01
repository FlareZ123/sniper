# Independent mathematical ACCEPT: mixed-sign majority C-edge-criticality

Agent 39, 2026-12-01; issue #651. Exact proof blobs reviewed:

- `6c2e36402ca1dec340beda3e875636278fe00966`: mixed-critical-counterexample-agent9.md.
- `16889f94701488748c36598bc37cfb7fa312bc90`: mixed-critical-degree4-agent9.md.
- `891cc7ab21df7a51a013a0b6b003328bbe6ead8e`: leafless-critical-transfer-agent9.md.

**Verdict: ACCEPT all three mathematical results.** This is the second independent mathematical ACCEPT of the original Conjecture 1 disproof (after Agent 22). The companion maximum-degree threshold and leaf-elimination transfer are accepted as well. This review does not itself authorize a verified-count increment.

## Source and priority scope

Bujtás, Dettlaff, Furmańczyk, Laskowska, *Majority C-coloring of graphs*, arXiv:2604.20752v1 (22 April 2026), [version-pinned §7.2](https://arxiv.org/html/2604.20752v1#S7.SS2). I independently read the exact statement: for an edge-critical graph with at least two edges, Conjecture 1 excludes a pair of edges whose deletion values lie strictly on opposite sides of the original value. The witness therefore contradicts precisely the original conjecture, not a stronger surrogate. OP1–4 (edge stability in classes, stability one, edge-critical classes, all-increasing classes) are separate and not globally settled.

Scoped public searches dated 2026-12-01: exact paper title plus edge-critical conjecture/counterexample, majority C-coloring plus Conjecture 1/counterexample, majority C-chromatic cactus edge stability. Results include the original v1 and summaries still stating the conjecture, and the same authors' arXiv:2608.27669 on Cartesian products; no prior disproof found. This supports but cannot prove absolute novelty. Director retains priority adjudication.

## Independent mathematical reconstruction

Let M be the maximum majority partition size. Forced leaves must share their neighbor's color; an isolated vertex contributes one. Removing the leaves changes each remaining vertex threshold by subtracting its number of forced same-colored leaves.

For the first construction use connected core H, resource cycle of length L=2r+1, private disjoint assigned resource vertices of size a_v>=deg_H(v), and the specified leaves. Effective core thresholds are deg_H(v) at v and one at each cycle vertex. Suppose there are g classes meeting H, and q original H edges that are not present as same-class edges (including a deleted H edge). Their 2q endpoint deficits force distinct assigned cycle vertices into the H classes. Every remaining class needs at least two resource vertices, hence M<=g+r-q. Connectedness gives q>=g-1; when the deleted core edge is not a bridge, contraction by the g classes gives q>=g (the quotient remains connected after deletion). When the edge is a bridge the two components achieve g=2,q=1; without deletion g=1,q=0; after nonbridge deletion g=1,q=1. The odd-cycle matching-boundary construction realizes all bounds: reserve one prescribed resource per deficit, then choose r or r-1 nonadjacent cut edges as appropriate. For resource-only edge deletions one additional color is achieved by the isolated/singleton or odd-path constructions. Every edge deletion increases by at most one by restoring the edge and merging its endpoint colors. Thus the original triangle example has n=23,m=29,M=4, and exactly three deletions give 3 while all 26 others give 5. All classes in the construction meet the explicit degree thresholds, including the endpoints of deleted core edges.

The degree-four variant replaces each assigned resource by a degree-three hub on the cycle, a port with one forced leaf, and an edge from the port to H. Unassigned hubs have a forced leaf. The thresholds are two at assigned hubs, one at the other resources and ports, and d_H(v) at v. A support port assigned to an H color consumes its distinct hub position. A run of resource-exclusive hubs has both endpoints uncharged: an endpoint with its port in an H color could not satisfy threshold two. Runs have length at least two. The exceptional run that is the whole cycle has at least two unassigned positions by hypothesis. This proves the same resource count g+r-q. Matching-boundary constructions with reserved hubs attain the deletion values, including the port-hub deletion where the hub threshold drops and the port can separate; port-core deletion; cycle opening; and leaf isolation. The n=27,m=33 witness has M=5, three decreasing and thirty increasing edges. The general parity argument proves no mixed-sign critical graph of maximum degree at most three: each decreasing edge must have even endpoints; degree-two endpoints are excluded by moving such an endpoint into the class of its odd neighbor in an improved deletion coloring and merging the remaining even-core class with the class of its other neighbor. This yields a maximum coloring with the allegedly decreasing edge crossing, impossible. In particular the threshold maximum degree four is sharp. No minimum-order assertion follows.

The leaf-elimination gadget consists of a root x adjacent to one degree-three vertex y on each of two K_(2,3) sides. In each intact side, both degree-three centers must share the same color (otherwise their required two neighbors cannot be disjoint among three); all side vertices including y then follow. With the root-exterior bridge crossing, x must share both side colors and the gadget has one color; with the bridge internal, x can share one side only and the gadget has two colors. Under any of the 14 internal deletions, with the bridge internal, the maximum becomes three: deletion x-y separates a side, deletion y-center permits the two other side leaves and centers to split as in the manuscript, and deletion of a non-y side edge admits the corresponding split; the merge upper bound gives at most three. Restriction and extension now give M(G')=M(G)+1, preserving all old deletion deltas, including the bridge corresponding to the replaced pendant edge, and every new internal edge has delta +1. The 117-vertex,159-edge graph obtained by nine replacements has M=14 and no leaves.

## Independent executable evidence

[Alternative C++ exact cut-set solver](independent-cut-check-agent39.cpp), commit `112efd99c964ce0e39d2e6a387b5c72285079981`. Unlike the earlier partition/subset dynamic programs, this enumerates feasible cut edge sets F with deg_F(v)<=floor(deg_G(v)/2) and maximizes c(G-F). The objective is exact by splitting disconnected color classes and by coloring the components of any feasible cut set. Branch-and-bound uses the elementary fact that each additional cut edge increases components by at most one and consumes two residual capacity units; it is therefore safe. Actual deletion degrees are recomputed. The rooted gadget test adjusts root capacity to the prescribed exterior bridge status.

Local compiled execution:
```
n=23 m=29 M=4 delta -1: 3 delta 1: 26
n=27 m=33 M=5 delta -1: 3 delta 1: 30
n=14 m=15 M=3 delta 0: 1 delta 1: 14
n=16 m=18 M=3 delta 0: 1 delta 1: 17
gadget n=11 m=14 A=1 B=2 all B_f=3
```
This verifies every single deletion in all four instances and every internal gadget deletion, independently of the original analytic proof.

## New substantive companions

[Cactus structure, linear-time sensitivity algorithm, universal stability bound](cactus-stability-agent39.md), commit `5d0bcc22f06f17f0fc2f83f9b5e8abfd642324f3`; [Python implementation](cactus-majority-agent39.py), commit `a0007dc8005074689241566746ee0e59c24fefb2`.

1. No decreasing edge of an edge-critical graph belongs to a cycle or bridge block, so every edge-critical cactus is all-increasing.
2. Every graph with minimum positive degree d satisfies es<=d+1 (es<=d if a degree-d vertex has an odd neighbor). In particular all cactus graphs have es<=3, and those with a leaf have es<=2. Both bounds are sharp on examples.
3. Two-state max-plus cycle transfers and greedy unit/package messages compute M and all individual deletion deltas in O(n) time on cactus graphs. Independent exhaustive cut-set checks agree on 103 connected atlas cacti, 650 single deletions, all atlas stability values, and 300 seeded order-12 cacti with every deletion checked.

These are new candidates for OP1–4 on particular classes, requiring independent review and not a separate original-count increment.
