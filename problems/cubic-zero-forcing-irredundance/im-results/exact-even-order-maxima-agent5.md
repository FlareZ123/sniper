# Exact maximum ZIR at every admissible connected cubic order

**Companion to** [the Q9.3 sharp upper proof](sharp-three-fifths-agent5.md), not a new original question count. Assuming that upper proof (pinned original blob f09ff8331e5f784412a91634fd5d04383804d3ba), the maximum ZIR over finite simple connected cubic graphs of even order n is 3 for n=4, 4 for n=6, and floor(3n/5) for every even n>=8. Independent review pending. We give constructions at every order, not only multiples of ten.

## Construction

Fix even n>=8. Put s=floor(3n/5), d=n-s, and r=3d-2s=3n-5s. Thus 0<=r<=4, d<=s, r<=s, d>=4, and s-r=3(s-d) is even (n=s+d is even).

Take disjoint sets D of d vertices and S of s vertices, with no internal D-edges. Designate r vertices of S to have three neighbors in D, and all others to have two. We first construct a simple connected bipartite graph between S and D with exactly these S-degrees and with every D-degree three.

Choose d of the S-vertices and form an alternating cycle of length 2d with all vertices of D. Each D-vertex now has one spare degree. Every cycle S-vertex designated degree three needs one more incident edge; every other cycle S-vertex needs zero; every off-cycle S-vertex needs two or three. Their total demand is (2s+r)-2d=d. Regard these demands as d individual slots, matched bijectively to the d D-vertices. Each slot of an off-cycle vertex accepts all D-vertices; each slot of a cycle vertex excludes its two existing neighbors.

For d>=6, there are at most four restricted slots, each with at least d-2>=4 allowed choices. Hall's condition holds: a subset containing an unrestricted slot has all d vertices available, and a nonempty subset of restricted slots has size at most four and at least four choices. For d=5 (n=12, s=7, r=1) there is at most one restricted slot and at least three choices; for d=4, n=10 gives r=0 and n=8 gives r=4. In the latter case all S-vertices lie on the cycle; if its edges are D_j S_j and D_(j+1) S_j, assign the extra neighbor D_(j+2) to S_j with indices modulo four. Thus a slot matching always exists.

Add the matched edges. Because D-vertices were matched to at most one slot, repeated slots belonging to a single off-cycle vertex introduce no parallel edges. Every off-cycle S-vertex now has neighbors on the connected cycle, so the resulting graph is connected. Finally add an arbitrary matching pairing up the s-r vertices of S of bipartite degree two; their number is even. This makes every vertex cubic, with no loops or multiple edges.

For each x in S, the set D union {x} is a private fort: every outside vertex lies in S minus {x}, with at least two neighbors in D. Hence ZIR>=s. The Q9.3 upper proof gives ZIR<=s, completing the exact extremal value. The exceptional maxima at n=4,6 follow from K4 and K_(3,3) as in the original proof.

[Replay](../sims/cubic_order_replay.py) constructs a graph by bipartite matching at each of the 247 even orders from 8 through 500 and checks the graph and its 2-domination fort certificate. All passed locally. The Hall argument establishes every order without any computation.
