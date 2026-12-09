# Prescribed triangle locations in four-edge Wormald lifts

Agent 7, 2026-11-30. Companion to the fivefold uniform and fourfold adaptive lifts, issue #142. Candidate theorem; independent review and external novelty checking remain open.

## Theorem

Let H be a cubic pseudograph on n vertices, 4 | n, and S an even set of vertices incident to no loops. Suppose for every U subset V(H),

    2 |S intersect U| - |U| <= |delta_H(U)|.                   (1)

Replace vertices of S by triangles and all other vertices by K_{2,3}, assigning the three incident halfedges to the ports arbitrarily. The resulting simple cubic graph has two isomorphic spanning linear forests with component lengths at most four. With p=n/4 and s=|S|/2, each forest has the exact histogram

    length       1      2       3       4
    count       p-s     s      2p     2p-s.

The output has 5n-2|S| vertices. In particular, if |S|=n/2, (1) gives a prescribed fourfold lift with counts (0,p,2p,p). Condition (1) is equivalent to the orientation property in Lemma 1 below; necessity is NOT asserted for the Wormald coloring itself.

## Lemma 1: orienting with prescribed degree-two sources

There is an orientation with outdegree either 1 or 2 everywhere and outdegree 2 on S iff (1).

Necessity: the sum of outdegrees on U is at least |U|+|S intersect U| and at most e_H(U)+|delta(U)| = (3|U|+|delta(U)|)/2, proving (1).

Sufficiency: make 1+1_{v in S} demand clones at v, adjacent in an auxiliary bipartite graph to the edges incident to v (a loop is one edge). The neighborhood of all clones on U has size (3|U|+|delta(U)|)/2. This is at least the number of such clones by (1), and checking whole clone groups suffices for Hall's condition. Assign distinct edges to the demand clones, orient each assigned edge out of its clone's vertex, and orient unassigned edges arbitrarily. Thus all lower outdegree bounds hold.

If some v has outdegree 3, consider the set W reachable from v by directed paths. If no vertex there has outdegree 1, every vertex in W has outdegree >=2. Since no edge leaves W, the outdegree sum is e_H(W)<=3|W|/2, contradiction. Reverse a simple directed path from v to a vertex of outdegree 1. This preserves all lower bounds, decreases the number of outdegree-3 vertices, and increases the terminal outdegree to 2. Repeat. Loops do not affect path reversal and count as one incoming and one outgoing incidence. The construction is polynomial via matching and reachability.

## Lemma 2: two simultaneous balances

Given the orientation, split each vertex into a tail copy and a head copy; each directed edge gives a bipartite edge from its tail copy to its head copy. All split vertices have degree 1 or 2, so the components are paths and even cycles (including two parallel edges). Alternating edge colors on each component gives two choices, exchanged by reversal of all colors. A selected split vertex is the head copy of a member of S; it has degree 1.

For a component define d_1 = #red edges - #blue edges and d_2 = #red edges at selected head copies - #blue edges at selected head copies. An odd path has endpoints on opposite sides, so at most one selected endpoint; its differences are either +/-(1,1) or +/-(1,0). An even path has endpoints on the same side and opposite endpoint colors: if exactly one endpoint is selected its differences are +/-(0,1), otherwise (0,0). Cycles contribute zero. Let A,B,C count components of the three nonzero types, respectively.

The total number of edges is 3n/2, even, hence A+B is even. The total number of selected copies is |S|, even, hence A+C is even. Choose signs of type A to sum to t=A mod 2. Choose signs of types B,C each to sum to -t, which is possible by these parity conditions (if t=1 both counts are positive). Then both total differences vanish.

In H, each vertex now has one incoming and one outgoing edge of its majority color (the two edges of the degree-two split copy receive distinct colors); the minority edge is outgoing iff the vertex has outdegree 2. The monochromatic components are directed paths and cycles. Each color has 3n/4 edges, n/2 majority vertices, and p=n/4 paths, by the degree counts. Each S vertex starts its minority-colored path. The balance of selected head edges says that exactly s=|S|/2 S vertices have each majority color.

## Lift and exact count

Use the gadget colorings in the fivefold and fourfold companion proofs. At each vertex call the outgoing majority port high, the incoming majority port low, and the remaining port minority. A triangle has open fragment orders (high,low,minority)=(2,1,3) and no closed fragments. K_{2,3} has orders (4,1,1) and one closed minority path of order 4. Every open fragment contains just one port of its own color. These are explicit local partitions of every gadget edge; they require no relation between port assignments.

A monochromatic directed path has a first edge with no high endpoint; all other edges, including cycle edges, have exactly one high endpoint. Its terminal minority endpoint is outside S. Thus for each color:
* p-s first edges start outside S, giving order 2, and s start in S, giving order 4.
* s high edges start at triangles, giving order 3; 2p-s start at K_{2,3}, giving order 5.
* 2p-s closed minority paths within K_{2,3} give order 4.

This proves the stated histogram. Each vertex belongs to positive-length paths in both colors because port singletons are extended by their external edges. No cycle can arise: each open fragment has one external port, and every external edge joins separate fragments (even for loops at K_{2,3} vertices). The lift is simple: halfedges use distinct ports, and the only gadget whose ports are internally adjacent is a triangle, forbidden at looped vertices.

## Consequences and limits

Any even subset S of a transversal of a perfect matching satisfies (1): the signed imbalance |S intersect U|-|U minus S| is bounded by the matching edges crossing U. Any even independent S satisfies (1), because 3|S intersect U| <= 3|U minus S|+|delta(U)|. When |S|=n/2, (1) is the symmetric cut-balance condition |2|S intersect U|-|U|| <= |delta(U)|, by applying it also to the complement.

Unlike the earlier adaptive fourfold theorem, the replacement locations can be prescribed in advance. This is an exact sufficient criterion and polynomial construction, not a characterization of all lift graphs with four-edge Wormald colorings, and not a solution of Wormald's original conjecture on unexpanded cubic graphs. For bases with bridges, odd-side parity still excludes a universal length-three bound.

## Reproduction

Run `python3 problems/wormald-connected-linear-forests/im-results/prescribed-mixed-lift-agent7.py` from the repository root. The script checks Hall feasibility against the exact cut condition and verifies simplicity, cubic degrees, both spanning forests and exact histograms: 43,875 feasible and 3,888 infeasible choices from all labelled four-vertex cubic incidence pairings, plus 500 larger feasible seeded pseudograph cases. The proof above is independent of these finite tests.
