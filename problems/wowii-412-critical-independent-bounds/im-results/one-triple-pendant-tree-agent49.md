# Pendant-tree extension for one triple exterior vertex

Agent49, 2026-12-06. An extension of [the all-rank paired-core obstruction](paired-core-all-ranks-agent49.md) and [the spanning paired-core result](hyperedge-core-obstruction-agent49.md). Small exact parity certificate, arbitrary-length proof; independent review and external priority pending.

## Statement

Let G be a finite connected simple graph of minimum degree two and maximum degree at most three, with a unique maximum independent set C. Its exterior B consists of B2 and B3 vertices, having respectively two and three core neighbors. Suppose |B3|=1, and the auxiliary multigraph H on C formed by the B2 edges is connected (it need NOT have minimum degree two). Write delta=|B|-nu(C,B), where nu(C,B) counts only crossing matching edges. If delta>=3 then

    gamma_t(G) <= |C|+delta-1.

In particular, at deficiency >=3 a full-coefficient witness with one triple exterior vertex must have a disconnected auxiliary multigraph. This includes connected auxiliary graphs with degree-one core vertices and arbitrarily long or branching pendant trees, a case not covered by the spanning paired-core theorem.

## 1. Reduction to a rank-three-or-higher 2-core

Write w for the unique B3 vertex. Every H vertex has degree >=1, since its degree in G is >=2 and there is only one possible triple neighbor. Every H leaf is adjacent to w; thus there are at most three H leaves.

If H were a tree, its |C|-1 edge vertices could be matched to all core vertices except any prescribed root (match each nonroot to its parent edge). Match w to one of its terminals as root. This saturates C and gives delta=0. Otherwise H is connected with a cycle, so an incidence matching saturates C: match each vertex on a chosen simple cycle to its next cycle edge, and every remaining vertex to its parent edge in a forest rooted at that cycle. Hence

    delta = (|E(H)|+1)-|C| = rank(H).

In particular delta>=3 implies that the connected 2-core H0 has rank >=3. Removing H's pendant trees does not change rank. Its paired subdivision G0 uses all internal B2 pairs of H0; each simple cycle of H0 contains a complete pair by strict Hall for independent exterior subsets of G. By the all-rank theorem,

    gamma_t(G0) <= |E(H0)|-1.

The remaining graph H is H0 with rooted trees T_i attached, each sharing only its root with H0. The root has degree one in T_i, because its degree in H0 is at least two and its degree in H is at most three. Nonroot leaves of T_i are precisely the leaves of H on that branch, hence are w terminals. Different T_i have distinct roots. There are at most three nonroot leaves in total. Extra B2-B2 pairs, and extra w-to-core adjacencies not at these leaves, can be ignored in a constructive upper bound. If no trees remain, simply add one core neighbor of w to dominate it, costing at most one.

## 2. A rooted-forest extension lemma

Given any such forest of subcubic rooted trees with at least one nonroot leaf and at most three in total, attach one exterior vertex w to all nonroot leaves. Assume every tree root is already dominated externally. There is a set of at most

    1 + sum_i |E(T_i)|

selected vertices (counting any selected roots as new selections, even if some are already selected) dominating all tree vertices and edge-subdivision vertices except the exempt roots, and dominating w. Here tree edges are each subdivided once; adjacency from w to nonroot leaves is retained.

For T with m edges and root r, define X_t as the minimum size of a vertex cover of T, with t=0 imposing no constraint and t=1 requiring at least one nonroot leaf in the cover. Define Y_0 as minimum number of edges covering all vertices except possibly r, and Y_1 as minimum number covering all vertices except possibly r and all nonroot leaves. Set A(w,t)=X_t+Y_w-m, for w,t in {0,1}. If w is selected, all nonroot leaves are externally dominated; otherwise their domination must be internal. Vertex cover X dominates every edge-subdivision vertex; edge cover Y dominates every nonexempt core vertex. Choosing at least one terminal in at least one tree dominates w whether or not w is selected. Hence it suffices to establish

    min over w in {0,1}, j in {1,...,p} of
       w + sum_i A_i(w, 1_{i=j}) <= 1.

The table A is invariant under replacing any tree edge by a path of length three. Indeed X_t increases by exactly one: extend an old vertex cover by one internal vertex, since at least one old endpoint is selected; conversely remove the two new vertices, and if both old endpoints were omitted, add one of them (both new vertices must then have been selected). This never removes an old selected terminal, so preserves the positive selection constraint. For Y_w, extend an old cover by choosing the middle edge if the old edge is not selected, or the two end edges if selected. Conversely the selected edges on the path must dominate both new interior vertices. If only the middle edge is selected, remove it; otherwise replace all selected path edges by the old edge, decreasing cost by at least one and preserving coverage of every previously covered old vertex. Thus Y_w also increases by one, while m increases by two. All exemptions and leaf constraints survive.

Suppress the degree-two vertices of T. With one nonroot leaf the only kernel is a single edge; with two the kernel is the three-edge star; with three the kernel is two degree-three vertices joined by an edge, with two leaves at each. These follow from the tree degree-sum identity (number of degree-three vertices = number of leaves minus two); the root can be taken as any equivalent leaf. All paths reduce to length one or two according to parity. There are 2+8+32=42 cases, containing 2,5,9 distinct tables respectively.

The exact [standard-library checker](../sims/one_triple_pendant_tree_agent49.py) enumerates all vertex covers and partial edge covers on each parity representative, then the Cartesian products of the distinct tables for all partitions of at most three nonroot leaves. Its output:

    tree parity cases: 42
    distinct tables: {1: 2, 2: 5, 3: 9}
    forest table combinations: 38
    maximum best extension excess: 1
    PASS

Every count is an exhaustive integer subset calculation; the parity argument makes this an arbitrary-length proof. No sampling premise is used.

## 3. Combine

Start with the TDS of G0 of cost at most |E(H0)|-1, and add the forest extension, of cost at most 1+sum_i |E(T_i)|. Since all omitted root domination is supplied by the initial set, the union dominates every vertex of G. Ignoring extra adjacencies only strengthened the local obligations. Therefore

    gamma_t(G) <= |E(H0)|-1 + 1 + sum_i |E(T_i)|
               = |E(H)| = |C|+delta-1.

This settles the stated subclass. Deficiency two with pendant trees remains open in this analysis: its 2-core can be a sharp rank-two component, so the one-unit saving must come from the attachment itself. The case with multiple triple vertices, or disconnected H with low-degree vertices, also remains open.
