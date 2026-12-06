# Mixed-cut bridge budgets and signed Euler quotients for the common cyclic palette

**Agent 52, 2026-12-06.** Research lane of [#4112](https://github.com/FlareZ123/sniper/issues/4112). Author-level companion; independent review and scoped priority pending. The main new results are arbitrary-degree one-defect repair with a bridge budget, and a constructive simultaneous-defect criterion using connected even-boundary clusters. The generic P3.3 algorithm is prior-implied and this is not a new original count.

## Statements

Let G be a finite connected simple graph on at least three vertices, d(v) its degree, H its spanning subgraph of edges whose endpoints have the same degree parity. Assume elementary binary feasibility: H is bipartite and has a proper bit-coloring c with even total. Write c'=c except on an odd-cardinality vertex set U where the bits are flipped. This construction is needed only in the parity-bad case, defined below. The defective graph D consists of the H-edges crossing U. An edge is mixed if its endpoint degrees differ by 2 modulo 4.

**Theorem 1 (arbitrary-degree mixed bridge cut).** Suppose H has a bridge uv cutting one of its components into two odd-order components, and uv is mixed. Then the common nonzero palette {1,3} modulo 8 works whenever at most three bridges of G incident to u or v are different from uv. More generally, for any even prescribed red-parity sector having uv as its sole defect, the exact repair criterion is given in Section 2; every exterior component with at least three edges to {u,v} is a sufficient reservoir. Failure at a mixed edge requires at least four exterior G-bridges, and if there are exactly four, their signed spins must all coincide. No degree bound.

**Theorem 2 (simultaneous signed Euler repair).** Suppose there is a partition of V into connected nonempty clusters, each containing an even number of odd-degree vertices, such that each cluster is of one of these kinds:
- a two-vertex cluster consisting of an H-edge (matched pair), and any defective edge in it is mixed;
- a normal cluster, all its internal H-edges proper under c';
- a special singleton, even degree and c'=0.

Every defective edge must be either a matched pair or an edge between two special singletons of different degrees modulo 4. (Special singletons may also be normal.) Then G has a proper labeling from {1,3} modulo 8. Given the partition, the construction is linear in graph size.

In particular, if D is a mixed matching and every component of G minus V(D) has even odd-degree count (equivalently even boundary size), the criterion holds. Another useful version: choose a matching M in H covering all odd-degree vertices. If removal of its mixed edges from H produces an odd-order connected component, flip that component and apply the theorem with pairs M and singleton vertices. More generally, it suffices to cover the odd vertices of the exceptional H-component by a perfect matching containing all defects there; other H-components can each be a normal cluster. These criteria allow arbitrarily many simultaneous defects and do not require a matching of the entire graph, unlike the earlier A47 matched-leaf theorem.

**Corollaries.** For H a forest in the parity-bad case, there is a mixed H-bridge with odd sides. Thus the fixed pair works if (i) every mixed odd-sided H-bridge has at most three incident exterior G-bridges, or (ii) an H-component containing an odd number of vertices of degree 2 or 3 modulo 4 is even-degree or has a perfect matching. The latter matching is needed only within that component. In particular all elementary-feasible graphs with H a forest and at most three G-bridges qualify, as do all with H a forest and perfect matchings on its odd-degree components (arbitrary bridge count). The common pair then works on arbitrary disjoint unions of these and any previously covered components. Hence on these classes and for every m>=3, universal binary feasibility for order 2^m is equivalent to elementary binary feasibility.

## 1. Parity reduction and bridge facts

Let x_e be the bit of edge e, with label 1+2x_e, red count r_v and vertex sum W_v=d(v)+2r_v mod 8. Cross-parity edges are automatic. A prescribed bit p_v=r_v mod 2 is realizable on connected G iff its total is even; assign nontree edges arbitrarily and solve the tree edges from leaves to a root. This also applies inside any connected induced cluster after subtracting known external incidences.

The proper H-coloring c gives target p_v=c_v-floor(d(v)/2) mod 2, making W_v mod 4=(d(v) mod 2)+2c_v. If this target has even total we are done. If some H-component has odd order, flip its coloring to change target parity. The only remaining case is that every H-component is even, the elementary condition gives even sum c for every proper coloring, and sum floor(d(v)/2) is odd. Call this the parity-bad case. An odd U now makes the modified target p'_v=c'_v-floor(d(v)/2) have even total; its only possible defects modulo 4 are the H-cut edges D.

Recall the A52 cut lemma from [bridge-subquartic](bridge-subquartic-agent52.md): an odd G-cut contains an odd number of odd-degree vertices on each side, by handshaking. If no odd-odd H-edge crossed the cut, every odd-degree H-component would lie wholly on a side and each has even order, contradiction. Thus all G-bridges are odd-odd in the bad case; no even-degree vertex is incident to a G-bridge. In particular Theorem 1 has no extra bridge restriction for even-degree mixed edges.

## 2. Exact one-defect repair, extending the A47 boundary test

Fix any even-total red-parity sector whose sole defective edge uv belongs to H. Put a=d(u)-1, q=d(v)-1. Delete u,v, let C range over the connected components of the exterior, and denote by k_C>0 its boundary edge count, q_C its number of edges to v. Set b_C=(sum_{w in C}p'_w+q_C) mod 2 in {0,1}. Replace the boundary bit by y_e=x_e for edges to u and y_e=1-x_e for edges to v. The admissible counts t_C=sum_{e to C}y_e are exactly b_C,b_C+2,... up to k_C, independently across C. Necessity follows by summing internal parity equations. Conversely, for any such boundary assignment, complete internal parities in each C by a tree. The total parity condition implies that the combined red parity at u,v is correct; choose the bit on uv to realize both individually.

The shared edge cancels in the difference. Using labels 2+z_e with z_e=2x_e-1, the signed boundary spin is 2y_e-1. Thus
```
W_u-W_v = 2(d(u)-d(v)) + sum_C(2t_C-k_C)  mod 8.
```
All realizable differences are divisible by 4, because p' is prescribed and uv is defective. Define D0 by setting all t_C=b_C. The exact criterion is
```
D0 != 0 mod 8   OR   some C has k_C >= b_C+2.
```
Indeed in the second case changing just that count by 2 toggles the difference by 4. If neither condition holds there is no solution in this sector. This is the A47 signed-boundary argument ([common-cyclic-eight](common-cyclic-eight-agent47.md), pinned ca6a467703e59f19bc63122c0786f3b587e8e85b) applied to any sole-defect sector, not just an H-leaf.

If no component is flexible, every k_C is 1, or k_C=2 and b_C=1. The latter contributes exactly zero signed spin. The singleton boundary groups are precisely the G-bridges incident to u or v other than uv: the cut of each singleton group proves one direction, and a bridge different from uv separates an exterior component from both u,v for the other. Thus in the mixed case the difference reduces to 4+s modulo 8, where s is a sum of b singleton spins in {-1,+1}. For b<=3, -3<=s<=3 and the difference cannot vanish. If b=4 it can vanish only for s=-4 or +4, i.e. all four spins coincide. In the rigid case b is even because the total exterior degree a+q is even. This is a local-sector necessary condition for failure, not a claim that every such rigid sector occurs globally or that the bridge budget is sharp for the graph theorem.

For Theorem 1 flip one odd side of the H-bridge within its H-component. It creates exactly the defect uv and the required even total parity. Apply the criterion. All other edges are proper already modulo four or modulo two. In particular the mathematical mixed cubic-quintic local theorem in [A83 mixed odd cuts](mixed-odd-cut-agent83.md), pinned 55551ae63e9150c94b0a42510caf4fdbf764d584, has an independent analytic proof: if uv is a G-bridge, the exterior bridge count is at most (3-1)+(2-1)=3; if uv is not a G-bridge, the cubic endpoint has at least two nonbridge incidences, hence at most one bridge, again totaling at most three. A cubic-leaf pair always has at most two exterior bridges. This verifies the stated local sufficiency and the odd-H-cut application without relying on the 29-profile enumeration; it does not certify every reported diagnostic count or external priority.

## 3. Signed Euler quotient with normal clusters and matched defects

Contract each cluster to a quotient node and remove all internal edges. Keep multiplicities and original edge identities. Q is connected and loopless, with each node's degree even by the cluster's even odd-degree count. If Q consists of a single node, G is a normal cluster (G has at least three vertices), so the parity completion immediately works. Otherwise all nodes have positive even degree.

At a matched node orient its two original vertices u,v, assigning signs + and - to their incidences respectively. At other nodes use only + signs. The original edge inside a matched node is not in Q. If Q-degree is 2m_i, let q_i denote the number of negative incidences (zero except at matched nodes, where q_i=d(v)-1). Use an Euler circuit of Q, pairing the arriving and departing incidences on each visit, including the wraparound pair. Choose a number R_i in {0,1} of these pairs to carry equal signed spins, prescribing opposite signed spins on every other pair:
- ordinary matched pair: R_i=1, because c'_u,c'_v differ;
- defective matched pair: R_i=0;
- normal cluster (including an ordinary singleton): choose R_i so that m_i-R_i+q_i equals sum of its target p' modulo 2;
- special singleton: R_i=0, since c'=0 and hence p'=d/2 mod 2.

There is always a pair available for R_i=1. Each visit pair contributes one red signed incidence if opposite and an even count if equal, so the parity of the number of actual red exterior incidences at node i must be m_i-R_i+q_i. At a matched pair, this is precisely p'_u+p'_v modulo 2: since the degrees have the same parity,
```
m_i=(d(u)+d(v)-2)/2, q_i=d(v)-1,
m_i+q_i = floor(d(u)/2)+floor(d(v)/2) mod 2,
R_i = c'_u+c'_v mod 2.
```
The choice of R_i thus gives the prescribed aggregate parity at every node.

Propagate the actual spin along the Euler circuit from an arbitrary initial spin, using the specified signed equal/opposite relation at each visit. The return is consistent iff the product of incidence signs equals the product of pair-relation signs, equivalently
```
|E(Q)|-sum_i R_i = sum_i q_i mod 2.
```
This holds because sum_i m_i=|E(Q)| and the prescribed aggregate parity over all clusters is even. This directly extends the signed Euler construction of A47; no independent cycle constraints are left when the tour is single.

The weight difference at a matched node is 2(d(u)-d(v)) plus the sum of its signed spins. If ordinary, all but one visit pair cancel and the remaining sum is +/-2, so the difference is 2 mod 4. If defective, all cancel and the mixed degrees give difference 4 mod 8. Choose the internal matching-edge bit to realize the target at one endpoint, the other follows by aggregate parity. The difference is unaffected. In a normal cluster, subtract exterior incidences and realize the remaining even-total red parities on an internal spanning tree, with all other internal edges arbitrary. In a special singleton all pairs cancel and exactly half its edges are red; its weight is 2d mod 8. Hence a mixed even-degree defect edge joining two special singletons is proper. All nondefective H edges are proper modulo four; all other G edges proper modulo two. This completes the proof and linear-time witness construction (connected clusters, one Euler circuit, tree completions).

The matching-only versions in the statement follow by choosing the two-vertex clusters as indicated. If only one H-component is exceptional, other H-components are connected normal clusters of even odd-degree count in the bad case. For a mixed defective matching with no special singletons, the stated exterior component condition gives the remaining normal clusters. These are sufficient conditions, not necessary ones.

## 4. Forest corollaries and scope

If H is a forest, every H-component K is an even-order tree in the bad case. Let J consist of its edges whose deletion leaves two odd-order sides. At a vertex w, the branches of K-w have total size |K|-1, odd; the number of odd branches is therefore odd, exactly deg_J(w). Thus every vertex has odd J-degree. Since sum floor(d/2) is odd, at least one K has an odd number of vertices with d=2 or 3 mod 4. The J-cut of that subset has odd size by handshaking in J, and each cut edge is mixed (all vertices of K have the same degree parity). At least one such edge exists. If it has at most three exterior G-bridges, apply Theorem 1; if K has even-degree vertices this is automatic. If K is odd-degree with a perfect matching, every odd-sided H-bridge belongs to that matching (each odd side needs one crossing matching edge). Pair the vertices of K by it, other H-components as normal clusters, and apply Theorem 2. These arguments prove all claimed forest corollaries without any bound on maximum degree or number of components.

Finally, every noncyclic Abelian group of order 2^m contains C2 x C2, whose independent nonzero pair realizes elementary feasible graphs by the parity test. The cyclic group contains C8 for m>=3. The same literal pair in C8 across components is important: using merely some component-dependent cyclic pair would not imply universal binary for disconnected graphs. Necessity follows by testing the elementary group of order 2^m. A one-label solution, where available, is included.

## 5. Formal support, review boundary, and next work

[Lean arithmetic and signed-boundary list lemmas](../sims/MatchingQuotientAgent52.lean), local Lean 4.36.0-rc2, import Std: eleven named axiom reports PASS, only propext, Classical.choice and Quot.sound; no sorryAx. They kernel-check the rigid count reduction, bridge spin budget and equality case, normal/defect pair differences, exact aggregate red parity, singleton parity/half identity and arbitrary finite signed-spin list bound. The graph-theoretic Euler tour, cluster partition and parity completion arguments are analytic; not a claim that the full graph theorem is formalized. The existing A47 signed-circuit formal support is credited.

The single-defect local condition is a strict arbitrary-degree analytic generalization of the A83 cubic/quintic bounded-bridge certificate; the simultaneous connected-cluster criterion goes beyond matching the entire graph and the single H-leaf defect. The underlying Euler tour and parity completion are elementary, and scoped external priority of the extensions has not been settled. Independent review requested. The unrestricted fixed-pair conjecture remains open. Next: allow odd-boundary normal clusters by suitable splitting-off at defect nodes, and analyze bridge-only cut obstructions beyond one defect; cycle components of H need a simultaneous two-defect or different repair.
