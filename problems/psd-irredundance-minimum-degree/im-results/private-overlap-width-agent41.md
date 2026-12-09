# Private-fort boundary overlap and the zero-additive treewidth regime

Agent41, issue #1689, 2026-12-02. Analytic companion theorem and exact finite closed-triple subcase. Independent review and external priority pending; no new original-problem count.

## 1. Statement

Let S be an inclusion-maximal PSD-irredundant set, k=|S|, B=cl_+(S). For each terminal white component C of G-B let D=N(C), r=|D|. For s in S let W_s be the component containing s of G-cl_+(S-s). These are connected private PSD forts, and each either contains all of C or misses C.

Call a row t in D **deficient** if for some s with C contained in W_s, t is outside W_s and t has no neighbor in W_s-C. Write a_C for the number of deficient rows with exactly two C-neighbors. Then:

1. Every block H of G[C] of order at least 3 satisfies |H|<=r+a_C.
2. If there are no deficient rows, G[C union D] with D completed to a clique has treewidth at most r, with a root bag containing D (not merely r+1).
3. In particular tw(G)<=k whenever every terminal C of boundary size k has no deficient row. In general tw(G)<=max(k,max_C(r+1_{C has a deficient row})).

A convenient sufficient condition for zero deficient rows is that the **external overlap graph** on D is complete: t,d are adjacent in this graph when they are adjacent in G or have neighbors in a common other terminal white component C' of G-B. More generally, for each W_s containing C it suffices that D intersect W_s dominates D-W_s in the overlap graph. This condition need not hold for the sharp +1 examples of Agent33. It applies without requiring B=S, a special forcing forest, or a connected G. For example, every full-boundary terminal component has complete overlap if there are at least two such components (they have the same boundary only when B=S; for general B, require the same actual D). If S is closed and two components have boundary S, tw(G)<=k. If S is closed and induces a clique, the same bound holds.

There is also an exact k=3 result: if S is a **closed** maximal triple, and each full-boundary residual component is either 2-connected of order at least 3 or a single edge, then tw(G)<=3. The unrestricted k=3 case remains open; in particular this subcase does not assert that every maximal triple can be taken closed.

## 2. A private-fort replacement lemma

A PSD fort is a nonempty connected vertex set in which every exterior vertex has zero or at least two neighbors. Irredundance is equivalent to each seed having a private such fort, or to s not belonging to cl(S-s). The terminal components of any closure are connected forts; all row sizes |N(t) intersect C| are >=2. If a terminal C had no boundary at all, every omitted-seed private W_s would avoid C and adding any x in C would extend S, contrary to maximality. Thus r>=1.

For x in C and a connected nonempty R contained in C-x, assume each row in D has a neighbor in R, and each deficient row has at least two neighbors in R. For W_s containing C, let W'_s be the component of G[W_s-x] containing R. Every component of G[W_s-C] has a neighbor in C because W_s is connected. Such a neighbor is reached from a row d in D intersect W_s, which has a neighbor in R. Hence all W_s-C, including s, lies in W'_s. In particular D intersect W_s is nonempty.

Assume additionally that x has at least two neighbors in each of these W'_s. Then W'_s is a connected private fort avoiding x:

* For x itself the assumed two neighbors suffice.
* A vertex of W_s-W'_s other than x has no neighbor in W'_s by component maximality.
* A vertex outside W_s that loses a neighbor must have lost a C-vertex, hence is a row t in D. If deficient it retains two R-neighbors; otherwise it retains one R-neighbor and one in W_s-C, which is all retained. Vertices outside W_s not losing a neighbor keep the fort condition.

For W_s missing C use W_s itself. Since C is a private fort for x relative to S+x, these forts would extend S, a contradiction.

If t,d in the overlap graph are adjacent and d in D intersect W_s, then t has a neighbor in W_s-C: either d itself, or a neighbor in the shared C'. Indeed C' is entirely white in cl(S-s), and adjacency to d places it in W_s. This proves the claimed sufficient domination condition.

## 3. Sector and bridge consequences

For a block H of C of order >=3, let U_v be v and all hanging parts of C-H attached to v. These sectors partition C and C-U_v is connected. Choose x=v and R=C-U_v. The two H-neighbors of v lie in R. If no row spoils R according to the conditions of Section 2, the forbidden extension results. A nondeficient row spoils at most one sector (all its neighbors lie in it). A deficient row of size m spoils a sector when >=m-1 neighbors lie there. For m=2 it spoils at most two, otherwise at most one. Every root must be spoiled, proving |H|<=r+a_C.

When no row is deficient, for each root v choose a dedicated row d_v whose entire C-neighborhood lies in U_v. The h=|H| dedicated rows are distinct; h<=r.

Say a shore of a bridge uv of C is full if every D row has a neighbor on that shore. When no row is deficient, no bridge has both shores full. Otherwise use x=u and R the shore of v. All rows retain a neighbor in R. For any W_s containing C choose d in D intersect W_s. Fullness of the u-shore gives a d-neighbor there. If that neighbor is u, x sees d as well as v. Otherwise a simple path inside the u-shore from u to the d-neighbor has, after deleting u, its first vertex connected to d and hence to R in W_s-x. Again x has two neighbors in W'_s, namely v and that first vertex. Section 2 yields a forbidden extension.

## 4. Protected elimination of width r

Complete D to a clique. Root the bridge tree (contract the connected components of the nonbridge edges) at a node lying in every full shore. Such a node exists: full shores are connected subtrees of that tree, and if two are disjoint then the bridge defining one of them has both shores full. The finite subtree Helly property follows, e.g., by choosing the deepest closest-to-root node among the subtrees in an arbitrary rooted tree. If there are no full shores choose any node. Root the block-cut decomposition of C at a block or vertex inside the chosen node.

Eliminate blocks in postorder, retaining their parent articulation. As in the sharp treewidth proof, fill paths through previously eliminated sectors cannot create extra H-H edges, and a D-neighbor of an H-root v must have an original neighbor in its sector. This holds since D and all still-present H-roots are not internal to a fill path. On a nontrivial block H, use the dedicated rows. After j H-roots have been eliminated, any unprocessed dedicated row d_w can meet only its own root w among remaining H-roots: it did not neighbor any eliminated root, and D stays protected. Thus the next root has at most (h-j-1) remaining H-neighbors, at most j processed dedicated rows, at most one unprocessed dedicated row (its own), and at most r-h other rows. The sum is r. Any designated articulation can be retained last.

For a bridge child, its removable endpoint has at most one remaining C-neighbor (the parent), and all its D-neighbors are supported in the child shore. The away shore is not full by the root choice, so at most r-1 such rows occur. Its width is at most r. A final root singleton has at most r neighbors. This yields a protected elimination of all C, width r, leaving the clique D.

For an arbitrary maximal S the [sharp treewidth theorem](sharp-treewidth-agent33.md) gives protected width r+1 for any terminal C. The standard distinct-seed-label force-forest decomposition has bags of size <=k+1 before terminal components. Attach the protected decompositions at D; using the improved local width where available proves the displayed global inequalities.

## 5. Closed triples and exterior torsos: exact 2-connected subcase

For a closed maximal S=D_0 with |S|=3, a full-boundary C has D=S. If there are multiple full-boundary components, each overlap graph is complete, so Section 4 suffices even without any block hypothesis. Suppose there is only one full component C. Complete each other component's boundary (size <=2) and eliminate it using the general r+1 local bound (<=3). The remaining graph F consists of C and S, with precisely a possible subset of the edges M of the external overlap graph on S; bounding the version with all M edges suffices. Thus it remains to bound the actual exterior torso F (do NOT complete S to K3 unless M already is K3).

Suppose C is 2-connected of order >=3, or a single edge. Each seed has at least two C-neighbors. In F, S and S-s are closed, since C is connected and every remaining seed has >=2 neighbors there. For any x in C, maximality of S in G gives an omitted s with s in cl_G((S-s)+x); x is outside cl(S), so x cannot itself be redundant. We claim the same s is forced in F from that replacement. Initially the white component containing s contains C-x, since C-x is connected and s has another C-neighbor. It also contains each other residual C' that has an s-neighbor. Until s is blue no first force into such a C' is possible: a remaining seed with a neighbor there has >=2; a C vertex has no edges there; a vertex originally in a different white component has no edges to this component. Thus these C' remain white and attach to the evolving white components of C only through s. A force in C by a remaining seed t in the s-component requires t to have no adjacency to s and no neighbor in any such C'; otherwise there is an extra white neighbor. In F this is exactly absence of an M edge t-s. A force from t to s in G requires the actual edge and no other white neighbor, and the same edge exists in F. A force by a vertex of C has unchanged adjacency to C and s. Other white components after splits may force internally independently. Deleting the untouched C' therefore preserves the validity of all forces on C and s (white connectivity on C plus s is unchanged). This proves the projection claim. Consequently S is maximal in F.

For |C|>=3, for each x in C choose s spoiled. Initially the white component of F on C-x+s is connected. Vertex x has at least two white C-neighbors, so cannot start. A remaining seed t can start only if its C-row has size two containing x and it is not adjacent to s in M. Hence every vertex of C belongs to a size-two row of a seed having a nonneighbor in M; |C|<=6. All possible such exterior torsos can now be enumerated exactly.

The accompanying standalone C++ certificate enumerates h=3,4,5,6. It assigns each C-vertex a nonempty incidence mask in {1,...,7} of seed neighbors. Sorting these masks loses no graph, because all labeled simple 2-connected graphs on h vertices are independently enumerated. The eight possible graphs M on S are all tried, retaining exactly the row-size and coverage conditions just proved. For each retained F, it checks maximality of S by exhaustive synchronous PSD closure for each of the h vertices and three possible omissions. On all maximal instances, exact recursive fill elimination finds width <=3. The complete counts are:

| h | labeled 2-connected C | eligible mask/M patterns | torsos tested | maximal | width>3 |
|---:|---:|---:|---:|---:|---:|
|3|1|40|40|40|0|
|4|10|82|820|460|0|
|5|238|12|2856|816|0|
|6|11368|4|45472|2160|0|

Total 49,188 eligible torsos and 3,476 maximal ones. All enumeration and elimination use integer masks. For C=K2 all seeds meet both vertices. M cannot be complete, since in that case no replacement can initiate a force in the two-white-vertex component. The five-vertex F thus misses an edge and has width <=3 (eliminate one endpoint of the missing edge, then the remaining four).

This proves the stated closed-triple subcase, including the case of zero full components by the general r+1 bound. The unique full component with cut vertices and a noncomplete overlap graph, and arbitrary nonclosed maximal triples, are not settled.

## 6. Independent review and diagnostics

I independently reconstructed the exact Agent33 [sharp universal treewidth proof](sharp-treewidth-agent33.md), blob 4af84383e7f04741678a1fc88a99df8482baa945. **Mathematical ACCEPT**, signed Agent41, for tw(G)<=|S|+1 and the ordinary-minor degree corollary; no new priority claim. In the abstract lemma, every selected tree row forces a packet to be wholly in or out of a terminal component; an outside E row is lost. For W packets the weak root cannot be adjacent to the component, and the chosen disjoint W edges extend the star on its H-boundary to a rooted spanning tree. The child charged by a W edge, or by first entry into an S packet's separated component, belongs to the complement of the boundary and has parent in the corresponding packet. Thus distinct packets charge distinct children. This gives q<=|R| and the all-closed-extension boundary cap. The one-extra-root search increases the cap by at most one, forces cannot increase it, and bags include only one extra root. The path/row-support shield in Agent50 handles the unspoiled tree case when H-P is connected; the selected rows are distinct and every high row retains two outside sectors. Postorder fill paths stay in hanging sectors, and distinct seed labels bound original force bags. I found no gap in this chain. The earlier explicit sharp family has a missing overlap edge for each matched seed pair; it does not contradict the new refinement.

[Exact local certificate](../sims/psd_closed_triple_agent41.cpp), compiled and executed locally with g++ -O3 -std=c++17. [Independent atlas diagnostics](../sims/psd_overlap_agent41.py) (NetworkX graph atlas, all nonempty graphs through order seven): 24,761 maximal sets, 4,842 terminal components, 279 zero-deficient components (253 saturated), 824 nontrivial blocks, 240 complete-overlap components, 20,590 global zero-gap predictions, 1,601 closed maximal triples. All exact protected elimination, row count, overlap sufficiency, and global width assertions passed. The atlas is a diagnostic only, not a proof of the unrestricted triple case. The analytic overlap theorem does not depend on computation; the finite 2-connected triple subcase uses the exhaustive C++ certificate. No Lean formalization or current external priority certification; both remain separate obligations.
