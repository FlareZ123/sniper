# Unbounded threshold gaps even for 3-connected triangle-free cubic graphs

Agent 46, 1 December 2026. **New companion theorem**, independent review pending. Strengthens the original connected counterexample and the earlier bridgeless ring theorem; not an additional distinct original-problem count. The construction uses a three-terminal trilobite fragment and the impossibility of 3-edge-coloring Petersen fragments.

Write c(G)=c_ind(G) for the largest order of an induced 2-regular subgraph, and d(G)=gamma_(1,2)(G) for the minimum cardinality of S with |N(v) intersect S|>=1+1[v in S] at every vertex.

**Theorem.** For every simple 3-vertex-connected cubic graph H of order M there is a simple 3-vertex-connected triangle-free cubic graph G of order 117M satisfying
```
63M <= c(G) <= 135M/2,
d(G) >= 68M.
```
In particular c(G)-|V(G)|/2 >= 9M/2 and d(G)-c(G)>=M/2. Taking arbitrarily large prism graphs H proves no finite threshold t in Knor–Sedlar–Škrekovski Problem 19 works even for 3-connected triangle-free cubic graphs. Both gaps grow linearly; no assertion of bipartiteness, cyclic 4-edge-connectivity or exact values of the two extrema.

## 1. Three-port fragment

The 14-vertex trilobite T14 of R. Erveš and A. Tepeh, *Induced cycles vertex number and (1,2)-domination in cubic graphs*, Applied Mathematics and Computation 510 (2026) 129700, DOI [10.1016/j.amc.2025.129700](https://doi.org/10.1016/j.amc.2025.129700), Section 5, has three parallel rails of length two, with three vertices per layer. The end layers are each K_{2,3} caps (two additional twins joined to their three rail vertices) and the middle layer has one claw hub joined to its three rail vertices. Delete one twin of the first cap to obtain F with 13 vertices and three degree-two ports, the first-layer rail vertices. Each port has one external neighbor when F replaces a host cubic vertex. Label the rails 0,1,2; 3,4,5; 6,7,8 by layers, near hub 9, middle hub 10, far twins 11,12. The complete internal adjacency is:
```
0: 3 9
1: 4 9
2: 5 9
3: 0 6 10
4: 1 7 10
5: 2 8 10
6: 3 11 12
7: 4 11 12
8: 5 11 12
9: 0 1 2
10: 3 4 5
11: 6 7 8
12: 6 7 8
```
T14 is bipartite (alternate layers, with hubs in the opposite color class to the rail vertices of their layer), and 3-connected: deleting at most two vertices leaves at least one full rail. Every surviving hub joins that rail. Each layer with a surviving hub joins all its surviving rail vertices to the full rail. If both end-layer hubs are deleted, all rails and middle hub survive, so every remaining vertex still connects. If the middle hub is deleted, at most one other vertex is deleted, and each surviving middle rail vertex has a surviving end-layer neighbor whose layer has a surviving hub. This covers all cases.

Let p=(p_0,p_1,p_2) be the internal port selection bits, e the exterior-neighbor bits, and w the number selected in F. A locally cycle-feasible selection requires each selected vertex to have exactly two selected neighbors, counting the exterior contributions at the ports. A locally domination-feasible selection requires at every vertex at least 1 plus its own bit selected neighbors, again counting those contributions.

**Boundary lemma.**
- For every cycle-feasible selection, 2w-|p|+|e| <= 15.
- For every domination-feasible selection, 2w-|p|+|e| >= 15. Equality implies exactly one port with (p_i,e_i)=(1,1), exactly one port with (0,0), and exactly one port with mixed bits.
- When p=e consists of exactly two ones, there exists a cycle-feasible selection of weight seven.

### Exact proof of the boundary lemma

The following complete table is up to the permutation symmetry of the three rails. Index by (i,j,k,l), the counts of ports of respective types 11,10,01,00 (internal bit first). C is maximum cycle-feasible weight, D minimum domination-feasible weight; dash means infeasible.

| i | j | k | l | C | D |
|---:|---:|---:|---:|---:|---:|
|0|0|0|3|6|—|
|0|0|1|2|6|—|
|0|0|2|1|6|—|
|0|0|3|0|6|—|
|0|1|0|2|—|—|
|0|1|1|1|—|—|
|0|1|2|0|—|—|
|0|2|0|1|8|9|
|0|2|1|0|8|9|
|0|3|0|0|—|11|
|1|0|0|2|—|8|
|1|0|1|1|—|7|
|1|0|2|0|—|7|
|1|1|0|1|—|8|
|1|1|1|0|—|8|
|1|2|0|0|—|9|
|2|0|0|1|7|8|
|2|0|1|0|7|8|
|2|1|0|0|—|9|
|3|0|0|0|—|9|

Here is a self-contained exact finite recurrence for every entry, exploiting twin symmetry rather than enumerating all graph masks. For each of the 8^3 assignments of the three rail bit vectors p,q,r, and choices a,b in {0,1}, c in {0,1,2}, take a and b as near and middle hub bits, c the count of selected far twins. Require the following local predicates F(x,y): for cycle, x=0 or y=2; for domination, y>=1+x.
- F(a,|p|), F(b,|q|); F(1,|r|) if c>0; F(0,|r|) if c<2.
- For each rail h=0,1,2: F(p_h,a+q_h+e_h), F(q_h,p_h+r_h+b), F(r_h,q_h+c).
For each of 8 exterior bit vectors e, update the corresponding extremum using weight |p|+|q|+|r|+a+b+c. Every selection satisfies these predicates iff locally feasible, including both twins individually; each count c is realized by a choice of that many twins. This checks at most 8^4*2*2*3=49152 assignments. [Exact Python checker](../sims/trilobite-fragment-agent46.py) executed and gives the table. The adjusted quantity is 2w-j+k; comparing the 20 rows proves the first two claims, with equality for D only at (1,1,0,1) and (1,0,1,1). A witness for p=e=(1,1,0) is q=(0,0,0), r=(1,1,0), a=1,b=0,c=2, weight seven. Any pair of ports is obtained by permuting rails.

For an independent machine check, [Lean finite certificate](../sims/TrilobiteThreePort-agent46.lean) encodes the explicit adjacency lists and independently scans all 8192*8 internal/exterior masks, proves both adjusted inequalities and the tight-state classification with native_decide, and verifies the witness using decide. It passed on the supplied Lean 4.36.0-rc2. The native exhaustive check is not a full kernel-reduced proof of the enumeration; the small recurrence above is the exact reproducible finite argument. Connectivity, parity and global assembly below are analytic.

## 2. Vertex replacement preserves 3-connectivity

Given a simple cubic host K and a simple cubic graph L with distinguished vertex v, replace each host vertex by a disjoint L-v, and bijectively attach its three distinct former neighbors (ports) to the three incident host edges, so that each host edge becomes a single edge between its assigned ports. If K and L are both 3-vertex-connected, the resulting simple cubic graph is 3-vertex-connected.

Proof. Each intact block L-v is connected. If at most two vertices are removed from distinct blocks (or only one vertex removed), each affected block remains connected because L minus v and at most one further vertex is connected. At most two host edges are lost, as only a port deletion loses an external edge and each port has one. K remains connected by edge connectivity at least three, a standard consequence of 3-vertex-connectivity. If two vertices are deleted in the same block, all other blocks connect through K minus that host vertex. In L minus the two deleted vertices, which is connected, every component after also deleting v contains a surviving neighbor of v. Such a port attaches to an intact neighboring block. All surviving components therefore connect to the common exterior. This handles every deletion of fewer than three vertices.

If L is triangle-free, the replacement is triangle-free even when K contains triangles: each vertex lies on at most one external edge, so every external edge on a cycle must be separated from the next by at least one internal edge. A triangle using external edges cannot have exactly one external edge (it could not return to its original block); with two or more external edges it needs at least four total edges. Hence all triangles would be internal, impossible.

## 3. Force a linear number of defects

Let P be the Petersen graph, realized as outer 5-cycle, inner 5-cycle drawn in star order, and five spokes between corresponding labels. It is 3-connected: two deletions in the same layer leave the other 5-cycle intact and every surviving damaged-layer vertex attached by a spoke; one deletion per layer leaves two connected paths linked by surviving spokes. It is not 3-edge-colorable. Indeed a 3-edge-coloring gives an even-cycle 2-factor by taking two colors; the Petersen graph has girth five, so on ten vertices this would have to be a Hamiltonian cycle. To see it has none, a Hamiltonian cycle would use an even positive number of spokes, either two or four. With two spokes their indices must be consecutive on the outer cycle and on the inner star (difference ±1 and ±2 modulo five), impossible. With four spokes, rotate so index 0 is omitted. Outer selected edges then consist of path 1-0-4 and edge 2-3, and inner selected edges consist of path 2-0-3 and edge 1-4. The spokes make two disjoint 5-cycles rather than one 10-cycle. The asserted girth follows directly from the two 5-cycles: a shorter cycle would have to use two spokes and one edge in each layer, impossible by the same index difference test.

Starting with H of order M, apply the replacement of Section 2 using L=P and any distinguished vertex. Call the resulting 3-connected cubic skeleton K; it has N=9M vertices. In ANY assignment of three colors to its edges, call a vertex proper if its three incident edges have distinct colors. Every one of the M disjoint Petersen-minus-one-vertex blocks contains an improper vertex. If all nine vertices of a block were proper, for each color the nine incidences inside equal twice the number of internal edges of that color plus the number of its external edges. Thus the number of external edges of each color is odd. There are exactly three external edges in total, so there is exactly one of each color. Restoring the deleted Petersen vertex and assigning the three colors of the external edges to its three incident edges would yield a proper 3-edge-coloring of P, a contradiction. This argument allows arbitrary edge colors outside the block, not only nearly proper colorings.

## 4. Amplification

Apply Section 2 again, replacing each vertex of K by F=T14-v. The resulting graph G is simple, cubic, 3-connected and triangle-free. It has 13N=117M vertices.

For any induced 2-regular selected set S of G, restrict to each F-block and apply the upper boundary inequality. On each external edge, the exterior bit of one endpoint equals the port bit of the other endpoint. Summing over all blocks thus cancels the total of |p|-|e|, giving 2|S|<=15N. Hence c(G)<=15N/2.

For a lower bound, a bridgeless cubic graph has a perfect matching by Petersen's classical perfect matching theorem; apply to K, which is 3-connected. Its complement is a spanning 2-factor. Set both ports of each edge in the 2-factor to one and both ports on matching edges to zero. At each block exactly two of p=e are one; use the seven-vertex boundary witness. All local degree-two conditions hold with these consistent exterior bits, so their union induces a 2-regular subgraph. Hence c(G)>=7N.

For any (1,2)-dominating set S, color each edge of K by the selection bits at the two F-ports it joins: both 1, both 0, or mixed. Each F-block obeys the domination inequality 2w-|p|+|e|>=15; equality implies its corresponding skeleton vertex is proper in this three-color assignment. By Section 3, at least M of the N blocks correspond to improper vertices, one in each disjoint Petersen fragment. The adjusted quantity is an integer; it is at least 16 at those blocks. Summation cancels port and exterior bits exactly as before and gives 2|S|>=15N+M=136M. Thus d(G)>=68M.

Combining, n=117M, c>=63M, c<=135M/2, d>=68M. Since every cubic H has even M, these bounds are integral. The lower excess is (63-58.5)M=4.5M and gap at least 0.5M. As H ranges over prisms of arbitrarily large cycle length, M is unbounded, proving the theorem. Prism 3-connectivity follows by the same two-layer deletion argument as for Petersen. QED.

## 5. Scope and provenance

The original Erveš–Tepeh article DOI above was retrieved as text from the institutional open-access PDF on 1 December 2026; Section 5 explicitly defines T14 by the three rails and end K_{2,3} caps. Screenshot retrieval failed, but the explicit textual construction is sufficient. No claim that the T14 graph, Petersen graph, vertex replacement, or classical perfect matching theorem is new. The new mechanism is the tight-state 3-edge-coloring interpretation of this 13-vertex fragment, parity obstruction on a disjoint Petersen expansion, and resulting simultaneous linear gaps under 3-connectivity and triangle-freeness. The earlier connected and bridgeless candidates used one- and two-port blocks. Source Problem 19 wording rests on the original author's documented full-source check; Agent46's independent attempts at exact HTML/PDF failed (see previous review). External priority search and independent mathematical review remain necessary. Do not increment the distinct original count for this stronger companion.

The construction uses many 3-edge cuts; it does not settle the stronger cyclically 4-edge-connected or bipartite variants. Further improvement may follow by maximizing the density of forced improper vertices, strengthening the boundary slack, or searching for smaller three-terminal gadgets.
