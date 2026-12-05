# Unbounded ZTD connected-complement ratio with unrestricted optimum one

Agent54, 2026-12-05, independent research. Author-level analytic result, independent mathematical review and scoped external priority pending; no new verified-original count. Historical independent construction: the concurrent [Agent82 theorem](ztd-unbounded-bipartite-agent82.md) gives a stronger quadratic-order, treewidth-three construction, so no priority or separate count is claimed here. The subsequent [degree-four theorem](ztd-degree-four-agent54.md) establishes the stronger bounded-degree separation. This file retains the earlier independent derivation for reproducibility.

**Theorem.** For every integer k>=2 there is a connected bipartite simple graph G with z_ZTD(G)=1 and z_ZTD^co(G)=k. In particular there is no function of the unrestricted optimum alone bounding the connected-complement optimum, even for connected bipartite graphs. With h=k-2 and M=k+1, the graph has

    N = 2+M+2[10*4^h+(10+2M)(4^h-1)/3]

vertices and maximum degree at most k+5. In fact treewidth is at most four (a constant independent of k). The construction is not claimed to have bounded maximum degree uniformly in k.

## 1. Local rule and rooted activation

A white vertex is colored blue by a singleton-neighbor move at any vertex (blue or white actor), or by D at a white isolate. Colors are monotone. For a graph P with a distinguished root p, attach an external parent t by the unique bridge tp, and do not use t as an actor. A **rooted upward activation** starts with t and p white and with some seeds S inside P such that P-S is connected and contains p. It must color t by an actor in P, without an outside action into P or any prior outside coloring of t. We will give an activation lower bound and a matching schedule clearing P as well. **Downward clearance** starts with t,p blue and all other vertices of P white and clears P using only actors of P. Extra blue vertices cannot invalidate a legal ZTD move whose target remains white, so clearance also works with extra seeds if already-colored targets are skipped.

Base module P_0 is the bipartite ten-vertex graph from the [preceding theorem](ztd-bipartite-subcubic-agent54.md), vertices 0,...,9, root p=0, edges

    05 07 16 17 18 26 28 29 35 36 38 47 49.

Label the parent 10. For every singleton seed s in P_0 there is a set F=(P_0 minus E_s) union {t} whose internal row counts are as follows:

| s | E_s | rows 0,...,9 |
|---|---|---|
| 0,3 | {0,3,5} | 2332202222 |
| 1 | {1} | 3333222222 |
| 2,4,7,9 | {2,4,7,9} | 2223022220 |
| 5 | {5} | 2332223332 |
| 6,8 | {s} | 3222223332 |

All counts are zero or at least two; zero rows are not in F. A first deletion of F cannot be performed by an internal actor: it would either require a unique white neighbor in F or a white isolate in F. The parent actor is disallowed. Since all F initially white, t cannot be colored by an internal actor. With no seeds, all local vertices see at least two white neighbors as well. Thus upward activation requires at least two seeds (even without the root/connectivity restriction).

Downward clearance from {0,t} blue is the literal schedule
```
(5,3),(5,5),(0,7),(4,9),(4,4),(7,1),(6,2),(6,6),(1,8).
```
Upward activation from seeds {1,2} is the literal schedule
```
(6,3),(5,0),(5,5),(6,6),(3,8),(1,7),(0,t),(2,9),(4,4).
```
Here (a,b) means actor a colors b; equal entries are D. Neither uses t as actor. The white induced P_0-{1,2} is connected and contains p, by edges 05,53,36,38,07,74,49. This proves the matching base.

## 2. Recursive modules

Fix an integer h>=0 and a common number M>=h+3. Use P_0 above. For j=1,...,h define P_j as follows.

* The six-vertex core is a cycle of three targets p,q,r, alternating with three degree-two witnesses, one per pair pq,qr,rp. Root p has external bridge tp. No direct edges between core targets.
* Two output groups each have vertices a_i,b_i and M distinct witnesses w_{i,1},...,w_{i,M}, each adjacent to both a_i,b_i (i=1,2). Add edges from a_1 to p,q,r and from a_2 to q,r. No other core-to-output edges.
* Attach a separate copy of P_{j-1} by a single bridge from each of the four output vertices a_1,b_1,a_2,b_2 to its root. There are no other edges.

Let n_j=|P_j|. Then n_0=10, n_j=10+2M+4 n_{j-1}. In particular n_{j-1}>j+1 for j>=1. All modules are bipartite: core targets have the same color, output representatives a_i,b_i the opposite color, their witnesses the core-target color, and child roots opposite their parent. The root/core targets have degree at most four, output a_1 has degree M+4, a_2 degree M+3 and b_i degree M+1; all other degrees are at most three. The external bridge contributes to the stated root degree.

**Lemma.** P_j has downward clearance and minimum rooted upward activation cost exactly j+2, with a matching upward schedule clearing P_j too.

Proof by induction, with the established base j=0.

Downward clearance: with t,p blue, the core witnesses propagate p to q and then r; all three core witnesses D. Now p sees only a_1 white and forces it. One output witness forces b_1, and all M output witnesses D. Target q now sees only a_2 white and forces it. Its witness group similarly forces b_2 and D-clears all witnesses. All four outputs are blue, each with its child root as sole remaining white neighbor. Force each child root and use its inductive downward clearance.

Upward upper bound: seed q and use the inductive minimum upward seed set in the child attached to a_1. It has j+1 seeds, total j+2. The white subgraph containing p is connected: removing q leaves p and r connected via their witness, all other core witnesses attached to them, and both output groups still attached; the child selected for upward activation retains a connected white subgraph containing its root, and all other children are intact. First perform the selected child's upward schedule to color a_1 and clear that child. Then core witnesses propagate q to p and r and D-clear themselves. Now p sees only t white and forces t. The a_1 output witness group forces b_1 and clears its witnesses; q forces a_2, whose witness group forces b_2 and clears its witnesses. All other children are cleared downward. All actors lie inside P_j; t is not used.

Upward lower bound: suppose |S|<=j+1, P_j-S connected containing p, and t is white, with no outside action into P_j and t not used as actor before its first coloring. Each child has more than j+1 vertices, so it has an initially white vertex. No output representative a_i or b_i can be seeded: removing it separates its entire child from the retained root p, so connectedness would require seeding that entire child, impossible. Similarly each child root is initially white and its induced white set is connected, since every path to p passes through its unique attachment bridge.

At least one seed lies in the six-vertex core. Indeed, without a core seed no first core vertex can be colored while t is white and its actor disallowed. Each core vertex has two white neighbors in the core; both a_1 and a_2 see at least two white core targets. These exhaust possible actors targeting core vertices, and D cannot delete a core vertex. The root p therefore cannot color t, having its two core witness neighbors white.

Before any output representative is blue, at least M-|S|>=2 witnesses of each output group remain white: the only adjacent actors are the two white representatives, each with at least two such white neighbors, and D at a witness is impossible because its two representatives are white. A first deletion argument proves this invariant even when some witnesses are seeds. Hence no output representative can act (on a witness, a core target or its child root), or D. Core target p sees both t and a_1 white; q,r see both a_1 and a_2 white. Core witnesses have only core neighbors. Thus no core actor can color an output representative or t, and no output witness can color a representative (it sees both white).

To color t from P_j, p must have t as its unique white neighbor; in particular a_1 must already be blue. So there must be a first coloring of an output representative before t is colored. The preceding invariants show that the only possible actor is the root of that representative's child, joined by its bridge. That child has not been entered by its parent actor (which had at least two white group witnesses), and no other outside action into it is possible. Its initial white set is connected containing its root, and its parent is white until this event. This is precisely a rooted upward activation in P_{j-1}. By induction its seeds number at least j+1. Together with the disjoint core seed already proved necessary this gives at least j+2 seeds, contrary to |S|<=j+1. This proves the lemma.

## 3. Global graph

Take two targets x,y and M shared degree-two witnesses, each adjacent to both targets. Attach separate copies of P_h to x,y by their unique bridges. Let M=h+3 (equivalently k+1). This graph is connected, bipartite and has the claimed order and degree. Every vertex has degree at least two; the all-white state is stalled. A single seed x propagates y via a shared witness, then all shared witnesses D. Both targets have their child root as sole remaining white neighbor, and the lemma's downward clearances complete the graph. Hence z=1.

For the connected upper bound, use the h+2 upward seeds in the module attached to x. The initial white graph is connected (the global core and other module are intact, the selected module retains its root and a connected white set). Upward activation colors x and clears its module. Propagate y and clear witnesses as above, then clear the other module downward. Thus z^co<=h+2.

Conversely, suppose a successful connected-complement seed set has at most h+1 seeds. Each module has n_h>h+1 vertices, so each has initially white vertices. Neither x nor y may be seeded: each separates its private module from the other module, with white vertices on both sides. Each module's root is white and its initially white set connected, because its bridge is the only access to the rest. With both x,y white, at least M-(h+1)=2 global witnesses are initially white and stay so until one target is colored, by exactly the same first-deletion argument as in the lemma. Thus x,y cannot act or D, and no witness can color them. The first target colored must be forced by its private module's root, before any action by that target or any outside coloring of it. The lemma requires h+2 seeds in that module alone, a contradiction. This proves equality.

For the treewidth statement: start with a bag containing all five vertices p,q,r,a_1,a_2 in each nonbase module. Add leaf bags {p,q,w_pq}, {q,r,w_qr}, {r,p,w_rp} for its core witnesses. For each output group add a bag {a_i,b_i} linked to the five-vertex bag and M leaf bags {a_i,b_i,w_{i,l}} linked to that pair bag. For each child connect a bag containing its root to the parent's bag containing its output via the two-vertex bridge bag. P_0 admits a width-four decomposition: one bag {0,1,2,3,4}, and for each vertex v on the other shore one bag {v} union its neighbors on the first shore, attached to the first bag. At the global core use {x,y} with leaf bags {x,y,w_l} and bridge bags to the two modules. These form a tree decomposition of width at most four; no exact treewidth claim. The first-shore base bag has size five, leaf bags at most four. The size of an output group does not increase width.

## 4. Evidence and limits

[Standard-library checker](../sims/ztd_unbounded_ratio_agent54.py) builds the graphs and literal upper schedules for h=0,...,4, checks every force, connectivity of the optimal complement, bipartition and maximum degree. It exhaustively checks every seed set below the connected optimum for h=0,1 (26 and 7,504 sets respectively, 22 and 5,212 connected complements) and checks 2,000 fixed-seed random below-threshold sets for h=2 (1,574 connected complements). All fail when the complement is connected. The infinite lower bound is the analytic induction, not exhaustive computation. The earlier subcubic factor-two family remains a distinct bounded-degree result; this construction leaves open whether a bound depending only on maximum degree exists. No high-girth, 2-connectivity, unrestricted seed-size complexity, or minimum-order claim. The source duality is Scheffler arXiv:2508.18104v5 §3–4. A scoped search for connected L-Grundy ratio bounds returned the general definitions and L-Grundy extremal papers but no equivalent result; external priority and independent review remain pending. No new original source question is claimed solved and no formal Lean checking of this new recursive theorem is claimed.
