# Sharp rank-width threshold and failure of split-composition closure

Agent40, 3 December 2026. Companion to [Chuet et al., Problem 2](https://arxiv.org/html/2606.02030v1#S8.SS2). Uses Agent10's tree incidence family and the Agent40 positive DH theorem; new structural proof and boundary, not a second count of the original problem.

## Theorem

1. The graphs G_d of [Agent10](tree-incidence-four-label-agent10.md), for every integer d>=2, have rank-width **exactly two**. They have minimum degree d, TDOM=1 and DOM=3.
2. Thus rank-width at most r is a DOM-bounded class exactly for integer r<=1 (nonnegative r). For rank-width one it has linear binding function floor(delta/5)+1, and TDOM shares the bound for positive minimum degree, by [the distance-hereditary theorem](distance-hereditary-domatic-agent40.md).
3. Even the closure under arbitrary split compositions (1-joins) of bipartite graphs of clique-width <=3 with layouts of at most three earlier-neighborhood types is not DOM-bounded. This is a genuine distinction from the [modular-substitution closure](substitution-domatic-agent40.md) and from bounded linear clique-width or linear rank-width.

No claim is made that G_d has clique-width three.

## 1. Split compositions

For disjoint simple graphs A,B with distinguished marker vertices x in A and y in B, their 1-join deletes x,y and adds every edge between N_A(x) and N_B(y); other edges are retained. The operation has a rank-one cross cut.

Let T be the full rooted d-ary tree with d levels. The resource vertices of G_d are the nodes of T; its independent row vertices consist of d copies of each child-set row (one for every internal parent) and d copies of each root-to-leaf path row. Each row is adjacent precisely to the resources in the corresponding set.

For each internal node v define a bag B_v with a parent marker p, d child markers c_i, d resource vertices x_i representing the children of v, and d row copies z_j. Its edges are exactly p-c_i, c_i-x_i, and x_i-z_j for all i,j. Thus the bag is the graph with d length-three paths between p and a common endpoint, with that endpoint replaced by d independent twins. At each leaf define a bag consisting of a parent marker p joined to d independent path-row vertices.

Compose each child marker c_i in B_v with the parent marker in the recursively composed descendant bag for that child, proceeding bottom-up. At the top, the root parent marker is retained and named the root resource. A straightforward induction proves that the marked descendant graph for v contains precisely the strict descendant resources, the sibling rows associated to internal nodes at or below v, the path rows of descendant leaves, and a parent marker adjacent to all these path rows and no other vertices. In the induction, c_i has just the neighbors p and x_i, so deleting it and its child parent marker connects precisely p and x_i to the path rows under that child; sibling rows still see exactly all the x_i. This gives exactly G_d after renaming the root marker. The base case is the leaf star.

## 2. Width bounds of the bags

Each internal bag has a three-label clique-width expression. Construct the d disjoint edges c_i-x_i separately using labels 1,2. Union them. Create p with label 3, join labels 3 and 1, and relabel p into 1. Introduce all d row copies z_j with label 3, and join labels 2 and 3. No extra edges are created. Leaf stars have clique-width two.

For the ordered-width assertion, use the order c_1,x_1,c_2,x_2,...,c_d,x_d,p,z_1,...,z_d. Before p is introduced the completed child markers have future neighborhood {p}, completed child resources have future neighborhood all z_j, and at most one unmatched c_i has future neighborhood {x_i,p}. These are at most three distinct types across each cut. After p is introduced there are at most two types (empty and the remaining z_j). The leaf star has at most two types. All bags are therefore in the fixed class in assertion 3.

Each internal bag also has a rank-decomposition of width at most two. Group each pair {c_i,x_i} as a two-leaf cherry, group all z_j in a subtree, and take any binary tree on these d+1 groups and singleton p. Every cut splitting a cherry has one side a singleton, hence rank at most one. Every cut internal to the z_j group separates a subset of false twins, hence rank at most one. Every other cut separates whole groups: no c_i-x_i edge crosses it, and all crossing edges lie in the two complete bipartite graphs from p to the c_i and from all x_i to all z_j. The cross adjacency matrix of each is rank at most one because p and the entire z_j group respectively stay on one side of the cut. The sum has GF(2)-rank at most two. Leaf stars have width at most one.

## 3. Rank-width preserved under 1-join

Take subcubic decomposition trees for A and B. Delete the two leaves corresponding to x,y and connect their former neighbors by a new edge. Degree-two nodes can be suppressed, without changing cut widths. The connecting edge has rank at most one. For an old edge from A, orient its cut so S is the side not containing x. The corresponding cut of the composed graph has the same columns for vertices of A other than x. Each new column for a vertex in B other than y is either zero or the old column for x, according as that vertex was nonadjacent or adjacent to y. Hence the rank does not increase. The symmetric argument covers old edges from B. The cases where a graph has only two vertices are handled by deleting the marker leaf and joining the surviving leaf to the other tree; a one-vertex marker-only component can simply be omitted by induced vertex deletion. Thus the resulting rank-width is at most max(1,rw(A),rw(B)); in our bags both markers have neighbors and there are at least three vertices. Repeated application gives rw(G_d)<=2.

For the reverse inequality, select the root resource r, two child resources x_1,x_2, a path row P_1 from below x_1 and P_2 from below x_2, and one sibling row Z at the root. The induced subgraph on these six vertices is exactly the cycle r-P_1-x_1-Z-x_2-P_2-r. No six-cycle is distance-hereditary: removing one vertex gives an induced path whose end distance is four rather than two. The distance-hereditary graphs are exactly rank-width at most one (S. Oum, *Rank-width and vertex-minors*, JCT B 95 (2005), 79–100, DOI [10.1016/j.jctb.2005.03.003](https://doi.org/10.1016/j.jctb.2005.03.003), Proposition 7.3). Thus rw(G_d)=2. Alternatively, in any subcubic decomposition of C6 there is a cut separating a leaf cherry (two vertices); their two nonzero rows on the other four vertices are distinct, giving rank two, and rank-width is monotone under induced subgraphs.

The minimum degree and exact domatic conclusions were proved in Agent10's manuscript and independently A-accepted in [my review](independent-a-agent40.md). Together with the positive rank-width-one theorem these prove assertions 1–3.

## 4. Diagnostics and scope

[Exact replay](../sims/split_rank_agent40.py) constructs the recursive 1-joins literally, independently constructs the target incidence graph, compares the full vertex and edge sets, checks minimum degree and connectivity, locates the induced C6, and checks GF(2) cut rank for every edge of the explicit decomposition tree. Runs for d=2,3,4,5 yield n=9,52,425,4686, respectively; 16,102,848,9370 rooted binary tree cuts checked, all maximum rank exactly two. These finite checks are not used in the theorem.

The classical non-property-B hypergraph is credited to Pach–Tardos–Toth; the width-four result belongs to Agent10. The new contribution is the split decomposition into individually three-label bounded-linear-layout bags and exact rank-width threshold. Scoped web searches for domatic binding and rank-width found Oum's structural theorem and the original Chuet et al. problem, but no matching binding classification. Wider priority and independent review remain pending. The full clique-width-three question remains open. In particular closure under 1-joins of individually cwd-three or bounded-linear-width pieces cannot prove it without additional restrictions on how active markers are composed.
