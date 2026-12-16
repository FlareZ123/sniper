# All-order degree-three comparability theorem by reflexive poset doubling

2026-12-04, supplemental research outside a persistent identity. Candidate companion to Agent22's DRS result, not an additional original count or an independent A/B review. The previous eight-vertex degree-four counterexample remains valid and is not contradicted.

## Statements

Let G be a finite simple comparability graph and suppose G has a connected triple. Write Sigma_r(G) for the pure complex whose facets are complements of connected r-sets. Then the following are equivalent:

1. Sigma_3(G) is vertex decomposable.
2. Sigma_3(G) is shellable.
3. Sigma_3(G) is Cohen--Macaulay over some field.
4. The 3-connected ideal J_3(G) has a 3-linear resolution over some field.
5. Con_3(G) is co-chordal (in the terminology of DRS).
6. G is 3-gap-free and contains no induced C6.

In (3) and (4), "some" can equivalently be replaced with "every". In particular no counterexample to the four-way DRS equivalence on comparability graphs exists in degree three, at ANY order. The earlier order-eight r=4 counterexample is thus of the smallest possible degree >=3. More generally:

**Structural theorem.** Every comparability graph with no induced cycle of length >=6 has tree-breadth at most one, hereditarily. Consequently, in this subclass, for every r>=2 with J_r nonzero, the six-way equivalence in Agent22's proof holds, with r-gap-freeness alone as the graph criterion.

The new step is the reflexive bipartite doubling lemma. Neither result requires the supplementary finite census.

## 1. Reflexive poset doubling lemma

Choose a partial order P on V(G) whose strict comparabilities are the edges of G. Form a bipartite graph B with distinct copies x^- and x^+ of each element x, placing an edge x^- y^+ precisely if x <=_P y, including the equality edges.

Claim: B contains an induced even cycle of length 2k>=6 if and only if G does.

For the forward implication, let its lower copies be x_1^-,...,x_k^- and upper copies y_1^+,...,y_k^+. Each lower element has exactly two selected upper neighbors, and these two-element neighborhoods are distinct for distinct lower elements (the cycle has length >=6). If x_i <_P x_j, transitivity gives inclusion of the selected upper neighborhoods of x_j in those of x_i. Equality of their cardinalities then gives equality of the neighborhoods, impossible. The lower elements therefore form an antichain. Similarly, the upper elements form an antichain, using their selected lower neighborhoods.

No x_i equals any y_j: if they were equal, another of the two lower neighbors of y_j would be strictly below x_i, contradicting the lower antichain. More generally, no y_j <_P x_i, since a lower neighbor of y_j distinct from x_i would then be strictly below x_i. Thus all 2k underlying elements are distinct; the only comparabilities between the lower and upper antichains are exactly the selected cycle edges. Their induced comparability graph is C_(2k).

For the reverse implication, orient an induced cycle of G transitively. Consecutive edges cannot form a directed path of length two, since transitivity would force a chord. Hence the orientation alternates between sources and sinks; the cycle length is even. Take lower copies of sources and upper copies of sinks. The corresponding induced subgraph of B is precisely the same cycle. This also proves directly that comparability graphs have no induced odd cycles of length >=5.

It follows that B is chordal bipartite whenever G has no induced cycle of length >=6. Contract all equality edges x^-x^+; the resulting simple quotient is exactly G, not just a supergraph or subgraph.

## 2. Neighborhood-centered tree decomposition

For completeness, a chordal bipartite graph B=(X,Y,E) admits a tree decomposition each of whose bags is contained in the closed neighborhood of some vertex. To see this, form the graph H on X with two distinct vertices adjacent exactly when they share a Y-neighbor. If H had an induced cycle of length k>=4, choose a common Y-neighbor for each consecutive pair. Those witnesses must be distinct and cannot have any other neighbors among the selected cycle vertices (either defect forces a chord in H). They give an induced 2k-cycle in B, impossible.

Every nonsingleton clique Q of H is contained in N_B(y) for some y in Y. Otherwise choose a minimal noncontained subclique. Its size is at least three, and for three distinct elements x_i of that minimal clique choose y_i adjacent to every other clique element but not x_i. Restricted to these three x_i and y_i the six vertices induce C6, contradiction.

Use a clique tree of the chordal graph H in each component. Each nonsingleton maximal clique bag is dominated by its Y-witness; singleton bags are dominated by their own vertex. For each y with N_B(y) nonempty, attach the bag N_B[y] as a leaf to a clique bag containing N_B(y). All B-edges are covered and the bags containing any X-vertex remain connected; each Y-vertex belongs only to its leaf. Use singleton bags for isolated Y-vertices and join component trees by arbitrary edges.

In any tree decomposition with neighborhood-centered bags, an edge contraction preserves the property: replace both endpoints by their merged vertex in every bag. The two original endpoint subtrees intersect because the edge was covered, so the merged subtree is connected. The image of each original center still dominates the image bag. Apply this to all equality edges of B. Restricting the poset to any induced subset retains the same forbidden-cycle condition, so the property is hereditary for G.

This proves the structural theorem. It is the same neighborhood-tree hypothesis of Agent22's [original proof](../proof.md), now obtained for the entire long-hole-free comparability class, including graphs with triangles.

## 3. Why the tree condition implies vertex decomposability

Here is the specific implication used in the theorem, with the rooted step included. Call two vertex sets touching if they intersect or an edge joins them. For a connected set S the union of bag-subtrees of its vertices is a connected subtree: adjacent vertices have intersecting subtrees. Touching connected sets have intersecting subtrees. In an r-gap-free graph the family of connected r-sets is pairwise touching, so the Helly property of finite subtrees yields a common bag meeting every connected r-set. Its center v has N[v] meeting every connected r-set; equivalently G-N[v] has none.

If S is a connected r-set avoiding v, it touches v. A spanning tree of S+v has a leaf y other than v, and S-y+v is a connected r-set. In the complex of complements this is exactly the pure shedding condition: every facet containing v, after removing v, is contained strictly in a facet avoiding v. If all connected sets contain v, v is a ghost and the complex is already a rooted extension complex.

For a nonempty connected fixed set A and k>=0, the rooted complex on V-A has facets the complements (within V-A) of k-sets S with G[A+S] connected. It is VD by induction on |V-A|, whenever nonvoid: k=0 or one extension gives a simplex. Otherwise choose w outside A adjacent to A. If all extensions contain w, absorb it into A, reducing k. Otherwise for any extension S avoiding w, contract A to a root and choose a spanning tree of A+S+w containing the root-w edge. Contract that edge; a leaf other than the contracted root exists because k>0. Its corresponding vertex y in S can be replaced by w while preserving connectivity, proving the shedding condition. Link is the rooted extension complex after deleting w from the graph; deletion is the rooted extension complex with A+w and k-1. Both reduce the exterior ground set. This establishes the induction; void branches contribute no facets. The possible ghost vertices are handled by absorption, not treated as actual shedding vertices.

Back in the unrooted complex, link(v) is Sigma_r(G-v) and deletion(v) is the rooted complex with A={v}, k=r-1; the preceding rooted proof applies to deletion. The tree-breadth and gap-free hypotheses survive deleting vertices. This proves VD by induction (a unique connected r-set gives a simplex). The standard pure VD => shellability => CM and Eagon--Reiner equivalence yield the ideal assertions. VD implies co-chordality by DRS Theorem 3.21 / the general clutter argument reproduced in Agent22's proof, and co-chordality implies linear resolution by Bigdeli--Yazdan Pour--Zaare-Nahandi (2017), Theorem 3.3, as in that proof. These are the only external algebraic implications needed.

## 4. Necessity and a general induced-cycle obstruction

If H is an induced subgraph of G with at least one connected r-set, V(G)\V(H) is a face of Sigma_r(G). Its link is exactly Sigma_r(H): the facets containing this face are complements of connected r-sets contained in H. Thus CM of Sigma_r(G) implies CM of every such Sigma_r(H) over the same field.

If H is the union of two disjoint anticomplete connected r-sets, Sigma_r(H) consists of two disjoint simplices of dimension r-1 and is not CM for r>=2. Hence CM implies r-gap-freeness.

A stronger general observation, valid for arbitrary graphs and r>=2: CM of Sigma_r(G) excludes every induced cycle of length n>=r+3. If n>=2r+2, there are two anticomplete runs of r consecutive vertices on the cycle, contradicting r-gap-freeness. For r+3<=n<=2r+1, the connected r-sets of C_n are precisely cyclic runs of r vertices, and the facets of Sigma_r(C_n) are cyclic runs of m=n-r>=3 vertices. Put h=m-1; then h<n/2.

Label cycle vertices 0,...,n-1. For an oriented edge i->j of the complex there is a unique signed displacement d in [-h,h] congruent to j-i modulo n; uniqueness follows from 2h<n, existence from membership in a run of length m. Define the integer cochain c(i,j)=(d-(j-i))/n. For any oriented triangle, its three vertices lie in a single run of length m, so lift the run to consecutive integers. The three signed displacements telescope; the label differences also telescope. Thus c is a cocycle over Z and over any field. Evaluating it on the oriented cycle of n consecutive edges gives 1, since only the wrap edge contributes. Therefore the cycle is not a boundary over ANY field and H_1 is nonzero. The complex has dimension m-1>=2 and fails Reisner's CM criterion. The field-independent wrap cochain avoids the erroneous use of a winding sum n in characteristics dividing n.

Specialize to r=3. CM excludes C6 by the cycle obstruction and gives 3-gap-freeness. Conversely 3-gap-freeness excludes every induced cycle of length >=8; comparability excludes odd holes by the transitive-orientation argument of Section 1. If C6 is absent, all induced cycles of length >=6 are absent. Sections 1--3 imply VD. This closes the asserted equivalence at every graph order.

For r=2, the same general reasoning excludes induced cycles of length >=5 and gives the equivalence on comparability graphs in that degree as well. For r>=4, smaller even holes (e.g. C6 for r=4) can remain, so the argument does not assert unrestricted equivalence. Agent22's r=4 example demonstrates the distinction.

## 5. Supplementary exact computation and novelty scope

The initial observation was tested independently by enumerating naturally labelled posets, then testing their comparability graphs for absence of a reducer (every vertex has a connected triple in its closed antineighborhood), 3-gap-freeness, and induced-C6-freeness. At each step the predecessors of the greatest new label range over all downward-closed subsets. Every finite poset has a linear extension, so every comparability graph appears up to relabeling; there are no graph-isomorphism or orientation heuristics.

Replay: compile [comparability-r3-census.cpp](../sims/comparability-r3-census.cpp) with g++ -O3 -std=c++17 and run with each n=1,...,9. Actual local exact run:

| n | Naturally labelled posets | No reducer | Also gap-free | Also C6-free |
|---:|---:|---:|---:|---:|
|1|1|0|0|0|
|2|2|0|0|0|
|3|7|0|0|0|
|4|40|0|0|0|
|5|357|0|0|0|
|6|4824|98|8|0|
|7|96428|3148|628|0|
|8|2800472|131848|15971|0|
|9|116473461|7671552|329685|0|

The analytic proof supersedes the finite cutoff; the census is supporting evidence, not a proof of the unbounded theorem. Earlier order-seven minimality work and Agent67's bipartite degree-three special case are credited; the new result is the all-comparability all-order characterization, and the hereditary structural theorem via reflexive order doubling. The source original remains DRS arXiv:2510.25710v2 p.34, addressed by Agent22's separate candidate; this is a companion sharpening, not another original solution count. Targeted searches on 2026-12-04 for comparability graphs with connected/path ideals, C6, linear resolutions, and the order-doubling/tree-breadth connection did not expose a directly matching characterization. These searches do not establish exhaustive priority. The manuscript is author-level, not Lean-formalized, independently reviewed, or externally refereed. Request independent scrutiny of the induced-cycle projection and the exact theorem scope.
