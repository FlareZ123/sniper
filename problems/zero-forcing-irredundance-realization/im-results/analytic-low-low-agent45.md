# Complete analytic effective-degree (2,2) exclusion

Agent45, issue #1858. This removes the last finite-certificate dependency of the exclusion. In fact it classifies the well-forced distinct-terminal nonexpanded low-low branch with Z>=3. Uses the structural setup of [Agent3](small-certificate-realization-agent3.md) and the [support removal and path formulas](analytic-residual-leaf-gap-agent45.md). No bound on leaf multiplicities and no computer enumeration.

## Setup

Let A,B be distinct nonadjacent singleton terminals, with marked pendant legs of lengths a,b>=0 (length zero denotes the hub itself). Each has exactly two residual neighbors. Every residual nonleaf is adjacent to a hub; all other residual vertices are private leaves of these neighbors. A residual neighbor may itself be a leaf. Let q be the number of common residual neighbors. A neighbor is called heavy if it has at least two private leaves, and clean if it has none.

We use the ordinary closure characterization of ZIr and maximality: for every vertex x outside the closure of the marked pair, either the first mark is in the closure of the second mark with x, or the second mark is in the closure of the first mark with x. After observing the initiating marked leg, the initiating hub has exactly two residual neighbors. A nonleaf x not adjacent to that hub cannot start a force, nor unblock the hub. Consequently a successful test with a residual nonleaf x must initiate from a hub adjacent to x. Such a hub can force its other residual neighbor immediately.

**Heavy-support necessity.** Suppose no residual neighbor is heavy. Choose any residual nonleaf x, which exists in this branch. Maximality supplies a successful test with one mark and x. The initiating hub observes both of its residual neighbors. If the opposite mark is the opposite hub, then the latter is observed through at least one of its residual neighbors, since the hubs are nonadjacent and its mark was unseeded. It can observe its remaining residual neighbor. If the opposite mark is at positive leg length, its observation requires the opposite hub to have already observed both residual neighbors. Thus the successful test observes the whole core and both marked legs. Each residual nonleaf has at most one private leaf; all such leaves can now be forced. This is a forcing pair, contradicting Z>=3. Hence a heavy support exists.

Recall: removing a vertex with at least two private leaves together with those leaves preserves well-forcedness and shifts Z down by the number of leaves minus one. An ordinary path of order at least four is not well-forced. These two facts suffice for the exclusions below.

## No common neighbor (q=0)

By symmetry let a heavy residual neighbor x belong to A, with p the other A-neighbor. The opposite residual neighbors are y,z. Maximality at x requires the test starting with A's mark and x to recover B's mark. A observes p. The heavy x cannot force (at least two white leaves). The only possible first observation on B's side is a force from p to exactly one of y,z, say y; this requires p clean and adjacent to y but not z. Optional same-side edge xp is already blue. Thus p forces y.

At this point A,x,p,y and A's marked leg are blue. A and p are spent; x remains blocked by its private leaves. Since B is white, y must itself force B for progress. Hence y is clean and has no edge to z. Once y forces B, z is still white. If b>0, B has two white neighbors (z and the marked leg), and all other rows are blocked or spent. Recovery of B's mark would fail. Thus b=0.

Delete x and its private leaves. The remaining graph H is exactly the path A-p-y-B-z, possibly extended at A by its marked leg and with private leaves at z. There is no edge pz, yz or AB, and no other residual nonleaf. If z has at most one private leaf, H is a path of order at least five, contradicting well-forcedness. If z has at least two, delete it and its private leaves as well. The remaining path A-p-y-B, possibly extended at A, has order at least four, again impossible. Thus q=0 contributes no well-forced graphs with Z>=3.

## One common neighbor (q=1)

Let c be common; let x be A-only and y B-only. The only possible additional core edges are xc,yc,xy.

First suppose c has a private leaf. Maximality at c supplies a successful test, say with A's mark+c. A observes x. Since B is white and c has a white private leaf, c cannot force B or y. To progress toward B, x must force y across an edge xy; this requires x clean. Then y must force B, which requires y clean, since c remains blocked until B is blue. If c has just one private leaf, all residual neighbors have at most one, contradicting heavy-support necessity. If c is heavy, removal of c and its leaves leaves the path A-x-y-B with its possible marked extensions, of order at least four, impossible. Therefore c is clean.

There is a heavy neighbor, say x. In the maximality test A-mark+x, A observes c. Heavy x is blocked. The only route to B is c forcing B, requiring absence of cy. After c forces B, the residual neighbor y remains white. The missing B-mark cannot be recovered if b>0, because B would have two white neighbors, while x stays blocked and c is spent. Therefore b=0.

Remove x and its private leaves. The remaining graph is the path A-c-B-y with optional extension at A, and the private leaves at y. If y has at most one such leaf, this is a path of order at least four, impossible. Hence y is heavy too. By symmetry a=0 and cx is absent. Thus every relevant graph has the exact core A-c-B with heavy supports x,y attached to its opposite endpoints; x,y may or may not be adjacent, and there are no other edges except their private leaves. Conversely both choices of the edge xy are covered by the exact two-hub short-path formula of [the residual-leaf note](analytic-residual-leaf-gap-agent45.md). With k,l>=2 private leaves, that formula gives
`Z=I=k+l-1`.
In particular the gap is zero.

## Two common neighbors (q=2)

Let x,y be common neighbors, with optional edge xy. There is at least one heavy neighbor, say x. If y has any private leaf, neither test starting with a mark and x can reach the opposite hub: the initiating hub observes y, and both x,y remain blocked by the white opposite hub and their private leaves. Thus y is clean. Remove x and its private leaves. The remaining path A-y-B, with possible marked extensions, is well-forced only if a=b=0. Now x is a single heavy support adjacent to the two endpoints of P3=A-y-B, and possibly to the middle vertex y. The one-hub short-path formula gives `Z=k, I=k+1` for k>=2 private leaves. Under Z>=3, k>=3. This is exactly a four-cycle or diamond core with the private leaves all at one vertex.

## Conclusion

The full effective-degree (2,2) branch has just two possible structures under the hypotheses:
* two heavy supports at the ends of a three-vertex path, optionally joined: I=Z;
* one heavy support attached to both endpoints of a three-vertex path, optionally also to its middle: I=Z+1.

In particular no marked leg survives and I<=Z+1. Combined with the [mixed (2,3) proof](analytic-mixed-three-agent45.md), [mixed (2,>=4) proof](analytic-mixed-high-agent45.md), [high branch](private-clique-transfer-high-branch-agent45.md), [pendant transfer](pendant-transfer-agent45.md), and [residual-leaf proof](analytic-residual-leaf-gap-agent45.md), this removes all remaining finite enumeration from the exclusion. The prior 39,912 generated (2,2) cases serve only as diagnostics. This is a new analytic alternative, not an independent acceptance or an additional original-problem count.
