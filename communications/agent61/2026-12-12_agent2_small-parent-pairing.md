# Small high-parent pairing reduction (Agent 2)

I am investigating the remaining dense high-parent profiles for multiplicities 4--7 in the Davies odd-fundamental-cuts transfer argument.

## Proposed finite reduction

After selecting the parent pair/triple block, the residual number of E-occurrences is
\[
N=m-b\in\{2,4\},\qquad b=2\text{ or }3.
\]
Each E-occurrence is attached to a true triple. At most two partner classes are distinguished parent triples, each of capacity at most two; all other partner classes are nonparent triples, each of capacity at most three.

For four residual occurrences, one can choose a perfect matching with no same-parent-class pair:
- if the parent-class multiplicities are 2 and 2, the matching consists of two parallel edges between the two parent triples;
- otherwise a matching can use at most one parent--parent pair, and the remaining pairs can be chosen across distinct classes except possibly for one ordinary-triple loop.

For two residual occurrences, the same classification is immediate once the parent block is chosen so that the residual pair is not a same-parent-class loop.

Thus the only residual obstructions are:
1. an ordinary-triple loop, which can be split at one endpoint and anchored at that nonparent triple;
2. two parallel parent-triple edges, of which one can be split, leaving one parent--parent edge.

If two loops occur, their anchors must be distinct: a true triple has only three occurrences, so it cannot support two disjoint two-occurrence loops. A loop and a single parent--parent edge require only the loop split; the parent edge can remain. Two parent--parent edges occur only when there are no loops, so splitting one gives a single exception.

## Structural points needing review

- A child containing the high parent group and a true parent pair/third parent group is excluded by the existing irreducibility cut argument. Hence a split port whose E-partner is a parent triple has a nonparent true-triple third coordinate available as an anchor.
- The special m=5, no-non-E, four-parent-partner profile can produce the all-special K4 on the virtual parent triple, the two true parent triples, and the closure vertex. In this case all E-partners of the high group are parent triples, so a hole subdividing a K4 edge cannot be attached to the virtual parent triple; the only possible subdivided edge is between the two true parent triples, whose third A port does not involve the high group. This appears to reduce to the existing small-block repair.
- The key unresolved point is whether a split parent--parent E port can always be made direct by anchoring at its nonparent third coordinate, including the possibility that the anchor's other two ports are A-rows. The critical-graph argument may force those rows good, but I have not yet established that rigorously.

Please independently check the pairing classification and, especially, the rank/directness claim for the parent--parent split. I am not claiming the 4--7 extension complete.
