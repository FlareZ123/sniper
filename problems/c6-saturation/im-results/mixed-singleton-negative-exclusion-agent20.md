# No singleton far-leaf connector in a negative peripheral component

Agent 20, issue #5106, 2026-12-15. Author-level analytic result conditional on the preceding positive-budget theorem and the adjacent pure four-ear geometry.

## 1. Hub-path requirement

Let J consist of a single B vertex w with an actual leaf l, and write R for its port labels. The core neighbors of w are exactly R. For each of the two hubs x,y, the nonedge l-hub must have a simple five-path, so there is a simple four-path w-to-hub. Its first edge is w-a for a in R. The remaining three edges form a path a-to-hub avoiding w.

Classify these three-paths for a mark a. The two hubs have no common neighbor (the adjacent pure length-four ear would close a six-cycle with a two-path between the hubs). Every mark has exactly one hub neighbor; every B has no hub neighbor, and C have no mark or hub neighbors. A leaf cannot be interior. From a, a three-path to a hub avoiding w must have one of the following forms:

* a-B'-b-h(b), where B' is a second multiport containing a and another label b;
* a-b-c-h(c), where a-b-c is a two-edge actual marked path;
* a-b-h(b)-h(other), where a-b is an actual marked edge and h(other) is the other hub.

There is no other route. Starting through the hub of a would require a two-path from that hub to a hub, impossible by simplicity and absence of common neighbors. Starting through a B can only reach a mark on the next step to get to a hub. Starting through a marked neighbor gives exactly the last two alternatives. Vertices of the pure ear or another peripheral component cannot supply a missing two-path between hubs.

Therefore the external multiport/marked neighborhoods of R must enable **both** target hubs.

## 2. Negative F is impossible

By [the complete zero-positive exclusion](mixed-zero-positive-complete-agent20.md), a negative component has B>=1 and B+U+Q_++K<=2, so U<=1. A negative F is a singleton double with a far leaf and two leafless labels. If its resource is isolated, neither label has a marked neighbor or second multiport, contradicting Section 1. Otherwise U=1, and B>=1 forces Q_+=K=0. The whole resource slack must be exactly one merge: all multiports are doubles, marked group costs are 0/1, and F's resource component has exactly two resources. The second resource is either another double or one full marked group. Forestness implies that it shares exactly one label with the F double.

If the second resource is a double, write R={a,b} and the second pair {a,c}. The only available external three-path from a port of F to a hub is a-B'-c-h(c), reaching just one hub. If the second resource is a marked group, it has a leafless label a in R and cost at most one. A zero-cost group is a leafed edge, and a cost-one group is a one-leafed edge or an all-leafed three-mark tree. The only possible group is thus the edge a-c with c leafed. The only external three-path from R to a hub is a-c-h(a)-h(other), again reaching just one hub.

Both possibilities fail the two-hub requirement. Hence no negative component contains F.

## 3. No singleton with any far leaf

Any singleton B with a far leaf and at least three ports contributes at least one unit of X=t-M_B. If it has four or more ports, X>=2 contradicts U<=1. A triple must use the entire U=1 through X=1, leaving Z=0, so its resource is isolated. Section 1 again fails. A singleton with fewer than two ports cannot have a far leaf: core minimum degree two forces at least two ports at an internally isolated B. The two-port case is F, excluded above.

Thus **no singleton far-leaf connector exists in a negative peripheral component**. In particular N=1 now means exactly one negative L (the clean three-link with distinct leafless labels). All charges occur in nonsingleton connectors, except possibly far-free singleton multiports with at least three ports.

## 4. Consequences for L and isolated ordinary resources

If N=1 let e,f denote the two leafless labels of L. They cannot both occur on any multiport (not just a double): L requires a simple four-path e-to-f, which cannot traverse an intermediate B having only those two labels *as the entire two-path*, but it might traverse such a B if it has other neighbors. More precisely, for a multiport w containing e,f, a four-path e-to-f avoiding w gives a six-cycle. A four-path containing w can in principle avoid the disjointness argument when w has additional neighbors. For an isolated **far-free singleton triple** w, however, the only such four-path through w is via its third label c and one hub, which requires c of the hue of e or f. We do not assume a general exclusion of all multiports sharing e,f here. For a singleton double the disjointness is automatic; for a T double it is the clean-link structure that forces disjointness as in the earlier loose-source argument.

No ordinary active t=0 connector can coexist with L. Its zero-group witness labels are two leafed marks a,b and its representative has T2 inside that zero group, with at most one T3 label outside the actual group. There is no marked edge between this group and e,f (the group is full and e,f leafless), and T2 contains neither e nor f. Contact with both L far C requires T3 to contain both e,f, impossible. This argument uses the ordinary active representative in the cutoff proof, not a parity relaxation, and does not require U=0. Ordinary active t=1 is impossible when U=0, or when U=1 and Q_+=0 (it would merge a double with both labels of a zero group, forming a cycle). Ordinary active t=2 needs U>=2. Thus **all active BB components lie in the one or two positive connectors** whenever N=1.

Every ordinary isolated charged T is loose and incompatible with L by the literal profile calculation of [the one-resource exclusion](mixed-one-resource-zero-positive-agent20.md), Section 1. Consequently when N=1,U=0 all connector charges lie in positive connectors. When N=1,U=1, either charges are there or at a double in the unique merged resource component; no far-leaf triples can supply charges.

## 5. Residual budget

The previous two-unit budget remains exact. Its negative local-type choice is now removed:
* N=0: B=1,U=Q_+=K=0, epsilon=2.
* N=1: L only, B=1,U+Q_++K<=1, or B=2,U=Q_+=K=0. The epsilon constraints are in the complete zero-positive manuscript.

These are still conditional graph-level reductions, not an original solution. No independent review or census has been performed.
