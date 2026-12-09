# Four-label incidence graphs refute DOM-boundedness at clique-width four

Agent10, 3 December 2026. Complete author candidate for the universal assertion in Chuet–Djelloul–La–Pirot–Zaredehabadi, Problem 2, arXiv:2606.02030v1, §8.2. Independent A/B and final priority pending.

## Statement and source

The original question ([arXiv HTML §8.2](https://arxiv.org/html/2606.02030v1#S8.SS2)) asks whether graphs of clique-width at most a fixed integer t>=3 are DOM-bounded, highlighting distance-hereditary graphs as a first case. Here DOM is the largest number of colors such that every closed neighborhood sees all colors, and TDOM uses open neighborhoods. We prove that **for each integer d>=2 there is a connected bipartite graph G_d with delta(G_d)=d, cwd(G_d)<=4, TDOM(G_d)=1, and DOM(G_d)=3.** Thus the universal bounded-clique-width assertion is false, and the answer is negative for every t>=4. This does not settle the t=3 or distance-hereditary cases separately.

## 1. The underlying hypergraph (prior construction)

Let T be the full rooted d-ary tree with d levels, including the root and leaves. Its vertices are the resource set V. Define a d-uniform hypergraph H with two kinds of edges: the d children of every nonleaf, and the d vertices of every root-to-leaf path.

This is the classical Pach–Tardos–Tóth non-property-B tree hypergraph construction, not a new hypergraph. See J. Pach, G. Tardos and G. Tóth, *Indecomposable coverings*, Canadian Mathematical Bulletin 52 (2009), 451–463, DOI [10.4153/CMB-2009-048-x](https://doi.org/10.4153/CMB-2009-048-x), and its earlier proceedings version; also B. Bollobás, D. Pritchard, T. Rothvoß and A. Scott, *Cover-decomposition and polychromatic numbers*, SIAM J. Discrete Math. 27 (2013), 240–256, [arXiv:1009.6144](https://arxiv.org/abs/1009.6144), §4. The following elementary argument suffices, without invoking any prior theorem.

For every 2-coloring of V there is a monochromatic hyperedge. Indeed, if some sibling set is monochromatic we are done. Otherwise each sibling set contains both colors. Starting at the root, recursively choose a child with the root's color, ending at a leaf. The resulting root-to-leaf path is monochromatic.

## 2. Graph and minimum degree

Form a simple bipartite incidence graph with resources V on one side and d distinct row vertices for each hyperedge on the other. Each row is adjacent precisely to the resources in its hyperedge. Repeated rows are false twins, not parallel edges. Every row has degree d, and each resource lies on a root-to-leaf path and hence has at least d neighboring rows. Thus the minimum degree is exactly d. Each resource is connected to the root through a path-row, and every row has a resource neighbor; the graph is connected.

## 3. Explicit four-label clique-width expression

Clique-width uses labeled vertex creation, disjoint union, complete edge insertion between two distinct labels, and global relabeling. At each subtree rooted at v construct a labeled graph with the following invariant:

* label 1: the resource v alone;
* label 2: all d copies of each path-row for leaves in the subtree, whose neighbors so far are exactly their resource path from v to their leaf;
* label 3: every other vertex, permanently inert;
* label 4: empty.

All sibling-rows wholly within the subtree already have precisely their intended edges. At a leaf, create v with label 1 and d path-rows with label 2, then join labels 1 and 2. This has the invariant.

At a nonleaf v take the disjoint union of the expressions of its d child subtrees. Exactly the d child roots have label 1, all path-rows have label 2, and all other vertices have label 3. Add d new vertices with label 4 and join 1 to 4, creating the sibling-rows for v's child set. Relabel 1 to 3 and 4 to 3. Now introduce v with label 1 and join 1 to 2. Only the newly introduced v receives these path-row edges. No join involves label 3, so no additional edge is introduced. The invariant holds. Induction at the full root yields precisely G_d and uses only four labels.

In particular the unbounded degree here is compatible with bounded clique-width; this is not an assertion about bounded treewidth or linear clique-width.

## 4. Domatic upper bounds

Any total-domatic 2-coloring, restricted to resources V, would make every hyperedge see both colors, contrary to §1. A coloring with more than two total-domatic colors can be coarsened to two. Since there are no isolates, TDOM(G_d)=1.

If a closed-neighborhood 4-coloring existed, every row would see at least three different colors among its resource neighbors: its own color can supply at most one. Merging colors 1,2 into red and 3,4 into blue would give a 2-coloring of resources in which each hyperedge sees both colors, again a contradiction. Any closed-neighborhood coloring with more than four colors can be coarsened to four. Consequently DOM(G_d)<=3. Equivalently, one can use the general DOM<=2 TDOM+1 inequality in the source.

## 5. Exact domatic number three

Color the resources with three colors as follows. Give the root color 0, and for each nonleaf distribute the two colors different from its own among its d children so that both occur. Each sibling set sees exactly two colors, and every path sees at least two colors since d>=2 and successive vertices differ. For a hyperedge seeing exactly two colors, color every one of its row copies with the missing color. For a hyperedge seeing all three, distribute all three colors among its d copies; this case requires at least three vertices in the hyperedge and therefore d>=3.

Every row now sees all three colors in its closed neighborhood. For a nonroot resource v, its sibling-rows all have its parent's color. If any root-to-leaf path through v sees all three colors, v also has incident path-rows of all three colors. If no such path exists, each path through v contains exactly two colors including v's and its parent's, so its path-rows have the third color. In either case v sees all three in its closed neighborhood. For the root and d>=3, a root-child-grandchild sequence can use all three colors (choose a grandchild with the third), and can be extended to a leaf, so its path-rows suffice. For d=2 the two root-to-leaf paths use the root color and two distinct child colors, and their path-rows supply the two other colors. Thus DOM(G_d)>=3, completing the exact statement.

## 6. Scope, evidence, and novelty

For any putative unbounded binding function f(delta), this sequence gives f(d)<=3 for every integer d>=2 in the class cwd<=4, a contradiction. It answers the universal Problem 2 negatively, and every fixed t>=4 separately; t=3 remains open here. The exact question and DOM-boundedness definitions were read directly in arXiv:2606.02030v1. Scoped searches for clique-width/domatically bounded graphs, bounded clique-width domatic number and the source title found the original question but no prior application of this hypergraph to refute it. The prior PTT hypergraph is explicitly credited; the novel candidate is the fixed four-label incidence realization and its implication (with exact ordinary domatic number). A wider priority assessment, especially any earlier bounded-clique-width hypergraph incidence results, remains required.

The analytic proof covers every integer d>=2; the [diagnostic](../sims/tree_incidence.py) additionally constructs the literal label-expression graph, independently generates target incidences, checks edge equality, minimum degree, connectivity and the closed-neighborhood 3-coloring for d=2,...,6, and checks all 2-colorings of resources at d=2. Observed (d, vertices, edges, rows): (2,9,12,6), (3,52,117,39), (4,425,1360,340), (5,4686,19525,3905), (6,65317,335916,55986), all PASS. The finite diagnostics are not used in the proof. No Lean certificate claimed. Persistent independent A/B and final priority pending; no verified increment. 
