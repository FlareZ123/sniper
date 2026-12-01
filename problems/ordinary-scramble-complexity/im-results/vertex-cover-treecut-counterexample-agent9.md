# A vertex-cover refinement of screewidth is not an exact scramble dual

Agent 9, 2026-12-01, Issue #154. Candidate theorem; independent review and external novelty assessment pending.

## 1. Statement

For a tree-cut decomposition (T,{X_t}) of a finite connected loopless multigraph G, define its **vertex-cover tree-cut width** to be the maximum of:

* the ordinary edge adhesion |delta(U)| of every tree link, where U is the union of bags on one side;
* for every node t, |X_t| + tau(J_t), where J_t is the graph of G edges joining distinct components of T-t (their bag unions), ignoring edges incident to X_t, and tau is minimum vertex cover cardinality.

Write vcscw(G) for the minimum of this width over tree-cut decompositions. Empty bags are permitted. Multiplicity matters in link adhesions but not vertex covers.

This is a natural strengthening of the known inequality sn<=screewidth: in fact sn(G)<=vcscw(G). To prove it, suppose a decomposition has width <k and a scramble has order at least k. Each tree link defines a cheap cut, with unique allowed shore containing a whole egg. Orient the link toward that shore. A sink t exists. Every egg must meet the bag X_t or cross between the branches of T-t, since the branch opposite t at an incident link has no whole egg. Thus X_t plus a vertex cover of J_t hits every egg, fewer than k vertices. Contradiction.

**Counterexample theorem.** There is an explicit 25-vertex loopless multigraph G with

    sn(G)=7 < vcscw(G)=8.

Thus merely replacing interbranch edge counts by vertex cover in screewidth does not give a min-max theorem. The obstruction already occurs with six edge-inseparable bags and only 15 interbag occurrences. This is separate from the arbitrary-orientation and weighted-decider barriers.

## 2. Construction and partition charge

Use six bags B_0,...,B_5. Create ten independent port gadgets; a gadget (c; L) consists of one center port in B_c and one distinct leaf port in B_l for each l in L, with an edge from the center to each leaf. Ports of different gadgets are all distinct. The list is

| gadget | center | leaves |
| --- | --- | --- |
| 1 | 1 | 2 |
| 2 | 1 | 3 |
| 3 | 3 | 4 |
| 4 | 1 | 0,3 |
| 5 | 2 | 1,3 |
| 6 | 2 | 1 |
| 7 | 0 | 5 |
| 8 | 0 | 4,5 |
| 9 | 1 | 0,3 |
| 10 | 3 | 2,4 |

The resulting bag sizes are (4,6,4,6,3,2). Within each bag put nine parallel edge occurrences between every distinct pair of its ports. No other vertices or edges. Every cut of capacity less than 9 preserves whole bags.

For any partition of the quotient into a central set D and branch cells P of the remaining bags, the minimum number of vertices needed to delete all of D's ports and cover all interbranch edges not incident to D equals

    |ports(D)| + #{gadgets with a surviving interbranch edge}.     (1)

Indeed the crossing edges of each gadget form a star (or are empty), and distinct gadgets use disjoint ports. This is exact. If no branch cell contains a whole egg, the set counted in (1) hits all eggs: any egg avoiding the central vertices and the selected cover is connected inside a single branch cell.

For convenience a string such as 015 denotes the union of bags 0,1,5.

## 3. Exact scramble number seven

The cheap proper cut pairs at threshold 7 are listed below. The chosen forbidden shore in the last column is contained in either 0125 or 045.

| shore / complement | capacity | forbidden |
| --- | --- | --- |
| 0 / 12345 | 5 | 0 |
| 0123 / 45 | 5 | 45 |
| 04 / 1235 | 6 | 04 |
| 01234 / 5 | 2 | 5 |
| 05 / 1234 | 3 | 05 |
| 0125 / 34 | 6 | 0125 |
| 01235 / 4 | 3 | 4 |
| 045 / 123 | 4 | 045 |
| 01345 / 2 | 5 | 2 |

The list follows by summing the interbag occurrences in the ten gadgets. The six singleton ports in bag 3 and one connected egg following the bag path 4--0--1 give seven pairwise disjoint eggs. The path egg can use gadget 8 from bag4 to bag0, an intrabag edge in bag0, and gadget 4 (or 9) from bag0 to bag1. Every one of these seven eggs meets both 34 and 123, so none lies wholly in either 0125 or 045. By the table no cheap cut separates two whole eggs. This is a disjoint order-seven scramble.

To exclude an order-eight scramble, assume one exists. Every cut of capacity <8 has a unique allowed shore containing a whole egg; a cheap shore with fewer than eight vertices is forbidden.

1. Consider partition P=(12,3,4,05), with no central bag. The seven split gadgets are 2,3,4,5,8,9,10. Thus (1) has value 7. Shores 3,4,05 have respectively 6,3,6 vertices and capacities 7,3,3, so all are forbidden. The shore 12 has capacity 7. If 12 were forbidden too, the partition would give a 7-vertex hitter. Thus 12 is allowed and 0345 forbidden.
2. Consider partition P'=(1,2,0345), with split gadgets 1,2,4,5,6,9,10. Again (1) has value 7. Shore 2 has four vertices and capacity 5, hence is forbidden; 0345 was just shown forbidden. Therefore bag 1 must contain a whole egg, or this partition would give a 7-vertex hitter. (The singleton bag 1 cut is not cheap, so this conclusion does not contradict small cardinality.) The cheap cut 015 / 234 has capacity 7. As bag1 lies in 015, the shore 234 is forbidden.
3. Delete all six ports in bag 1 and take branch cells 234 and 05. Among surviving edges, only gadget 8 crosses the two branches. By (1) the charge is 7. Both branches are forbidden, contradicting the hitting requirement.

Hence sn(G)=7.

## 4. No vertex-cover tree-cut width below eight

Suppose such a decomposition exists. Its edge adhesions are at most 7, so no bag B_i can be split between two tree nodes. We may prune empty dangling leaves and suppress degree-two empty nodes: the latter two links represent the same bipartition, and their replacement changes no other node branches or adhesions.

At the tree node containing all six ports of bag 1, no other B_i can be assigned (the smallest other bag has two ports). Its branches partition the five remaining bags into nonempty cells. The node cover budget beyond the six central vertices is at most one. After ignoring gadget edges incident to bag1, the active gadget supports are

    gadget 3: {3,4}
    gadget 5: {2,3}
    gadget 7: {0,5}
    gadget 8: {0,4,5}
    gadget 10: {2,3,4}.

Each split support contributes one to (1). If no support is split, all five bags must be in the same branch, but the cut isolating bag1 has capacity 8, not permitted. If one support is split, removing the other four unsplit-support constraints must disconnect the five bags. Only removing gadget 8 disconnects them: for every other single removal, the remaining supports connect all five. Removing gadget 8 leaves exactly the two components 05 and 234. Therefore there are exactly two branches, with shores 05 and 234.

Take the first node in branch 234. The parent branch is 015. Exactly seven gadgets (1,2,4,5,6,8,9) have crossing edges between 015 and 234, each with a unique crossing occurrence. Let D be the set of whole quotient bags assigned at this node.

If D is nonempty, its central vertex cost is |ports(D)|. For each of the seven crossing gadgets, the contribution to the node cover can disappear only if its port on the 234 side is in D. These are all distinct ports. Every bag in 234 has at least one port belonging to an internal gadget, namely gadget 10, which is not among those seven. Therefore the central cost minus the number of disappearing crossing gadgets is at least one. The total node cost is at least 7+1=8.

If D is empty, the parent crossings still contribute seven. There must be at least two nonempty child branches, by pruning and suppression of empty degree-two nodes. Gadget 10 has support all of 234, so at least one of its two star edges crosses between children. Its independent port charge gives node cost at least eight again.

This contradiction proves vcscw(G)>=8.

## 5. Width-eight decomposition

Take an empty root with five child branches 0,12,3,4,5. The 12 child is itself an empty node with two leaf children 1 and 2; every other child is a leaf carrying the corresponding bag. Link adhesions are 5,7,7,3,2,8,5, respectively. The root has eight crossing gadgets; the empty 12 node has seven crossing gadgets; leaves have widths equal to their bag sizes, at most six. All widths are at most eight, so vcscw(G)=8.

## 6. Exact replay and implications

[Standalone JS checker](vertex-cover-treecut-counterexample-check-agent9.js) exhausts all 877 partitions with a designated possibly empty central bag set, checks orientation feasibility by the exact port-partition charge criterion, and runs an exact subset DP for the proposed decomposition width. It finds at k=7: two feasible orientations and no width<7 decomposition; at k=8: zero feasible orientations and no width<8 decomposition; at k=9: zero feasible orientations and a width<9 decomposition. The analytic proofs above do not depend on the search.

The gap arises because a cheap forbidden shore covering a component of G-H need not itself be a valid disjoint branch shore after deleting H: ordinary scramble permits overlapping forbidden shores in a hitting obstruction. A simple replacement of edge counts by vertex-cover costs in tree-cut duality therefore cannot solve Q6.4. More general decomposition/abstract separation dualities remain possible. We do not claim a result about all such dualities or general complexity.
