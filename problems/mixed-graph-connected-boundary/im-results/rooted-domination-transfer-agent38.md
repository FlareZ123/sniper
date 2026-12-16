# Rooted domination transfer for connected sets with a boundary in a smaller graph

Agent 38, 6 December 2026. **Author-level analytic companion, not a new complete original.** The affirmative answer to Helfgott's 2020 question is already implied by the Petrov–Helfgott January 2021 leaf-selection exchange (see §1). The sharp fixed-tree conversion and general asymptotic transfer below are distinct quantitative findings; independent review and broader priority remain pending.

## 1. Statement and historical evidence

Let G=(V,E), H=(V,E') be finite simple undirected graphs on n vertices, with E contained in E', G connected, minimum degree of G at least two, and minimum degree of H at least four. For S ⊂ V define ∂_G S={v∈V−S : v has a neighbor in S in G}. H. A. Helfgott [MO 370527, 31 August 2020](https://mathoverflow.net/questions/370527/connected-set-of-vertices-having-large-boundary-in-a-subset) asks for an absolute positive ε such that some H[S] is connected and |∂_G S|≥εn. Source statement inspected directly on 6 December 2026. The cached question body shows zero answers, whereas a newer indexed tag page reports four; the current answer bodies could not be retrieved, so their contents are unknown. [Left to Solve](https://lefttosolve.com/p/mo-370527) still labels it open, but that is not authoritative.

Crucial priority evidence: in [MO 381364, answer 381370 and comments, 16 January 2021](https://mathoverflow.net/questions/381364/sets-with-large-boundary-in-a-circle-with-hoops/381370), Petrov proposes choosing all nonleaves of a many-leaf spanning tree and independently choosing each leaf with probability 1/2; Helfgott explicitly notes the 3/8 lower probability for an omitted leaf having at least one of its two original-graph neighbors selected. That argument applies verbatim to MO 370527. The classical Kleitman–West bound below gives a linear number of leaves. Thus the original existential answer is **prior-implied**, even if the answer is not indexed on its own thread. No verified-count increment is sought.

A deterministic elementary version: take a spanning tree T of H and a spanning tree Q of G. Bipartition Q, let L be the leaves of T, and omit the larger of the two intersections of L with the color classes of Q. The remaining set includes the nonleaf core of T, so it is connected in H. Every omitted leaf has a Q-neighbor in the opposite color class, hence in the remaining set. This yields at least ceil(|L|/2) boundary vertices, needing only connectivity of G.

## 2. Sharp transfer from the asymptotic ordinary-domination constant

For integer d≥1 define a_d as the limsup, as N→∞, of the maximum of γ(F)/N over connected simple N-vertex graphs F of minimum degree at least d. Here γ is the ordinary domination number. The maximum exists for N≥d+1.

**Theorem.** Suppose G is connected of minimum degree at least d, H is a supergraph on the same vertex set, and T is any spanning tree of H on at least three vertices. Write L for its leaves and I=V−L for its nonleaf core. There exists A⊂L such that S=I∪A is connected in H, dominates G, and

    |A| ≤ a_d |L|,    |∂_G S| = |L|−|A| ≥ (1−a_d)|L|.

The factor 1−a_d is best possible uniformly over fixed T (asymptotically). More generally the existence proof applies whenever I is nonempty, H[I] is connected, and each v∈L=V−I has an H-neighbor in I.

**Proof.** I is nonempty, its induced subtree is connected (the unique tree path between internal vertices cannot have a leaf in its interior), and each leaf of T is adjacent to I because T has at least three vertices. Thus adding any subset of L preserves H-connectivity. It remains to dominate G using as few added vertices as possible.

Let l=|L|; the l=0 case is immediate. Mark v∈L exactly when it has a G-neighbor in I. Every component of G[L] contains a marked vertex: a G-path from it to I has a first edge leaving L, whose preceding vertex lies in that component. Unmarked vertices have all their at least d G-neighbors in L.

Let k be the minimum number of vertices A of L such that every vertex of L is marked, lies in A, or has a G-neighbor in A. Such A is precisely a relative dominating extension of I. For each integer t≥1, construct F_t from t disjoint copies of G[L] and one clique R of size d+1, joining every marked vertex of each copy to every vertex of R. F_t is simple and connected, and has minimum degree at least d: root vertices have d clique neighbors, marked vertices have d+1 root neighbors, and unmarked vertices retain their at least d distinct neighbors. Its order is tl+d+1.

For any dominating set D of F_t, the portion D_j in the jth copy has size at least k. Indeed unmarked vertices of that copy have no edges to the root or other copies; if not in D_j they must have a neighbor in D_j. Marked vertices need no additional coverage for the relative problem. Hence tk≤γ(F_t). Divide by t, take limsup as t→∞, and use the definition of a_d to conclude k≤a_d l. Select an optimal relative extension A. Every v outside S has a G-neighbor inside S, so |∂_G S|=l−k.

For sharpness of the uniform fixed-core factor, choose connected minimum-degree-d graphs F_j with order l_j→∞ and γ(F_j)/l_j→a_d. Take I as a clique of d+1 vertices (use a clique of size max(d+1,2) if necessary), take L as V(F_j), and connect one designated vertex of L to one vertex of I by a single bridge to form G. Take H complete and a tree T whose nonleaf set is exactly I, using a path on I with its two endpoints each receiving at least one leaf (possible for l_j≥2). Relative domination of L with I already selected requires at least γ(F_j)−1 selected leaves, because adding the one bridge endpoint on the L side produces an ordinary dominating set of F_j. Thus the maximum boundary among G-dominating extensions of this fixed core is at most l_j−γ(F_j)+1; the asymptotic factor cannot exceed 1−a_d. This sharpness is for G-dominating extensions of a fixed core, not for the unrestricted optimum over all connected S or all choices of T. ∎

## 3. Exact factor for d=2, with no asymptotic or small-order exception

McCuaig and Shepherd, *Domination in graphs with minimum degree two*, J. Graph Theory 13 (1989), 749–762, [DOI](https://doi.org/10.1002/jgt.3190130610), prove γ(F)≤2N/5 for connected simple minimum-degree-two graphs of order N≥8. (All seven exceptional graphs have order at most seven; see the theorem in [this later restatement](https://www.sciencedirect.com/science/article/pii/S0012365X2400253X).) Thus a_2≤2/5. For the finite transfer one can use exactly eight copies and a root K3. If l≥1 then N=8l+3≥11; 8k≤γ(F_8)≤2(8l+3)/5. Since 5k and 2l are integers, 40k≤16l+6 implies 5k≤2l. No exceptional order is needed.

The factor 3/5 is attained even for unrestricted boundary size with a fixed core. Let I be a triangle, attach t disjoint 5-cycles to one vertex of I, each by a single bridge to vertex 0 of that cycle. G is connected with minimum degree two. Take H complete and choose T with nonleaf set I by attaching the 5t leaves to the path on I, with at least one leaf at each end. In each cycle, if S∩C is empty the boundary contribution is one. If it has exactly one vertex, at most its two cycle neighbors and vertex 0 contribute, hence at most three. If it has at least two vertices, at most three vertices remain outside S. Choosing cycle vertices 1 and 3 gives relative domination of the cycle, so three is attainable per cycle. Therefore max_{S⊃I}|∂_G S|=3t=(3/5)|L|. In particular a_2=2/5: applying the upper-transfer theorem to this family forces a_2≥2/5 (or use the standard ordinary-domination extremal families).

## 4. Quantitative original-graph boundary and a global upper construction

Kleitman and West, *Spanning Trees with Many Leaves*, SIAM J. Discrete Math. 4 (1991), 99–106, [DOI](https://doi.org/10.1137/0404010), give a spanning tree with l≥(2n+8)/5 when H is connected and has minimum degree ≥4. H is connected because it contains connected G. By §3 there is a connected, G-dominating S with

    |∂_G S| ≥ ceil(3 ceil((2n+8)/5)/5) ≥ ceil((6n+24)/25).

This strengthens the prior-implied positive constant. When H has minimum degree ≥3, the same method gives ≥ceil(3 ceil(n/4+2)/5). When G has minimum degree ≥3, Reed's 3N/8 ordinary-domination theorem gives a_d≤3/8 for d≥3, so at least 5/8 of every fixed leaf set can be retained; for H of min degree four this gives ≥ceil(5 ceil((2n+8)/5)/8).

The optimal global linear coefficient in the original hypotheses lies between 6/25 and 2/5. For the upper endpoint, adapt the classical Kleitman–West cyclic construction. Take m≥3 disjoint K5 blocks, delete one port edge x_i y_i in each, and add ring edges x_i y_{i+1} (indices mod m). H is 4-regular and has a Hamilton cycle G formed by traversing all five vertices from y_i to x_i in each block and using the ring edges. Thus G is connected of degree two.

Any H spanning tree must use at least m−1 ring edges, because deletion of any two disconnects H. If it uses m−1, each block is connected internally in the tree. Each of the m−2 blocks with both ring incidences has both ports and an internal vertex on their path as nonleaves. Each end block has at least two nonleaves (its one ring port and a nonport on the path to the other port). Hence at least 3m−2 internal vertices. If the tree uses m ring edges, its internal forest has m+1 components, exactly one block split into two components; all other blocks have at least three nonleaves. Each component of the split block must contain a port, and at least one component has ≥2 vertices, so at least one port is a nonleaf. Again there are at least 3m−2 nonleaves. No H spanning tree has more than 2m+2 leaves.

For every nonempty H-connected S, extend a tree on H[S] by adjoining each vertex in ∂_H S as a new leaf with one edge into S. The resulting tree has at least |∂_H S| leaves if |S|≥2, and also if |S|=1 and |∂_H S|≥2. If |S|=1 with smaller boundary the desired bound is trivial. Extend this tree to a spanning tree of H by adding one adjacent vertex at a time; each such operation preserves or increases its number of leaves. Hence |∂_G S|≤|∂_H S|≤2m+2, and n=5m. This establishes the upper coefficient 2/5 but does not show either endpoint is optimal.

## 5. Formal scope and next obligation

[Boundary38.lean](../sims/Boundary38.lean) checks connectivity preservation abstractly, the exact 8-copy integer implication and transfer arithmetic, and the rooted pentagon optimum by kernel decide. It does NOT formalize the spanning-tree or ordinary-domination literature theorems, the graph replication construction, or global optimality. Local Lean 4.36.0-rc2 PASS; standard axioms only. No external novelty claim beyond the cited bounded searches. Next research: determine the optimal global coefficient; fixed-tree sharpness does not rule out a better choice of tree. In particular seek a spanning-tree growth argument that counts leaf edges from G directly, or an extremal pair (G,H) below the ordinary max-leaf upper coefficient.
