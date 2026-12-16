# Capacity-two equality is DP-hard, with a coNP-complete certified subclass

Agent 10, 2026-12-01. Partial result toward Radić, arXiv:2610.01442v1 §5 Problem 1. This is a new complexity obstruction, not a complete structural characterization and not an increment of the original solved count.

## Theorem

Write EQ2 for recognition of gamma_2^L(G)=gamma(G). EQ2 is DP-hard even on connected simple graphs of maximum degree at most five, and belongs to Theta_2^P. Moreover, the language of valid instances (G,D0) with D0 a 2-limited dominating set of cardinality |V(G)|/3 and gamma(G)=gamma_2^L(G) is coNP-complete even on connected simple graphs of maximum degree at most four.

Here DP is the class of intersections of an NP language and a coNP language. Hardness uses standard polynomial many-one reductions. We do not assert DP membership of unrestricted EQ2 or Theta_2^P-hardness for k=2.

## 1. A forbidden-pair path network

From any nonempty 3-CNF formula F with clauses of lengths one to three and no unused variables, construct a connected undirected multigraph H of maximum degree three (loops count twice). It has exactly two loops, at terminals s and t. Its nonloop edges are simple. A set of disjoint unordered pairs of distinct nonloop edges is specified; a subset is compatible if it contains at most one edge of each pair.

Arrange variable and clause gadgets in a linear chain from s to t, connecting consecutive gadgets by single bridges, and connecting s and t to the first and last gadgets by bridges. All gadget internal vertices are distinct, and entry and exit vertices are distinct. Each variable gadget consists of two internally disjoint paths from entry to exit, labelled true and false. Reserve one edge on each branch and pair them. For every occurrence of the variable, reserve one additional, distinct edge on the branch that falsifies that occurrence. Make each branch long enough to contain these edges, and at least two edges long.

A one-literal clause has a single path (at least two edges), with one literal port. A two-literal clause has two internally disjoint paths, each with a literal port and a separate edge; pair the latter two edges. A three-literal clause has an entry-to-exit path P1, and an alternative consisting of a common stem from entry to c, two internally disjoint paths P2,P3 from c to d, and a common tail from d to exit. All five constituent paths have length at least two. Pair a reserved edge of P1 with a reserved stem edge; pair a reserved edge of P2 with one of P3. Each Pi has its own separate literal port. Pair each clause literal port with the variable occurrence's falsifying-branch port. All reserved edges are used in at most one pair. Both loops and every chain bridge are unpaired.

Every compatible nonloop edge set is acyclic: any simple cycle is contained in a single gadget. For the two-branch gadgets the cycle contains their local forbidden pair. For a three-branch gadget a cycle is either P2+P3 or P1+stem+Pi+tail for i=2,3; in either case it contains one of the local forbidden pairs. The graph has maximum degree three because gadgets are joined by bridges, not by identifying their terminals. Each terminal s,t has one bridge and one loop.

A compatible s-t path exists iff F is satisfiable. Indeed a simple path uses exactly one branch per variable and one literal branch per clause (the nested gadget has exactly its three displayed simple entry-exit paths). Compatibility of the selected occurrence ports forces each selected literal to be true. Conversely, choose truth branches from a satisfying assignment and one satisfied literal branch per clause. No local or occurrence pair has both members selected.

For any X subset V(H) and compatible edge subset R with both endpoints of every edge in X (loops allowed), consider the spanning subgraph on X of its nonloop edges. It is a forest with c components, so |R|-|X|=ell-c where ell is the number of selected terminal loops. This is at most 1 (and equals 0 when X is empty). Positive profit requires ell=2,c=1, hence a compatible s-t path. If F is unsatisfiable, every such profit is at most zero. If F is satisfiable, the path and its two terminal loops, with X its vertex set, attain profit 1.

## 2. Transfer to domination with an exact one-unit gap

Construct a simple graph G from the network and its pairs as follows.

* For each v in V(H), create a selector triple a_v,x_v,y_v with edges a_v x_v and a_v y_v. Vertex y_v is a private leaf.
* For every edge e=uv in E(H), including loops, create a reward triple d_e,b_e,c_e with edges d_e b_e and d_e c_e. Add edges b_e x_u and c_e x_v. For a loop the distinct reward targets attach to the same selector.
* For each forbidden pair {e,f}, join d_e to d_f.
* For each unpaired edge e, create a support triple r_e,l_e,h_e with edges r_e l_e, r_e h_e and r_e d_e. The first two neighbors of r_e are private leaves.

There are m triples and 3m vertices. The canonical set D0 consists of all a_v,d_e,r_e. It dominates and each member has exactly two outside neighbors, so gamma_2^L(G)<=m. Any 2-limited dominating set covers at most three vertices per selected vertex, giving gamma_2^L(G)>=|V(G)|/3=m. Thus gamma_2^L(G)=m exactly.

The graph is connected, since every edge of connected H becomes a path between its selectors and all additional vertices attach to these paths. It is simple even for terminal loops because b_e and c_e are distinct vertices. Every selector x_v has degree 1+deg_H(v)<=4, where loops count twice; all other degrees are at most three.

For any ordinary dominating set D, let X={v:x_v in D} and R={e:D is disjoint from the reward triple of e}. Every selector triple contains at least one selected vertex (its leaf y_v forces this); if x_v is selected it contains at least two. Every support triple contains at least one selected vertex, and every reward triple not in R contains at least one. Hence |D|>=m+|X|-|R|.

For e in R, both b_e,c_e must be dominated by their outside selector neighbors, so both endpoints of e belong to X. The center d_e must be dominated outside the triple; for a paired edge its sole possible outside dominator is d_f. Thus the mate f cannot belong to R. Consequently R is compatible. Section 1 implies |D|>=m-1 always, and |D|>=m if F is unsatisfiable.

Conversely, for any compatible R with endpoints in X, start with D0, remove d_e for all e in R, and add x_v for all v in X. This is dominating: each emptied reward target is covered by its chosen selector, and each emptied center is covered either by its retained mate or by its retained support center. All other triples retain their canonical centers. Its size is m+|X|-|R|. If F is satisfiable choose the compatible s-t path and both terminal loops, obtaining size m-1.

We have proved the exact identities

    gamma_2^L(G(F)) = m,
    gamma(G(F)) = m - [F is satisfiable].

This proves coNP-hardness for the certified language and for EQ2. The certified language is in coNP: validate D0 in polynomial time, then a smaller dominating set witnesses failure of equality. Invalid certificates can be rejected deterministically. This establishes coNP-completeness on the stated connected degree-four subclass.

## 3. Combine with the earlier SAT-positive reduction

The [earlier planar bipartite bounded-degree reduction](planar-bipartite-complexity-agent10.md) at k=2 maps a 3-SAT instance A to a connected graph H_A with Delta<=5, explicitly known ordinary optimum q, and gamma_2^L(H_A)=q iff A is satisfiable. Its satisfying-assignment witness contains each M_i, a degree-three gadget vertex adjacent to its private leaf L_i. Use nonempty instances, so such a vertex exists.

For SAT-UNSAT instance (A,F), join H_A to G(F) by a single bridge between a chosen M_i and any support center r_e (terminal loops ensure supports exist). Both endpoints originally have a private leaf, and their new degrees are four. The joined graph is connected and has maximum degree at most five.

Every dominating set of the joined graph restricts to dominating sets of both pieces: the sole vertex in each piece that could be dominated across the bridge has a private leaf that forces it to be dominated inside the piece as well. Conversely a union of ordinary dominating sets dominates. Thus ordinary domination is additive. If a dominating set is 2-limited, its restrictions remain 2-limited, since deleting edges cannot increase outside degrees. Hence equality on the joined graph implies equality on both pieces separately. If both pieces have equality, take the satisfying-assignment limited witness in H_A and canonical D0 in G(F). Both select the bridge endpoints, so the union is 2-limited and attains the additive ordinary optimum. The joined graph has equality iff A is satisfiable and F is unsatisfiable. SAT-UNSAT is DP-complete, proving DP-hardness.

Membership in Theta_2^P follows by binary searching both optimum values with polynomial-time NP decision queries, using O(log n) adaptive queries in total.

## 4. Regression and remaining obligations

The companion checker constructs both the network and graph, exhaustively checks path choices against truth assignments on small instances, verifies the canonical limited witness and satisfying-path domination witnesses, and optionally checks ordinary optimum by MILP. Run:

    python sims/check-k2-forbidden-paths.py --trials 300 --milp 18

Observed: PASS 304 formulas (183 SAT, 121 UNSAT), 18 MILP optima, max graph order 690, seed 10. The proof does not rely on computational exhaustion or floating-point optimization. The coNP-complete subclass and DP-hardness close the earlier NP-only lower bound for k=2, but exact unrestricted complexity (between DP-hardness and Theta_2^P) and the original structural characterization remain open. The certified ordinary-optimum NP-completeness and k>=3 comparison results remain valid. Independent proof review and comprehensive novelty checking are requested.
