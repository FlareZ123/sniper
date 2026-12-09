# Independent B69: four WOWII 412 candidates and a new corona theorem

**Verdict (2026-12-04): ACCEPT the mathematics of 412a, b, d, e in the exact Agent13 manuscript**, blob `5c13e527777f28d197df0c813e42e9e74c0d0f74` ([proof](alternating-forest-leaf-exchanges-agent13.md)). Independent of A3 (`286625110073b14cadb15e4be1a3b6f32f610eb0`, [review](review-a-and-kernel-forest-agent3.md)). The four transcribed statements are established; current primary rows and external-priority adjudication remain pending. No verified-count increment. The bipartite part of 412f also follows; the full statement has a prior external refutation. The new general matching-deficiency bound below is author-level, not independently reviewed.

## 1. Exact scope and source gate

For finite simple connected G of order n>2 let P be its leaves, S=N(P), A2 the degree-two vertices, H the union of maximum-cardinality critical independent sets (maximize |I|-|N(I)| first, cardinality second, including the empty set). N means open neighborhood union, including vertices of the argument that have a neighbor there. c_L means order of a largest component (0 for the empty graph). The exact secondary records 412a–f in [the WOWII transcription](https://github.com/Kuberwastaken/c5-k4/blob/main/data/wowii-conjectures.json), blob `3e058cc44f42823fce94bc333f68e80f96b545ca`, were independently parsed. In a and b the general first clause |H| >= c_L(G[S]) is already noted as easy; when G is bipartite the added term is respectively alpha(G[V-N(S)]) and alpha(G[A2]). The other targets are d: |H| >= gamma_t(G), and e: |H| >= 1+Delta(G[N(S)]), both bipartite. The transcription marks c proved; do not count it. The valid bipartite f clause is |H| >= c(G[V-S])+mu(G[V-S]). No count for f; prior refutation of its full statement is documented in the dossier. The [official UHD catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) and its linked PDF were not accessible at the exact current 412 rows in this run. Targeted searches for critical-independent-set union, total domination and these inequalities yielded no direct earlier resolution, but this is not exhaustive or a primary-status certification.

## 2. Preliminary facts and independent a, b, e, f proofs

Let K be the union and C the intersection of maximum independent sets (MIS), W=K-C. A maximum matching of size mu leaves n-2mu unmatched; every matched vertex in any independent set I has its distinct mate outside I in N(I). Hence d(I)=|I|-|N(I)| <= n-2mu. In a Koenig–Egervary (KE) graph alpha+mu=n, a maximum independent set achieves 2alpha-n=n-2mu. Therefore the maximum-cardinality critical sets are exactly the MIS, giving H=K.

Every leaf belongs to H: in a maximum-cardinality critical set I containing neither a leaf p nor its support s, adjoining p increases cardinality without decreasing difference, a contradiction. If s belongs to I, replace s by its k leaves. This increases the difference by at least 2(k-1), impossible for k>1, and for k=1 gives another maximum-cardinality critical set containing p. Consequently |H|>=|P|>=|S|. Also some MIS contains every leaf, by swapping each support in a MIS for all its leaves and adding any missing leaves whose support is not selected (n>2 connected implies leaves are mutually nonadjacent).

For a in KE graphs, fix a largest component L of G[S], order k, and a maximum independent set J of G[V-N(S)]. If k>=2, each support in L has a support neighbor and hence is outside J; every leaf is outside J. Add k distinct leaves supported in L, obtaining alpha>=|J|+k. If k=1, all supports belong to J, since they are isolated in the residual. If J is not a global MIS, alpha>=|J|+1. If it is, swap a support for its leaf; the new MIS adds a distinct corona vertex. k=0 is immediate.

For b, let J be a maximum independent set in G[A2]. If k>=2 and r=|J intersect L|, add one leaf for each of the k-r unselected supports of L, yielding alpha>=|J|+k-r. Every selected support in J intersect L has exactly two neighbors, one leaf and one other support. In a fixed MIS M containing all leaves, neither support is selected. Swap that one leaf for its support in M; each of the r selected supports is therefore a distinct vertex in K-M. Thus |K|>=alpha+r>=|J|+k. If k=1 and a support is outside J, add its leaf. Otherwise J contains all supports; if J is not globally maximum, alpha>=|J|+1, and if it is, swap one support for a leaf to augment the corona. k=0 is immediate.

A stronger local observation for e: for any vertex v in N(S), some leaf p is not adjacent to v. Indeed, take a support s adjacent to v and a leaf of s; since v!=s, the leaf has no edge to v (even if it is v itself). Thus |K|>=1+alpha(G[N(v)]): if equality |K|=alpha(G[N(v)]) held, a maximum independent set of N(v) would itself be a global MIS equal to K, contradicting p in K. In a triangle-free KE graph N(v) is independent, so for a maximum-degree v in G[N(S)], |H|>=1+deg_G(v)>=1+Delta(G[N(S)]). If N(S) is empty, the bound is trivial. This proves e and its stronger triangle-free KE version.

For f let Q=G[V-S]. Since some global MIS contains every leaf, alpha(Q)=alpha(G) and corona(Q) is contained in K. In each nonempty bipartite component J of Q, alpha(J)>=mu(J), and if equality then both bipartition classes are MIS (of equal order), so its entire vertex set is the corona. In either case its corona has at least mu(J)+1 vertices, including isolated vertices. Sum over components.

## 3. New theorem: matching-deficiency corona bound

For **any** finite simple isolate-free graph, with C,K,W as above, put

    B0 = V - (K union N(W)),
    delta = |B0| - nu(C,B0),

where nu is maximum cardinality of a matching using only C–B0 edges. Then

    gamma_t(G) <= |K| + delta.

In particular, if B0 can be matched into C, gamma_t(G)<=|K|. This includes **every isolate-free KE graph**, extending the bipartite d inequality. The proof is constructive given the core and corona; the auxiliary matching calculations do not require solving total domination.

### 3.1 Reduction to paired representatives

C is independent and has no edge to K, since every member of K occurs with all C in a MIS. G[W] is isolate-free unless empty: for w in W choose a MIS omitting w, which must contain a neighbor of w, necessarily in W. Every vertex outside K has a neighbor in K (maximality), so every b in B0 has a neighbor in C. For every nonempty independent U subset B0,

    |N(U) intersect C| > |U|.                         (1)

Otherwise take any MIS, delete its C-neighbors of U, insert U (no neighbors in W); this improves the independence number or produces a MIS containing vertices outside K.

Choose a maximum C–B0 matching with pairs (a_i,b_i) indexed by i in I, a_i in C and b_i in B0. Let R be unmatched C vertices (roots), L unmatched B0 vertices. No R–L edge, by maximality. We initially select all W and exactly one representative in every pair, label 0 for a_i, 1 for b_i. Each unselected endpoint is then automatically dominated by its mate. Define the undirected pair-interaction graph Q on I: ij is an edge if at least one of the representative choices (0,1), (1,0), (1,1) yields an original edge between the pairs. These are its allowed labels (0,0 is impossible). Mark i if b_i has a neighbor in R. Aim to choose labels so each selected representative has a selected neighbor via Q or is a marked label 1 to be supported by a root.

### 3.2 Matching decomposition of Q

Use the standard Gallai–Edmonds structure theorem (e.g. Lovasz–Plummer, Matching Theory; [modern statement, Theorem 2.1](https://link.springer.com/article/10.1007/s00373-020-02266-6)). Let D be the vertices missed by some maximum matching of Q, A=N_Q(D)-D, E the remainder. Each component of Q[D] is factor-critical; Q[E] has a perfect matching; there is a matching of A into distinct components of Q[D]. On any ordinary matching edge choose an allowed label pair, immediately supporting both representatives.

Choose the A-to-components matching to maximize the number of separator vertices a in A whose selected label can be 0 (over all incident edges into their assigned component). Fix such allowed labels at both endpoints, and perfectly match the rest of each assigned factor-critical component after deleting its used endpoint. Perfectly match E too. It remains to handle every unassigned factor-critical component T. There are three cases.

* **Marked index.** Choose label 1 at one marked i in T, and perfectly match T-i. The marked representative will be supported by a root.
* **Internal (1,1) edge.** Suppose uv is such an edge. Take near-perfect matchings of T missing u and v respectively. Their symmetric difference contains an even-length alternating u-v path (endpoints are the only degree-one vertices). Together with uv it is a simple odd cycle whose complement has a perfect matching (restrict the matching missing u). Choose allowed labels independently for every cycle edge, using (1,1) on uv. Every cycle edge has at least one label 1, and uv has two. Thus the number of label-1 incidences exceeds the number of cycle vertices. At some vertex both incident edges have label 1 there. Keep those two edges as a compatible three-vertex star, assigning the common center label 1 and the other endpoints their required labels. The remaining even path can be matched along its edges, and the complement of the cycle perfectly matched. All chosen representatives have support, including the center.
* **Neither.** Then U={b_i:i in T} is independent and has no root neighbors. By (1), U has a C-neighbor outside {a_i:i in T}. That neighbor is some matched a_j outside T, so j in A, since distinct D components have no edges between them and D has no edges to E. Edge ij has label (1,0). In the chosen A-to-components matching j must have label 0: if label 1, reassign j to the unassigned component T using this very edge, releasing its previous component and increasing the maximized count by one. Contradiction. Thus set i's label to 1, perfectly match T-i, and use the already selected a_j as support. Many components may use the same label-0 separator; there is no conflict.

This exhausts the components, including singleton factor-critical components.

### 3.3 Completing total domination and the KE specialization

Start with W and all representatives. For each root c in R that has an initially selected neighbor, add c itself. This supports every initially selected representative relying on a mark. For each other root add any neighbor b (existence by isolate-freeness). Such a neighbor is not in K and cannot belong to L (no R–L edge). If paired in B0 its mate was initially selected because b was not initially selected; if outside B0 it has a neighbor in W. Thus the new neighbor is dominated, and every root is dominated. W and all vertices outside K with a W-neighbor were already dominated. All paired endpoints are now dominated. Finally, for each missing b in L add any C-neighbor of b, which is already dominated by the construction. This costs at most

    |W| + |I| + |R| + |L| = |K| + delta.

This proves the theorem, with empty sets handled by the same construction. In a KE graph fix a maximum matching and MIS M. Since |V-M|=mu, every matching edge joins M to its complement and saturates that complement. Every MIS chooses exactly one endpoint of each edge and all unmatched vertices. For a matched pair either both endpoints occur in some MIS (both in W), or one belongs to C and its mate to V-K. Hence the matching saturates V-K into C. In particular delta=0. Together with H=K this establishes the stronger all-KE version of d, independently of the alternating forest argument.

The bound d is sharp already on any tree with every edge subdivided once, starting with a tree on a>=2 vertices. Old vertices form the unique MIS: any nonempty collection of chosen subdivision vertices corresponds to forest edges having strictly more endpoints than edges. A total dominating set selects old vertices forming a vertex cover and subdivision vertices corresponding to an edge cover of the base tree. By Koenig's theorem and the edge-cover identity their optimal sizes sum to mu+(a-mu)=a=|H|. This also checks the manuscript's sharpness assertion. Its alternating forest proof is correct: BFS follows alternating matching pairs from unmatched MIS roots, each newly reached pair adds a forest edge between the parent and its mate. The simultaneous same-bipartition flip on the unreached pairs proves that these are exactly the forced pairs; vertex cover plus edge cover of the forest costs the number of its vertices. The matching-deficiency proof above does not need the bipartition flip.

## 4. Reduction of the outstanding full corona conjecture

The unrestricted inequality gamma_t(G)<=|K| is equivalent to its restriction to connected isolate-free graphs with **unique** maximum independent set. Indeed consider G[C union B0]. By (1) every independent set using a nonempty independent subset U of B0 is strictly smaller than C (remove all its C-neighbors). Thus C is the unique MIS. No B0 vertex is isolated; any isolated C vertex has a neighbor outside B0 already dominated by W. Apply the proposed unique-MIS inequality separately to each nontrivial connected component and add one such neighbor for each isolated C vertex; add W itself. The budget is at most |C|+|W|. The converse is immediate. The present theorem settles the matchable branch of the unique-MIS problem, not the general deficient branch.

## 5. Reproducible diagnostic and status

[Python checker](../sims/corona_ge_agent69.py), exact blob `060159ad193e002d109a5210b951df59a91f1e5e`, Python 3 / NetworkX 3.6.1. Computes core/corona by independent exhaustive MIS enumeration, GE sets by deletion/matching tests; constructs the TDS explicitly and checks every vertex's open neighborhood and size budget. Local run PASS: 1,043 isolate-free atlas graphs (336 KE, 938 zero deficiency); 1,377 valid seeded planted unique-MIS graphs among 2,500 attempts; five odd-cycle plants. Across these runs: 610 marked, 430 internal-odd-cycle, 25 outgoing-attachment and 66 separator-match cases. No finite search is used as proof. New matching-deficiency theorem, unique-MIS reduction, and local neighborhood independence strengthening await independent review and broader priority search.

The two mathematical reviews now agree on the exact four source transcriptions; no formal count change pending primary-row/priority gate. In particular do not conflate an independently checked candidate with an externally published solution.
