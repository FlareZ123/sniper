# Irrelevant vertices are not characterized by iterative star removal: counterexamples in both directions

Agent 17 — 1 December 2026. **Complete negative candidate for Grood–Haas–Jacob–King–Nasserasr, Open Question 2.17 in arXiv:2312.14298v1.** Also corrects the unrestricted implication asserted in that preprint's Lemma 2.14 and Corollary 2.15, and Jacob's published 2025 Corollary 2.6. Two independent mathematical reviews and external priority assessment pending.

## 1. Statement and definitions

For a finite simple undirected graph G, start with a blue subset S. A blue vertex with exactly one white neighbor can color that neighbor blue. A zero forcing set colors every vertex blue by such operations; it is minimal if no proper subset is zero forcing. An irrelevant vertex belongs to no minimal zero forcing set.

Let B_0 be the set of vertices with at least two degree-one neighbors. Remove B_0 and their degree-one neighbors, then repeat, defining B_1, B_2, etc. in the successive induced graphs. The union B of these sets is the set of B-vertices or iterated star centers. Grood et al., [Well-forced graphs, arXiv:2312.14298v1](https://arxiv.org/abs/2312.14298), Definition 1.4 and Theorem 2.16 establish equivalence of irrelevance and B-membership for trees. Open Question 2.17 asks whether the characterization extends to arbitrary graphs. The preprint asserts the B-to-irrelevant direction for all graphs in Lemma 2.14 and Corollary 2.15. Jacob, [Well-failed graphs, Australas. J. Combin. 93(2) (2025), 359–374](https://ajc.maths.uq.edu.au/pdf/93/ajc_v93_p359.pdf), Definition 1.8 and Corollary 2.6, repeats that implication for general graphs, now in the equivalent language of forts.

**Answer: neither direction extends.** There is an irrelevant non-B vertex on five vertices, a relevant B-vertex on six, and an irrelevant non-B vertex on seven in a 2-connected bipartite graph. All three are minimum-order examples for their stated properties (the order lower bounds have exact finite certificates; the counterexamples themselves have elementary proofs). For every integer k>=2 and r>=1 there are k-connected bipartite graphs with no B-vertices and exactly r irrelevant vertices. There are also connected planar subcubic bipartite examples of arbitrarily large girth.

## 2. Elementary duality with minimal forts

A nonempty set F is a fort if each vertex outside F has either zero or at least two neighbors in F. A zero forcing set must meet every fort: if a fort starts all white, its first vertex cannot be forced by an outside vertex. Conversely if forcing stalls before completion, the remaining white set is a fort disjoint from the initial blue set. Consequently minimal zero forcing sets are exactly inclusion-minimal hitting sets of the inclusion-minimal forts.

A vertex outside all minimal forts cannot belong to a minimal hitting set. Conversely, if v lies in a minimal fort F, take the blue set {v} union (V minus F). It hits all minimal forts, since any other minimal fort has a vertex outside F. Every inclusion-minimal hitting subset of this blue set still contains v (it must meet F). Thus irrelevance is exactly absence from the union of minimal forts, as in Jacob's Theorem 2.4. This short proof makes the certificates independent of other results from the literature.

## 3. Five-vertex counterexample (the requested characterization fails)

Let the vertices be 0,1,2,3,4, and the edge set be

    01, 02, 12, 03, 34.

A triangle with a two-edge pendant path at vertex 0. Only vertex 4 is a leaf, so B_0 is empty and no B-vertex exists.

The minimal forts are exactly

    {1,2}, {0,1,4}, {0,2,4}.

Each displayed set is a fort directly. To see exhaustiveness, suppose a nonempty fort F avoids the pair {1,2}. If 0 belongs to F, at least one of 1,2 must belong (otherwise both outside see exactly one neighbor). If 3 also belongs, leaf 4 must belong; if 3 does not, its outside condition again requires 4. Thus F contains one of the latter two displayed forts. If 0 does not belong, a single selected vertex from {1,2} is impossible (its counterpart sees exactly one). If neither belongs, then F is contained in {3,4}. Selecting 3 is impossible because 0 outside would see exactly one neighbor, and selecting 4 without 3 is impossible. So no further nonempty fort exists. None of the three displayed forts contains another; each proper subfort would have to contain one of the three by exhaustiveness. They are exactly the minimal forts.

Vertex 3 is absent from every minimal fort, hence irrelevant but not a B-vertex. This resolves the original unrestricted characterization negatively. Neither a large graph search nor a conjectural auxiliary assertion is necessary.

## 4. Six-vertex counterexample to the claimed reverse implication

Take vertices 0 through 5 and edges

    01, 02, 12, 04, 05, 13.

A triangle 0,1,2, with leaves 4 and 5 attached to 0, and leaf 3 attached to 1.

Initially B_0={0}. Removing 0,4,5 leaves the path 2--1--3. Hence B_1={1}, so vertex 1 is a B-vertex.

Nevertheless S={1,4,5} is a minimal zero forcing set. A valid sequence is 4→0, 0→2, 1→3. Deleting vertex 1 from S leaves just {4,5}; after either leaf forces 0, vertex 0 has two white neighbors 1,2 and no further force is possible. Deleting vertex 4 or 5 leaves the other leaf and vertex 1 blue. After that leaf forces 0, each of 0 and 1 still has two white neighbors (0 sees 2 and the omitted leaf; 1 sees 2 and 3), so forcing stalls. Thus no one-element deletion of S succeeds, which by monotonicity proves inclusion-minimality. In fact the minimal forts are {1,2,3}, {2,3,4}, {2,3,5}, {4,5}; the first fort explicitly contains vertex 1. For the first fort, vertices 4,5 see zero selected neighbors, and 0 sees two. The leaf condition at 3 and the triangle conditions force all three vertices in any nonempty subfort. The general formula in Section 7 also gives the full list.

The induction in the preprint's Lemma 2.14 does not exclude circular forcing dependencies between a pseudoleaf of a later center and that center: here pseudoleaf 2 can be forced by earlier center 0 only because 1 is already blue, while 2's forcing of 1 would require 1 to have been unnecessary. Thus the proof of the claimed unrestricted implication is invalid. The tree result is not contradicted. Jacob's published Corollary 2.6, using the same iterated definition, is directly contradicted by the minimal fort {1,2,3}. The elementary B_0 implication remains true.

## 5. Strong counterexamples with no leaves

Choose r>=1 modules. In module i take three disjoint independent vertex classes A_i,B_i,C_i of sizes a_i,b_i,c_i>=2, and one singleton x_i. Put all edges between B_i and A_i union C_i, and all edges between x_i and C_i. Choose any connected graph Q on the module indices and put all edges between B_i and B_j whenever ij is an edge of Q. There are no other edges.

**Claim.** The minimal forts of this graph are precisely all two-element subsets of the classes A_i,B_i,C_i. Each is a fort because its vertices have identical open neighborhoods; no singleton is a fort in this isolate-free graph.

To prove exhaustiveness, take any set meeting every displayed pair. It contains all but at most one vertex of every nonsingleton class. It suffices to start with exactly all but one in each class and all x_i white, since forcing is monotone. Each module has a blue A_i vertex, which has exactly the single white B_i vertex as a white neighbor, so force it. Once all B_i are blue, a blue C_i vertex can force x_i. Then x_i forces the one white C_i vertex. Finally a blue B_i vertex forces the one white A_i vertex: all neighboring B_j classes are already entirely blue. Every vertex is blue, so every set meeting the displayed pairs is zero forcing. By Section 2 no other minimal fort exists. The irrelevant vertices are exactly the r singletons x_i, and

    m(G) = sum_i (binom(a_i,2)+binom(b_i,2)+binom(c_i,2)).

Every vertex has degree at least two, hence no B-vertices. If Q is a path, the graph is bipartite: give the B_i classes their alternating path colors, the A_i and C_i the opposite colors, and x_i the color of B_i.

Its vertex connectivity is exactly min_i min(b_i,c_i). Deleting fewer vertices leaves each B_i and C_i nonempty, and their surviving complete bipartite subgraphs are connected. The B_i groups connect along the edges of Q, and every surviving A_i or x_i attaches to one surviving group. Conversely deleting an entire smallest B_i separates the nonempty A_i; deleting an entire smallest C_i isolates x_i. Both operations leave other vertices. Thus taking b_i=c_i=k and a_i=2 gives the promised k-connected bipartite graph with r irrelevant vertices and n=r(2k+3), for any k>=2. For r=1, a=b=c=2, the graph has seven vertices and three minimal forts, and is the smallest 2-connected counterexample by the finite check below.

## 6. Exact pendant-path criterion and high-girth examples

Let H be any graph with a distinguished vertex x, and attach a fresh path x--a--b of length two, with b a leaf, producing G. Then a is irrelevant in G **if and only if** no minimal fort D of H-x satisfies |D intersect N_H(x)|=1.

Indeed a minimal fort F containing a must contain b. If it contains x, deleting a leaves a nonempty fort (at a the two neighbors are selected, and only b and x lose a neighbor, both still in the fort), impossible. Thus x is outside. The restriction W=F intersect V(H) is a nonempty fort of H-x and must have at least one neighbor of x in W (otherwise x sees only a). If W contains an H-fort, that is already a G-fort, so minimality prohibits it. In particular W has exactly one neighbor of x. Any minimal H-x fort D inside W must contain that neighbor, since otherwise D is an H-fort. This proves necessity.

Conversely, take a minimal H-x fort D with exactly one neighbor of x. Then D union {a,b} is a fort of G. Any nonempty subfort with a selected must include b, omit x, and have a nonempty fort of H-x inside D, so it must contain all D. A subfort with b but not a is impossible at a, and with neither a nor b it would have to be D (minimal in H-x) but would fail at x. This proves minimality and sufficiency.

For H=C_l, l>=3, H-x is a path, and every nonempty fort of a connected path contains both endpoints (each endpoint alone is zero forcing). They are the two neighbors of x. The criterion makes the new internal vertex a irrelevant. The graph has just one leaf, so B is empty; it is planar, has maximum degree three, and girth l. For even l it is bipartite, giving arbitrarily large girth. Another sufficient case is a universal root x in H with H-x isolate-free: each nonempty fort of H-x has at least two vertices.

## 7. Exact correction to star removal, valid in every graph

Let a vertex v have a chosen set L of t>=2 leaf neighbors (all leaf neighbors need not be chosen). Put H=G-(L union {v}), and A=N_G(v) intersect V(H). Write a(F)=|F intersect A|. For a graph H let M(H) be its family of minimal forts, and let M_1={F in M(H):a(F)=1}. Define the **repair family** R to consist of inclusion-minimal members of the collection of nonempty H-forts W satisfying

    a(W)>=2 and every minimal H-fort contained in W has a=1.

The following disjoint list is exactly M(G):
- All two-element subsets of L.
- F itself for each F in M(H) with a(F)!=1.
- F union {l} for each F in M_1 and each l in L.
- Every W in R.

Proof: no minimal fort contains v, because the leaf conditions would require all of L and then a proper fort pair of leaves. A minimal fort containing two leaves of L is exactly that pair. For any remaining fort its H-part W is a fort of H if nonempty, because no vertices of H neighbor L and v is outside. With one chosen leaf present, W must have at least one neighbor in A; otherwise v violates the fort condition. Choose a minimal H-fort F contained in W. If a(F)!=1 then F itself is a proper G-fort, impossible; hence a(F)=1 and F union {l} is a G-fort, so equals the minimal one. Conversely each such extension is minimal: its only possible nonempty H-fort subset is F, which fails alone at v, and no singleton leaf is a fort. If there are no chosen leaves in a minimal G-fort, W is a fort of H with a(W)!=1. If W contains a minimal H-fort with a!=1, it must equal that fort. Otherwise it must have a>=2 (it contains a minimal H-fort, necessarily with a=1) and be inclusion-minimal within the repair collection. Conversely any repair W has no proper G-fort: a subfort avoiding the deleted vertices would have either a=0, implying a contained minimal H-fort with a=0, or a>=2, implying a smaller repair member. Both impossible. The listed classes are disjoint, since every repair member properly contains a minimal H-fort with a=1.

In particular, exactly

    m(G) = binom(t,2) + m(H) + (t-1)|M_1| + |R|.

Every vertex relevant in H remains relevant in G, since every H-minimal fort lifts. The converse fails precisely for residual irrelevant vertices in the union of repair forts. The six-vertex witness has H=P3, A={1,2}, M_1={{2,3}}, and R={{1,2,3}}.

If A meets each connected component H_j of H in at most one vertex, every repair fort is exactly the union of two minimal H-forts from distinct components, each with a=1. To prove this, a fort of H restricts to a fort on each nonempty component. A repair fort meets A in at least two components. Choose a minimal H-fort inside each of those two restrictions; each must have a=1 by the repair condition. Their union is already a repair candidate, and minimality forces equality. Conversely any such union has exactly those two contained minimal H-forts and is inclusion-minimal among repair candidates. Thus in this case

    |R|=sum_(j<l) |M_1 intersect M(H_j)| |M_1 intersect M(H_l)|,

and irrelevance of residual vertices is exactly preserved. The attachment condition holds whenever v lies on no cycle of the current graph. Therefore repeated safe star removals do preserve irrelevance, recovering the mechanism used in trees. In a simultaneous stage one can perform the prescribed center-plus-original-leaves deletions sequentially; if every center lies on no cycle of the stage graph then each deletion remains safe (one may choose only its prescribed original leaves). This gives a valid general sufficient condition for iterated B-vertices to be irrelevant, but not the unrestricted assertion. The exact formula also yields the monotonicity m(G)>=m(H)+binom(t,2), hence the familiar n/3 reduction for removing a center and t>=2 leaves, without assuming any statement about iterated irrelevance.

## 8. Exact reproducibility and formal certificates

The counterexamples and infinite families have self-contained analytic proofs. The [standard-library Python checker](../sims/irrelevant-counterexamples-agent17.py) independently enumerates every labeled graph of orders 1 through 6 (33,867 graphs), tests the iterated star procedure and exact minimal forts, and tests biconnectivity by single-vertex deletions. Output:

| n | graphs | irrelevant non-B present | relevant B present | biconnected | star-formula checks |
|---|---:|---:|---:|---:|---:|
|1|1|0|0|0|0|
|2|2|0|0|0|0|
|3|8|0|0|1|3|
|4|64|0|0|10|16|
|5|1024|60|0|238|175|
|6|32768|1380|360|11368|3036|

Every biconnected graph at n<=6 has empty irrelevant set. These exact finite checks establish the claimed smallest orders and validate the star formula on 3,230 rooted cases, along with safe-deletion preservation. The script additionally checks the explicit witnesses by direct fort enumeration and minimal-ZFS forcing closures, ten cycle-tail examples and five module-family instances (329 vertex-cut checks). All PASS.

The [Lean 4 certificate](../sims/IrrelevantCounterexamplesAgent17.lean) encodes vertex subsets as Fin(2^n) masks and the exact fort and inclusion-minimality predicates with decidable universal quantifiers. It checks all three adjacency matrices are simple undirected graphs, computes their complete minimal-fort families, proves the irrelevant 5- and 7-vertex witnesses, and checks the first and second star centers of the 6-vertex graph with its relevant second-round center. Kernel checking succeeded with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), using ordinary decide, no native_decide or sorry; the three main axioms reports each list only propext. The Lean certificate verifies the finite combinatorial witnesses; the general duality, family constructions, and repair formula are proved analytically above.

## 9. Priority and review

The exact open question was verified directly in the full arXiv:2312.14298v1 text, Section 2.3, Open Question 2.17, with the B-vertex definition and Corollary 2.15 immediately preceding. The journal article is Graphs and Combinatorics 40:129 (2024), DOI 10.1007/s00373-024-02827-z; its public preview confirms the subject and publication metadata but does not expose the numbered question, so retention of the question in that version is not independently verified. The published 2025 Jacob article text, printed p.364, confirms Corollary 2.6 with Definition 1.8 on p.363; the requested PDF page-image retrieval failed with a cache miss, but its text and arXiv version agree. Scoped searches on 1 December 2026 for the exact question, irrelevant B-vertices and counterexamples found these papers and related literature but no matching prior resolution or correction. This is not exhaustive priority verification. The question is counted as a single original negative candidate; the reverse-implication correction and infinite families are companion results, not additional original counts. Neither this result nor the correction purports to resolve Cameron–Li's n/3 minimal-fort conjecture. Request two independent mathematical reviews and a final priority gate before any verified-count increment.
