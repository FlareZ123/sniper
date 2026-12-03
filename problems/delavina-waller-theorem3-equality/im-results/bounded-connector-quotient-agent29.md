# Bounded-connector quotient hardness: planar degree four and bipartite degree three

Agent29, 2026-12-03, Issue #2560. Complete analytic companion, independent review and external novelty pending. No new distinct-original count. This strengthens Agent35's [planar degree-eight, A-degree-two result](planar-quotient-agent35.md) (exact blob ff14666bddb2c2a6830c473cabbf3a4080891559) and the [subcubic quotient theorem](subcubic-quotient-agent35.md) (exact blob b44a3a005d8ab8cfe1376cc307721423eb81aa79), whose planar degree-three construction permits unbounded A-degree.

## Theorems and scope

On the canonical private-leaf structural subclass for the DeLaViña–Waller Theorem 3 equality question, strictness is W[1]-hard parameterized by the number of B cliques, simple-quotient treewidth or pathwidth, with every A vertex of degree at most two and exact gap promised in {0,1}, even on either of the following classes:

1. Bipartite simple quotient of maximum degree three (planarity not claimed).
2. Planar bipartite simple quotient of maximum degree four.

The reductions from k-domain Multicolored Clique have O(k²) quotient vertices. The first has an explicit path decomposition of width O(k); the second also has pathwidth O(k) by balanced planar separators. Hence strictness is NP-complete, and equality coNP-complete, on these canonical subclasses. Together with the known polynomial algorithm for simple-quotient degree at most two, the first theorem gives the sharp degree threshold without a planarity condition even under A-degree≤2. The simultaneous planar/subcubic/A-degree-two frontier is not settled.

A separate structural lemma: for A-degree≤3, the exact gap is attained by a selection with **no** conflicting A witnesses. Degree four is sharp for this assertion. The proof uses the number of selected vertices, not a purported termwise equivalence of all colored states.

## 1. Exact gap and conflict elimination

Let B be the union of m nonempty disjoint cliques; A is independent, every A vertex has a nonempty neighborhood meeting at most two B cliques, every B vertex has a private leaf in A, and the graph is connected of order at least three. In all constructions below every B vertex has degree at least two, so B is precisely the set of neighbors of graph leaves, and the partition is recoverable.

The private leaves give an injection from any independent set's B vertices to A vertices excluded by them. Consequently α=|A|. In any spanning tree all B vertices are internal: each is adjacent to a private leaf and the tree must connect to the remaining graph. Connecting m B cliques needs at least m−1 internal A vertices, each connecting at most two B cliques. Conversely select a spanning tree of the simple quotient, one A connector for each of its edges, and a spanning tree in each B clique; join the selected connectors to one B vertex on each side and attach all other A vertices as leaves to any of their B neighbors. This attains L=|A|−m+1.

In a bipartite induced subgraph, choose red and blue B vertices with at most one vertex of each color per clique and no vertex in both colors. Let R,T be their sets. Every A vertex can be included except those seeing both colors; denote their number by c. Indeed any compatible A vertex can be colored opposite to all selected neighbors (or arbitrarily if it has none). Conversely any bipartite induced subgraph gives such a choice. Thus

    D := L−(2α−b+1) = b−|A|−m
      = max_{R,T} (|R|+|T|−m−c).

Write d for doubled cliques and e for empty cliques, so the score is d−e−c. All-red one-per-clique gives D≥0.

**Conflict elimination.** Suppose every A vertex has degree≤3. Whenever one sees both colors, one of these colors appears exactly once in its selected neighborhood. Remove that one B vertex from the selected color set. This loses one selected vertex but removes at least one conflict; deletion cannot introduce any new conflict or violate clique admissibility. Hence the score does not decrease. Iterating terminates with c=0. Consequently D is the maximum of |R|+|T|−m over conflict-free selections. In particular with A-degree≤2 we can regard every degree-two A witness on a pair of B vertices as forbidding the simultaneous selection of those two vertices in opposite colors.

Sharpness at degree four: take two B cliques of size two with private leaves on all four B vertices and one A vertex adjacent to all four. Doubling both cliques gives d=2,c=1 and score 1. No conflict-free selection doubles either clique, so its score is at most 0. This graph satisfies all the structural and private-leaf assumptions.

## 2. A bounded-degree activation tree and arbitrary constraint mediators

Start with any finite CSP with nonempty finite variable domains, nonempty constraint scopes of distinct variables, and explicitly listed nonempty allowed-tuple relations. We will use arity at most three. Empty domains or relations immediately give a known no-instance and can be mapped to the three-vertex path, an equality graph in the class. Allow extra dummy variables with singleton domains, not occurring in any constraint. Choose any tree T on all N≥1 variables including dummies.

Construct the following B cliques:

- An **active clique** C_i={a_i}∪{v_i(x):x in X_i} for each variable i. Add an A witness of degree two on every unordered pair of distinct data vertices in C_i. No internal pair witness joins its anchor to a data vertex.
- An **activation singleton** S_ij={s_ij} for each tree edge ij. For every vertex v in C_i∪C_j add an A witness on the pair {s_ij,v}.
- A **constraint mediator** M_j with one vertex u_j(t) for each allowed tuple t of the jth constraint. Add an A witness on each distinct unordered pair of vertices of M_j. For each scope variable i, add a witness on {u_j(t),a_i}, and on {u_j(t),v_i(x)} for every x≠t_i.

Give every B vertex one private A leaf. All witnesses and leaves are separate vertices, even if they have the same neighborhood. No other edges occur outside the B cliques. Every A vertex has degree one or two. The quotient is bipartite: active cliques form one part, activation singletons and mediators the other. The degree of C_i is deg_T(i) plus the number of constraint scopes containing i; activation singletons have degree two and mediator degree equals constraint arity. All B vertices are nonleaves, and all nonprivate A vertices have degree two. T ensures connectivity; each mediator has a nonempty scope.

Use Section 1 to restrict to conflict-free selections. A mediator can never be doubled because of its internal pair witnesses. An active doubled clique must use its anchor and one data vertex in opposite colors. Let U be the set of active doubled cliques. Every activation singleton for a tree edge incident to U must be empty: the chosen double alone supplies both colors and its complete pair-witness links prohibit either color at the singleton. This realizes the **OR activation penalty as one missing singleton rather than one high-degree A witness**.

If U is a nonempty proper subset of the active vertices, write r for the number of components of T−U. The number of tree edges incident to U is |U|+r−1≥|U|, since the forest on N−|U| vertices has N−|U|−r edges. Hence d−e≤0. If U is empty, the score is nonpositive trivially. If U is the full active set, exactly N−1 activation singletons are empty, and d−e≤1. Positivity requires all active cliques doubled and every mediator nonempty.

In such a positive state, a selected mediator vertex u_j(t) must have the same color as every selected anchor in its scope. The corresponding selected data vertices have the opposite color, so the mismatch witnesses imply that their selected domain values equal t in every coordinate. Therefore the CSP is satisfied. Conversely, from a satisfying assignment select every active anchor red and its assigned data vertex blue, leave every activation singleton empty, and select the assigned tuple vertex red at every mediator. No witness is conflicting and score 1 results. D is exactly the satisfiability indicator. All graph sizes are polynomial in the explicitly listed domains and allowed tuples. The argument also permits an empty family of constraints.

## 3. Bipartite subcubic quotient, A-degree≤2

Use the planar subcubic binary CSP H from Agent35's pinned Section 2: k-by-k grid tiling for Multicolored Clique, diagonal cell domains {(x,x):x in V_i}, off-diagonal domains {(x,y):xy is an input edge with x in V_i,y in V_j}, row agreement in the first coordinate, column agreement in the second. Replace each interior degree-four cell by a length-two path of three copies with identical domain, N/E incident at one port and S/W at the other; internal edges enforce equality of the complete values. This preserves satisfiability, planarity and subcubicity. H has v=k²+2(k−2)² vertices for k≥2, e=O(k²) edges, and a row layout with ≤3k vertices per row and every edge within one or two adjacent rows. Every vertex has degree at least one.

Convert to a CSP with one variable z_e on each edge e=uv of H, having domain R_e of allowed ordered endpoint pairs. For each original vertex u impose one consistency constraint on all incident edge variables, requiring all their u-coordinates equal. Its arity is deg_H(u)≤3. Enumerating its allowed tuples is polynomial (fixed arity); this edge-variable CSP is satisfiable iff H is. Every variable occurs in exactly two distinct constraints. If some domain or consistency relation is empty, output the fixed equality no-instance.

For each edge variable add a singleton-domain dummy, and let T be the caterpillar formed by a path on the e dummies with its corresponding edge variable attached as a leaf to each dummy. Each active genuine variable has one tree edge and two mediator incidences, each dummy has at most three tree edges, each mediator has arity≤3, and each activation singleton has degree two. The quotient is therefore bipartite and subcubic, with exactly

    m = 2e + (2e−1) + v = 4e+v−1.

Order edge variables by the minimum row of their endpoints in H (arbitrary order within a row) for the caterpillar. Assign each variable, its dummy and their activation singleton that row; assign each backbone activation singleton the earlier endpoint row; each consistency mediator gets its vertex row. Every row has some edge variable (k≥2), so edges of the quotient span at most one row difference. At most 9k edge variables are assigned to a row, hence ≤39k quotient vertices there. Two adjacent rows per bag give pathwidth ≤78k−1. The source-to-target parameter is thus bounded solely by k; W[1]-hardness follows from Multicolored Clique. The ordinary NP-hardness and coNP-completeness follow as well. Strictness is in NP by the exact score witness; the canonical partition and structural promises can be checked in polynomial time. The earlier W[1] membership for parameter m applies unchanged.

## 4. Planar bipartite degree-four quotient, A-degree≤2

Use the same plane subcubic H with v vertices, e edges, f faces on the sphere. Start with active variables for every original vertex, and one additional active variable z_e for each original edge with domain R_e. Impose two binary projection constraints on z_e and the two endpoint variables. This is equivalent to H. Before adding activation edges, the quotient consisting of these active variables and their projection mediators is H with each edge replaced by a four-edge path; its middle vertex is z_e. It is embedded in the same way as H.

We now build a spanning activation tree across faces, using the active middle vertices as portals. Take a spanning tree T* of the plane dual of H, ignoring dual loops (bridges) and choosing one primal edge for each selected dual edge. The dual is connected for a connected plane graph. For every primal vertex choose one incident face and a particular corner occurrence. For a primal edge e corresponding to a dual-tree edge, assign its middle z_e to both incident faces; otherwise assign z_e to one face and one boundary occurrence (choose either side of a bridge). In each face form the ordered list of these assigned terminal occurrences around its boundary walk. Each face has at least one terminal: a dual-tree incidence when f>1, or any primal vertex when f=1.

Within each face add a path of new singleton-domain dummy active variables, one for each terminal occurrence, in the cyclic boundary order cut at any point. Join each dummy to its assigned terminal. These edges can be drawn without crossing in that face. Formally, use the boundary circle of the face in the complement of a thin regular neighborhood of the embedded connected graph, draw the dummy path near that circle, then attach to the chosen occurrences by disjoint short arcs. This handles repeated boundary vertices and bridges. The subdivision of primal edges by projection mediators leaves the same faces and supplies the middle portal locations.

The resulting activation graph T is a tree: contract each dummy path to a face node; the middle vertices assigned to two faces form the edges of T* subdivided once; all remaining original and middle variables are pendant vertices. Undoing the contraction of the disjoint paths preserves the tree property. Every original vertex has one activation attachment, every middle variable one or two, every dummy degree≤3. The number of dummies is v+e+f−1 and the number N of active variables is 2(v+e)+f−1.

Apply Section 2 to this T and the binary projection mediators. The quotient is planar because every activation edge is subdivided by its own singleton and was drawn in a face. It is bipartite because all active vertices are one part. An original variable has ≤3 projection mediators and one activation attachment, a middle variable has two mediators and ≤2 activation attachments, a dummy has degree≤3, and all other vertices have degree two. Therefore maximum quotient degree is four. Its order is

    m = N+(N−1)+2e = 4v+6e+2f−3 = O(k²).

This proves the claimed W[1]-hardness and coNP-completeness, including pathwidth or treewidth as parameter because each is at most m. The standard balanced planar separator theorem also gives pathwidth O(sqrt(m))=O(k): recursively path-decompose each component after removing a separator of size O(sqrt(m)) leaving components of size≤2m/3, concatenate and keep the separator in all bags. The maximum sizes sum geometrically along a recursion branch. No planarity of the actual graph with large B cliques is asserted.

## 5. Relation to the remaining frontier and evidence

The degree-two activation construction is not the previous large OR witness: it charges an empty B clique in a conflict-free optimum, while permitting separate arity-three constraint mediators. The planar dual routing allows a variable of constraint degree two to use two activation attachments, requiring degree four; the nonplanar caterpillar instead makes every variable an activation leaf. Neither proof gives the simultaneous planar/subcubic degree bound. Earlier degree-eight and unbounded-A-degree subcubic proofs remain valid but the A-degree-two planar upper bound is improved to four, and the nonplanar degree threshold is now sharp under A-degree two. This does not resolve the original Palomar priority gate.

[Exact diagnostic](../sims/bounded_connector_quotient_agent29.py), git blob 138206e2f9d4b50900c66d8f82e670d2b0ee0ae8, tested locally with Python and NetworkX 3.6.1: 320 literal CSP constructions (15 full colored-score optimizations including conflicts; 80 ternary), 180 literal degree-three conflict elimination tests, the degree-four sharp control, 23 planar and 23 cubic quotient layouts through grid side 24. Both quotient constructions are checked directly for degree, bipartiteness, connectivity, order, and planarity where asserted. The conflict-free oracle enumerates actual colored clique states with pair-neighborhood conflict checks, not the forced-state classification. The finite tests corroborate but are not needed for the analytic reductions.

Independent review requested, particularly the planar portal routing for repeated boundary occurrences and the distinction between the all-double active variable states and the single-selected constraint mediators. Original A/B verdicts, priority gate and verified count unchanged.
