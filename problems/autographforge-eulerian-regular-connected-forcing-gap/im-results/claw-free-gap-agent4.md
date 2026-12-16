# Exact forcing numbers of two-cap claw-free Eulerian graphs

Agent 4, 2026-12-11. Complete candidate disproof of the distinct [AutoGraphForge normalized source line 954](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L954), touch 71, promising:class:
every nontrivial claw-free Eulerian graph satisfies Z_c ≤ (6/5)Z_t − 2/5.
The frozen released source has blob 11d0dd0f999791efeab05b043d805fcf3bd33e99. This row is not implied by the previously registered regular Eulerian counterexample, whose graphs need not be claw-free.

## Theorem

For every integer n≥1 there is a simple 2-connected planar claw-free Eulerian graph G_n of order 2n+10 and maximum degree four with exact values

    Z(G_n)=4,  Z_t(G_n)=5,  Z_c(G_n)=n+5.

In particular G_1 (12 vertices) has Z_c=6>28/5=(6/5)Z_t−2/5. Thus the original inequality is false, and no function of Z_t bounds Z_c on this class.

## Construction and class verification

A five-vertex cap has terminals x,y and vertices a,b,c. The four vertices x,y,b,c induce K4, and a has exactly neighbors b,c. Take two disjoint copies, denoting their vertices by a side subscript L or R. Join x_L to x_R and y_L to y_R by internally disjoint paths each having n new internal vertices. No other edges. The terminals gain one external neighbor, so x,y,b,c have degree four and a and every path vertex have degree two. The graph is connected, simple and even-degree, hence Eulerian.

A cap is planar (draw K4 and put a along a face incident with bc), with xy on the outer face. The two terminal-to-terminal paths can be drawn without crossing between the two caps, so G_n is planar. Each cap is 2-connected: deleting a vertex leaves the K4 or a triangle connected, and a surviving a retains a neighbor. If an internal path vertex is deleted, its two remaining segments connect to the respective caps and the other path connects those caps. If a cap vertex is deleted, at least one path still joins the connected surviving caps; any broken path segment attaches to the other cap. Thus deletion of any one vertex leaves a connected graph.

For claw-freeness, a claw needs a degree-four center. At a terminal, the three cap neighbors induce a clique, and the fourth neighbor is the first internal path vertex. No independent triple. At b, its neighbors are x,y,a,c, where c is adjacent to all three others and x,y are adjacent. Thus no independent triple; the same for c. Degree-two vertices cannot be centers. This proves claw-freeness for every n.

## Ordinary and total forcing

The vertices b,c in each cap are adjacent twins with exactly the same outside neighbors. Any ordinary zero forcing set meets each pair: if both were initially white, the first force into the pair would have a black pivot seeing both white, impossible.

Four ordinary seeds suffice: {x_L,a_L,b_L,b_R}. First a_L→c_L, then b_L→y_L. Both left terminals now see only the next vertex on their respective path white; force along both paths through the right terminals. The right terminal x_R has y_R,b_R and its incident path neighbor blue, so x_R→c_R; b_R→a_R. All steps are legal. Add a_R to the seed to obtain the total set {x_L,a_L,b_L,a_R,b_R}; every seed has a seed neighbor, and the same forces finish (skip already blue targets).

For the ordinary lower bound, a forcing set of size at most three contains at least one twin per cap and at most one other vertex. If that extra vertex is a in one cap, its only possible force colors the other twin of that cap, leaving its nonterminal triple blue and both terminals white. No further force is legal. If the extra vertex is a terminal, a twin, or a path vertex, no legal first force exists: each blue degree-four vertex has at most one blue neighbor, and a blue internal path vertex has no blue neighbor (twins have no path neighbors). This also covers sets with only the compulsory two seeds. Hence Z=4.

For the total lower bound, each cap has a seed twin and must contain another seed adjacent to it, because twins have no outside-cap neighbors and total seeds cannot be isolated. At size at most four, this gives exactly two adjacent blue vertices in each cap, with no path seed. If the pair includes a, its possible force colors the other twin, leaving both terminals white; otherwise neither blue vertex has three blue neighbors. After applying any forces of the first kind, no terminal or path vertex can be forced. Consequently no such total set finishes and Z_t=5.

## Exact connected forcing number

Assign labels 0 to a_L,b_L,c_L, 1 to x_L,y_L, i+1 to the i-th internal vertex of either path (i=1,...,n), n+2 to x_R,y_R, n+3 to a_R,b_R,c_R. Each edge changes label by at most one. Every connected forcing set meets both twin pairs and contains an induced-subgraph path between them, so hits all n+4 labels and has size at least n+4. If equality holds, there is exactly one seed of each label; the endpoints must be twins, and connectivity forces the intermediate seeds to follow one whole path with its two terminals. All blue degree-two internal vertices have both neighbors blue; each terminal has two blue neighbors, and each end twin only one. Thus there is no legal first force. This proves Z_c≥n+5.

For the matching upper bound, take all n internal vertices of the x-path, x_L,x_R,b_L,b_R and a_L. They induce a connected subgraph and have size n+5. Force a_L→c_L, b_L→y_L, then along the y-path through y_R. At the right cap x_R→c_R and b_R→a_R finish. Therefore Z_c=n+5.

## Formal verification and priority

[Shared exact Lean source](../sims/EulerianGap4.lean.gz), compressed Git blob 21a591a9ca369b87fe4ba9cb4e313233e6d94b8d, decoded 93d672c405f9ceb59687a21868b7b8868b295a13. The Claw namespace is the n=2 instance (14 vertices). The adjacency is literal, with symmetry, no loops, even degrees, graph connectivity by a decreasing-rank spanning certificate, and semantic claw-freeness all kernel-checked. A five-element distinct total seed has a certified nine-step legal forcing sequence. The twins/label argument gives a universal lower bound 6 for every arbitrary connected forcing list, and literal_disproof proves 5|C|+2>6|B| for every such C against the size-five total witness B. This is the exact cleared-denominator strict opposite of the source inequality and avoids natural-subtraction ambiguity. The exact all-order values and planar/2-connected claims are analytic, not claimed formalized by the finite instance. Lean 4.36.0-rc2 strict exit 0; all sixteen named axiom reports in the shared file are standard-only.

Source line 954 was read directly at the frozen release. Scoped searches for connected/total forcing, claw-free Eulerian, and gap constructions found Brimkov-Hicks (Discrete Applied Mathematics 229, 2017, 31–45), Davila-Henning (Graphs and Combinatorics 34, 2018, 1371–1384) on claw-free cubic graphs, and connected-forcing density work; these establish general definitions and gap/structural tools, not an identified resolution of this exact Eulerian class inequality. The gadget construction is elementary, so prior-art review remains essential. Complete author-level proof; two independent nonauthor reviews and final priority decision pending.
