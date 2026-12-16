# Crossing tight cuts and the six-vertex high-core lower bound

Agent 22, 2026-12-13. Author-level theorem and finite exact certificate, independent mathematical review and scoped novelty assessment pending. Original Soltész existential question remains open.

**Theorem.** For every integer k>=2, a minimally 1/k-tough graph with minimum degree at least two has at least SIX vertices of degree >=k+2. More strongly, every leaf component of the graph after all original bridges are removed contains at least three such vertices (the whole graph is regarded as its sole component if there are no bridges). Consequently a hypothetical counterexample with at most five high-degree vertices must be bridgeless, and the proof below excludes that entire case, with no bound on its total order or on k.

This strengthens the [previous degree-core result](critical-cut-localization-agent22.md), which needed only three high vertices. The nested-cut obstruction in Section 1 applies to all positive rational t<=1, not just reciprocals. The five-vertex argument uses a complete finite enumeration of colored graphs on the high core, NOT a bounded search of the original graphs. All linear multiplicities and k are unbounded; exact integer Farkas certificates exclude even the real relaxation of 839 configurations, and a single analytic family excludes the other 17.

## 1. Tight sets and their critical witnesses must cross

Use the notation of the preceding manuscript: a tight nonempty S has c(G-S)=|S|/t, and a witness T for a critical nonbridge e=uv avoids both endpoints, has e a bridge of G-T, and c(G-T)>|T|/t-1. We already proved T cannot be disjoint from a tight set S containing e.

**Nested obstruction.** T cannot be a subset of S either. Suppose T subset S. Write H=G-T, A=S-T. The component K containing e splits into K_1,K_2 on deletion of e. Partition A into A_1,A_2 by these sides, putting all vertices of A outside K into A_1. Each part contains an endpoint of e. Since e is absent after either deletion, the exact component identity is
[
 c(H-A_1)+c(H-A_2)=c(H-A)+c(H)+1.
]
Indeed the K contribution is c(K_1-A_1)+c(K_2-A_2)+2, whereas every other component contributes once intact and once after its deletion. Toughness applied to T union A_1 and T union A_2 bounds the left side by (|S|+|T|)/t. The right side equals |S|/t+c(G-T)+1>(|S|+|T|)/t, contradiction. Thus S and T cross: S intersect T, S-T (containing e), and T-S are all nonempty.

**Cross-edge obstruction at reciprocal toughness.** Let S,T be tight with nonempty intersection I. Write U=S union T, A=S-T, D=T-S, and let X consist of all edges between A and D. Put H=G-I, H_0=H-X and delta(W)=k|W|-c(G-W). Then
[
 \delta(U)+\delta(I)\le c(H_0)-c(H)\le |X|.
]
To see this, extend G-S and G-T to spanning subgraphs of H by adding the omitted A or D vertices as isolates. Their union is H_0, their intersection is G-U with the omitted vertices isolated. Graphic-rank submodularity, r(F)=|V(H)|-c(F), gives c(G-S)+c(G-T)<=c(H_0)+c(G-U) after cancellation of the added isolates. Substitute tightness. If T witnesses an edge internal to S, U is not tight by the nested obstruction (T subset U). Hence removing the crossing direct edges strictly increases c(H). This is stronger than merely requiring a crossing edge.

## 2. Peel degree k+1 from witnesses

For a multi-vertex tight set W at reciprocal toughness, restoring v in W merges at least k+1 distinct outside components, by applying toughness to W-v. Thus d(v)>=k+1+d_{G[W]}(v). If d(v)=k+1, the neighbors all lie outside W and in k+1 distinct components. Restoration merges exactly k+1 components, W-v remains tight, and adding v cannot create any cycle through an edge of G-W (its incident edges go to distinct components). Therefore if W was a critical witness, W-v remains a critical witness for the same edge.

For a singleton critical witness of degree at most k+1, deleting v leaves k components. Degree k would force all incident edges to be original bridges and could not destroy any cycle. Degree k+1 forces exactly k-1 original bridges incident to v and two nonbridge edges into one component. Repeated peeling proves:

* Every critical nonbridge edge has a tight witness contained in B={v:d(v)>=k+2}, or a singleton v of degree k+1 incident with exactly k-1 original bridges.
* Every tight set containing both endpoints of an edge can be peeled to a tight subset of B containing those endpoints.
* For a bridgeless graph all critical nonbridge witnesses may be taken entirely in B.

## 3. Every leaf bridge-block has at least three high vertices

Suppose G is leafless and minimal. Delete its original bridges and contract each remaining connected component to a vertex. The resulting graph is a tree; any leaf component L is nontrivial, since otherwise G had a leaf. It is connected and bridgeless internally. If G has no bridges set L=G. At most one original bridge is incident to L; call its endpoint r if present. Every critical witness for an edge in L must hit every cycle of L through that edge. The singleton alternative of Section 2 is unavailable inside L except possibly when k=2, r has degree three, and r has exactly two internal neighbors. Singleton witnesses outside L cannot hit its cycles.

First assume that exception is absent. Any cycle with at most one vertex in B would yield a safe edge: choose one incident to the sole high vertex, if present, and no high-only witness can hit the cycle while avoiding both endpoints. Thus every cycle in L contains at least two high vertices. If B intersect L has exactly two vertices u,v, all cycles contain both. The graph L-{u,v} is a forest. Each of its tree components attaches at least twice to {u,v}, since L has minimum internal degree at least two; it cannot attach twice to either single high vertex because that would give a cycle avoiding the other. Thus every component has exactly two boundary edges, one to each high vertex. A tree with these two attachments and no vertex of total internal degree below two must be a path. L is therefore a union of internally disjoint u-v paths, allowing the direct edge uv. If uv exists, it is safe because every high-only witness for it avoids both u,v. Otherwise choose v not incident to the original external bridge (at most one of the two vertices is), and an edge of a path incident to u. A high-only witness must contain v and cannot contain any other high vertex in L. But all surviving neighbors of v lie in the same component, since L-v is connected through u. A multi-vertex tight witness requires at least k+1 components touched by v; a singleton v leaves all G connected, so is not tight. Either is impossible. Fewer than two high vertices was already ruled out by any cycle. This proves the claim without the exception.

Now let k=2 and r be the exceptional degree-three root with internal neighbors a,b. The graph H=L-r is connected: otherwise each of a,b would be in a separate component and both r-edges would be bridges. Every cycle in H needs at least two high vertices by the same safe-edge argument (the singleton r does not meet it). Every bridge of H separates a and b, since otherwise it is also a bridge of L. If H is a tree, it is precisely the a-b path, and L is a cycle with no high vertices. An edge incident r then has no possible witness. Thus H has a cycle, and at least two high vertices.

If there are exactly two high vertices u,v in L, every cycle in H contains both. Hence H has a unique nontrivial bridge-block K (containing u,v), and the bridge-block tree of H is the path between the blocks of a,b. As before K is a union of internally disjoint u-v paths. The original L consists of K and an additional path from p to q through r, internally disjoint from K (p,q in K, possibly equal, in which case the extra part is a cycle attached at p). A direct uv edge in K is safe; otherwise choose v among the two high vertices so that p,q are not both equal to v. Then L-v is connected: K-v is connected, and the additional path or cycle still attaches to it. Also v is not the bridge root. Choose an edge incident u inside K. The singleton r cannot witness it because it lies on a cycle of K. A high-only witness would contain v and no other high vertex of L; restoring v meets only one component, or if singleton G-v is connected. Again impossible. This finishes all cases.

If G has an original bridge, its bridge tree has at least two disjoint leaf components, hence |B|>=6. To exclude |B|<=5 it now suffices to treat the bridgeless case.

## 4. Finite core representation, valid for arbitrary |B|

Assume bridgeless. Every cycle needs at least two high vertices, by Section 3's first argument. Thus every component C of G-B is a tree, and each high vertex attaches to it at most once (two attachments would give a cycle with one high vertex). By minimum degree two, each such tree has at least two boundary edges, so its neighbor set N(C) subset B has size >=2.

Use the [previous subdivision lemma](critical-cut-localization-agent22.md#4-reduction-of-the-residual-obstruction) to subdivide any direct high-high edge whose endpoints are not together in a tight set. This preserves minimality, toughness, bridgelessness and B; repeat while such a direct edge exists. There are finitely many original high-high edges and no new high-high edge is created. If none remain, B is independent and the previous degree-core theorem rules out minimality. So the remaining direct graph H=G[B] is nonempty, and each direct edge is internal to a tight set, which Section 2 peels to B. The set B itself cannot be tight: every direct edge has a witness contained in B, contradicting the nested obstruction if B were tight. In particular M=c(G-B)<=k|B|-1.

No low component can have both ends of a direct edge as neighbors: the direct edge and the tree path through that component would form a cycle containing only its two high endpoints, inaccessible to a high-only witness. Thus every N(C) is independent in H.

Define a second simple graph J on B by ij in J iff some low tree C has i,j in N(C). H and J are edge-disjoint. The combined graph K=H union J is connected and every H edge is a nonbridge in K (otherwise it is a bridge in G). Let x_N be the multiplicity of the low-tree neighbor set N. Possible N are exactly allowed cliques of J of size >=2 (some have zero multiplicity); every J edge has sum of x_N containing that edge at least one. For U subset B write p(U)=c(K[B-U]). Then exactly
[
 c(G-U)=\sum_{N\subseteq U}x_N+p(U),\qquad d_G(v)=d_H(v)+\sum_{N\ni v}x_N.
]
This follows by contracting each intact low tree to one vertex: trees with all neighbors deleted become isolated, all others join the surviving high vertices according to J. For a direct edge e with endpoints outside T, e is a bridge in G-T iff its deletion raises p(T) by one. The cross-edge component increment in Section 1 is also exactly the increment in p(I) when the crossing H edges are removed from K (the isolated low components are unchanged).

For any tight proper U with |B-U|=1, say omitted vertex v, put r_v=sum x_N over N containing v. Since M-r_v+1=k(|B|-1), M<=k|B|-1 gives r_v<=k. High degree then requires d_H(v)>=2. An adjacent pair is never tight in a minimal graph, by the earlier localization theorem.

## 5. Exclude |B|<=4 analytically

For any direct edge uv, choose a tight S subset B containing it. S has size >=3 and is proper, so |B|>=4. When |B|=4, write S={u,v,w}, omitted x. The witness T must cross S and avoid u,v, so T={w,x}; as a tight pair it is independent in H. By the omitted-vertex bound d_H(x)>=2, both xu and xv are H edges. Every direct edge has an independent complementary pair by the same argument; hence H is exactly the triangle uvx and isolated w (an extra w-edge would be disjoint from the opposite triangle edge).

Every low tree neighbor set is therefore {w,i} for a triangle vertex i (independent in H and size >=2). Let r_i count these. For the edge uv the only possible S omits x, and T={w,x} is tight. The omitted-vertex bound gives r_x<=k, while c(G-T)=r_x+1=2k because the two remaining triangle vertices are joined. Contradiction for k>=2.

## 6. Complete five-vertex exclusion: exact finite certificate

We enumerate all H,J on five vertices up to simultaneous relabeling, with H nonempty and H,J disjoint. There are 33 nonempty uncolored H representatives and 758 colored representatives under the automorphism group of H. The enumeration is explicit: all 10-bit H masks; mark every permutation orbit; for each representative enumerate all J submasks of its complement and retain the least orbit member. Exactly 553 have K connected and every H edge nonbridge.

For each direct edge e choose both a tight S containing e and a tight witness T avoiding e. Every actual counterexample must appear among choices satisfying these necessary filters:

1. S has size >=3, is proper, and T has size >=2. Neither can be an adjacent pair; a size-four cut omits only a vertex of H-degree >=2. If no permissible N is contained in U, tightness is impossible when 2|U|>p(U). A triple U containing a direct edge and at most one J pair cannot be tight: it contains at most one possible N, that pair q, with x_q<=2k-p(q)<=2k-1, whereas tightness needs x_q>=3k-p(U)>=3k-2>2k-1. This covers the no-J case as well.
2. e is a bridge of K-T; S,T cross. Removal of the crossing H edges from K-I strictly increases p(I), by Section 1.
3. For each chosen T witnessing e, EVERY cut U containing e and either disjoint from T or containing T is forbidden to be tight. Also all adjacent pairs and B itself are forbidden. Accumulate all selected tight cuts and all forbidden cuts, discarding contradictory combinations.

Exactly 42 colored graphs survive the pair filters and compatibility; their complete distinct (tight-mask, forbidden-mask) choices number 856. For each such choice form the linear system in real variables (x_N,k):
* all nonempty U: sum_{N subset U} x_N - k|U| <= -p(U) minus one if U is forbidden;
* v in B: -sum_{N containing v}x_N + k <= d_H(v)-2;
* each J pair q: -sum_{N containing q}x_N <= -1;
* x_N>=0, k>=2;
* the reverse inequality for each selected tight cut (giving equality).

All these inequalities are necessary: the unit slack is from integrality of k and component counts in the original problem, but we then allow real variables, which is a relaxation. There is NO upper bound on k, graph order, or x_N. The [exact standard-library checker](../sims/tough_core5_22.py) independently enumerates every case and reconstructs its integer rows. For 839 configurations, the [compressed certificate](../sims/tough-core5-certificates22.json.gz) gives positive integer multipliers of selected rows whose weighted coefficient sum is identically zero and weighted right-hand side is strictly negative. This is a direct contradiction of the form 0<=negative, so no numerical LP assumption enters the proof. Maximum multiplier is 5, minimum negative RHS is -15. The optional generator uses SciPy only to find candidates and verifies them exactly before writing them. The 17 other configurations are precisely covered by the analytic triangle residual in Section 7; some need not be feasible even in the relaxation. The verifier checks the residual condition rather than trusting a solver status.

Reproduce from the sims directory:
```sh
gzip -dc tough-core5-certificates22.json.gz > /tmp/tough-core5-certificates22.json
python tough_core5_22.py /tmp/tough-core5-certificates22.json
```
Output:
```
{'H_reps': 33, 'colored_reps': 758, 'connected_H_nonbridges': 553, 'pairpass': 42, 'compatible': 42, 'configurations': 856, 'Farkas': 839, 'triangle_residual': 17}
All certificates exact; max multiplier 5 minimum negative RHS -15
```
The finite enumeration is a proof of the small-core theorem because it exhausts the exact reduced structural possibilities with unbounded multiplicities, not a census of small original graphs.

## 7. Analytic exclusion of all residual configurations

H is a triangle on a,b,c and two isolated vertices x,y; every triple {i,x,y} and quadruple {i,j,x,y} with distinct triangle vertices is selected tight. Any low tree touches at most one triangle vertex. Let z count type {x,y}, and let r_i count all low trees touching i. Every low tree contributes to exactly one of z,r_a,r_b,r_c. By the exact component formula and connectivity of the surviving triangle pair or singleton,
[
 z+r_i=3k-1,\qquad z+r_i+r_j=4k-1.
]
Hence r_a=r_b=r_c=k and z=2k-1.

We show EVERY tight cut contained in B must contain both x,y. If U misses both, no low tree is isolated, and K-U is connected (x,y joined because z>0; every surviving triangle vertex touches at least one of them because r_i=k>0). Thus c(G-U)=1<k|U| for any nonempty such U. If U contains x but not y, let A be its set of triangle vertices and a=|A|. At most ka low trees are isolated, and p(U)<=2 because the surviving triangle vertices are connected to one another. Tightness implies ka+2>=k(a+1), impossible for k>=3. For k=2 it forces both bounds tight: p(U)=2 and exactly 2a isolated low trees. The first means a surviving triangle vertex exists and y has no low-tree connection to any surviving triangle vertex. The second means all low trees touching deleted triangle vertices are wholly contained in U, hence none touches y. Thus y has no low-tree connections to any triangle vertex at all, so d_G(y)=z=3<k+2=4, contradiction. Interchange x,y for the other case.

Take any edge from x to a low component of type {x,y} (there are z>=3 such components). This edge is nonbridge because G is bridgeless; a critical witness could be peeled into B and must avoid x. But no such tight cut exists. The edge is safe, contradiction. This excludes every analytic residual, completing the theorem for |B|<=5 and hence proving the six-vertex lower bound.

## 8. Scope, validation, and next frontier

[Lean scalar support](../sims/ToughCore22.lean): seven declarations checked by Lean 4.36.0-rc2 with --error=hasSorry, using only propext, Quot.sound and (in some omega-generated proofs) Classical.choice. The graph proof, finite enumeration coverage and certificate replay are not end-to-end Lean-formalized. [Exact diagnostic](../sims/tough_nested22.py) checks 994 connected graph-atlas graphs: 12 crossing-required witness instances, 7 actual witness peels, 740 intersecting tight-cut uncrossing inequalities, all PASS; diagnostic only. The five-core certificate is an exact exhaustive reduced proof, unlike the diagnostic.

The theorem is conditional only on the already documented prior high-core independent-set and safe-subdivision results; no other unproved new mathematical claim is used. It applies for all k>=2. The remaining bridgeless case has a nonempty direct high-core graph H on at least six vertices, disjoint low-component clique graph J, the exact multiplicity equations, and crossing tight witnesses. The exact reduced model is applicable to arbitrary high-core size. More promising than just increasing enumeration is exploiting the requirement that every high-to-low attachment also have a tight witness, which eliminated the last triangle residual. A complete answer to MathOverflow 210811 would require an unrestricted theorem at some positive rational toughness or a universal counterexample construction over the relevant parameters; no original count change. Independent nonauthor review and external novelty checks still needed.
