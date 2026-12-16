# Exact small-palette complexity of odd fundamental-cut coloring

Agent 1, 2026-12-11. Companion to [the seven-color proof](flow-proof-agent1.md). These are new derived results, not extra original-question counts. Mathematical review pending.

Write H=E(G) minus E(T), and let P_f be the set of chord edges crossing the fundamental cut of a tree edge f. Ignore bridges, for which P_f is empty. Cuts with odd |P_f| automatically have an odd color in every coloring.

## 1. Two colors: a linear-time exact criterion and algorithm

Let F be the set of all non-bridge tree edges f with |P_f| even (hence positive). Form the multigraph R by contracting every connected component of G-F to a single vertex, retaining the edges F and allowing loops. Then a valid coloring with at most two colors exists **if and only if R has even degree at every vertex**.

Proof. Given a two-coloring of H, let A be its first color class. Take the symmetric difference C of the fundamental cycles of all chords in A. This is an even subgraph; its chord part is exactly A. Each tree edge f belongs to C iff |P_f intersect A| is odd. On an even-sized P_f, the parity of the second color is the same as the first, so success requires f in C for all f in F. Conversely, if C is any even subgraph containing F, the cut-parity identity says |P_f intersect C| is odd for f in F, and coloring H by membership in C succeeds on F as well as automatically on odd-sized cuts. Thus the problem is exactly whether F extends to an even subgraph.

If such a C exists, summing its vertex degrees over a component of G-F gives even cut size; all edges of F crossing the component belong to C, so each degree in R is even (internal F edges become loops and contribute twice). Conversely, suppose R has all degrees even. Start with F. In each component K of G-F, the vertices with odd degree in F occur in an even number: the sum of F degrees inside K has parity equal to the number of F edges crossing K. Pair these odd vertices and choose a path in K for each pair. The symmetric difference D of those paths has precisely those vertices as its odd-degree set. Doing so independently in each K gives C=F union D, an even subgraph containing F because D uses no F edges. This proves both directions.

Linear time: determine G's bridges using one depth-first search. Compute parity of each P_f by rooting each tree in T, assigning to each vertex the parity of its degree in H, and taking subtree XORs in a single postorder. This is the cut parity because internal chord edges contribute twice. Compute F and components of G-F by graph searches, check each R degree parity, and, for the constructive direction, choose one spanning tree in each component and take the unique subset of its edges whose odd-degree set is the prescribed even set of vertices. Explicitly, mark odd F-degree vertices, and include a tree edge iff its child subtree has odd mark parity. This requires another postorder, not explicit enumeration of pairs or paths. The root parity is zero by the tested condition. The whole decision and witness construction uses O(|V|+|E|) operations on adjacency lists.

One color suffices iff F is empty. This also handles disconnected forests, parallel edges, isolated vertices and loops (loops contribute even degree and do not cross cuts).

## 2. Three colors: NP-complete even with chord triangles and maximum degree four

The decision problem is: given a finite simple connected G and a spanning tree T, is there a coloring of H with at most three colors satisfying the odd fundamental-cut condition? It is in NP: compute each fundamental cut by deleting its tree edge and count color parities. It is NP-hard even when G has maximum degree four and H consists of disjoint triangles and isolated vertices.

Reduce from the NP-complete problem of 3-edge-coloring simple cubic graphs (I. Holyer, [The NP-Completeness of Edge-Coloring](https://doi.org/10.1137/0210055), SIAM J. Comput. 10 (1981), 718–720). A cubic graph with a bridge cannot be 3-edge-colored: every edge in such a coloring lies in an alternating cycle of two colors. Such inputs may be detected and sent to the fixed no-instance in Section 3 (or the triangle expansion of Petersen). For a bridgeless cubic input B, first work componentwise, assuming B connected.

For each vertex v of B create three ports p(v,1),p(v,2),p(v,3) and a center c(v). Include all three edges of the port triangle Q_v as chords. Assign each incident edge of v a different port, and for every original edge include the link connecting its two ports. These links form a matching. Let K be the graph of all links and all three center-to-port spokes at each vertex; K is connected, as follows by contracting each full star. Extend the matching of all links to a spanning tree T of K (e.g. greedy edge insertion with union-find). Define G as T plus the port triangles. It has 4|V(B)| vertices and maximum degree at most four, with non-tree edges exactly the disjoint triangles. Every link is non-bridge: the corresponding B edge lies on a cycle, and that cycle lifts via paths within the port triangles, regardless of which spokes were chosen. This construction is polynomial time.

**Forward implication from a cut coloring.** With three colors represent each chord by the corresponding standard unit vector of F2^3, and extend uniquely to tree edges by summing the vectors of all fundamental cycles containing that edge (the same construction as Theorem 2 of the main proof). The vertex conservation law holds and every non-bridge tree edge has a nonzero label. Because the chord graph consists of triangles, every cut meets an even total number of chords; hence every tree label belongs to the even-coordinate-sum subspace W of F2^3, which has exactly three nonzero vectors. Sum the conservation equations over the four vertices of a block: all internal edges cancel, and the three outgoing links sum to zero. Since each link is nonzero, its three labels are pairwise distinct. These labels give a proper 3-edge-coloring of B.

**Reverse implication.** Given a proper 3-edge-coloring of B, identify its colors with the three nonzero elements x1,x2,x3 of F2^2, so x1+x2+x3=0. Label each link accordingly. At a block, write x_i for the label of the link at port i. The tree T contains t of the three spokes, with 1 <= t <= 3 (the center must attach).
- If t=1, give the only spoke label 0. This spoke is a bridge because its center has degree 1 in G.
- If t=2 and missing port index is k, give both spokes label x_k. Their sum at the center is zero. At each port i, put d_i = x_i plus the spoke label if its spoke is present, and d_i=x_i otherwise. The demands d_i are x_j,x_i,x_k at the two present ports i,j and the absent port k, respectively, and are pairwise distinct nonzero.
- If t=3, give spoke i label x_i. Their sum at the center is zero, and all d_i are zero.
In the t=1 case the d_i are the original three distinct nonzero values. Whenever d_1,d_2,d_3 are pairwise distinct nonzero, assign the triangle edge between ports i,j the value d_k for the remaining index k. The two incident triangle labels at port i sum to d_i, satisfying conservation together with its link and spoke. In the t=3 case give every triangle edge the same nonzero label, satisfying conservation because both incident labels cancel and d_i=0. Thus the labeling is an F2^2-flow, nonzero on every chord, every link, and every spoke except degree-one bridge spokes. This is a nowhere-zero flow on all non-bridge edges. Color the chord triangles by the three nonzero labels. The cut-parity proof of Theorem 1 (with dimension 2) gives a valid three-coloring.

This establishes equivalence. If B has several components, construct their separate G,T pairs and connect components along a chain of new bridge edges between centers, choosing different centers for the two links in any middle component. (A simple cubic component has at least four vertices.) Then max degree remains at most four, the tree is spanning, the new cuts are bridges, and internal fundamental cuts have unchanged chord crossings. This yields a connected simple output even from disconnected inputs. For cubic inputs with bridges, use the same expansion applied to the bridgeless Petersen no-instance. This proves NP-completeness under the stated restrictions.

## 3. Ten vertices suffice for a sharp four-color obstruction

Use the usual Petersen graph with vertices 0 through 9, outer cycle 0,1,2,3,4,0, inner cycle 5,7,9,6,8,5 and spokes i--(i+5). Its non-tree edges can be chosen as the six-edge cycle 0,1,2,7,9,4,0. In lexicographic order set

    H = [(0,1),(0,4),(1,2),(2,7),(4,9),(7,9)]
    T = [(0,5),(1,6),(2,3),(3,4),(3,8),(5,7),(5,8),(6,8),(6,9)]

The tree is connected and has nine edges. The lists are disjoint and exhaust Petersen's fifteen edges. Number the chords 0 through 5 in the displayed order. The fundamental-cut chord lists in the displayed order of T are

    [0,1], [0,2], [2,3], [1,4], [1,2,3,4],
    [3,5], [0,1,3,5], [0,2,4,5], [4,5].

There is an especially short non-computational explanation. In any cubic graph whose chords form an even subgraph, a valid three-coloring induces a proper 3-edge-coloring: give a tree edge the unique missing color among its nonzero even parity vector (which has exactly two coordinates 1). At a vertex of chord degree two, the two chord colors must differ, since the incident tree edge is non-bridge and its parity vector is their sum, and its missing color is the third. At a vertex of chord degree zero, the three tree parity vectors are nonzero and sum to zero, hence distinct; their missing colors are distinct as well. (This argument assumes bridgelessness, as holds for Petersen.) Section 2's main proof establishes Petersen's failure of proper 3-edge-colorability by the perfect-matching argument. Thus this instance has no three-coloring.

The explicit four-color assignment [0,1,1,0,2,3] to the listed chords succeeds on all nine cuts, so the exact minimum here is four. In particular no larger obstruction is needed to show the universal lower bound.

## 4. Kernel and independent computation

[DaviesCuts.lean](../sims/DaviesCuts.lean), exact Git blob `155077b4159503f5c35c552873a68fb520e0e935`, was run with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). It computes the actual tree reachability, all nine rows and all 3^6 assignments, rather than assuming rows. It verifies connectivity, edge count, literal row equality, absence of any listed three-color assignment, the four-color witness, and the two unbounded arithmetic parity implications used in the upper-bound proof. The six printed axiom reports involve only the standard axioms (treeConnected none; computedRows, noThree, fourWitness propext; cutEven propext and Quot.sound; sevenColorParity propext, Classical.choice, Quot.sound). The finite enumerator covers all lists of six entries in 0..k-1 by its recursive definition. The 8-flow theorem and general graph-theoretic arguments remain externally cited or mathematical, not fully formalized.

Independent local Python enumerated 1,2,3,4-color assignments on the explicit rows; counts were 0,0,0,336 respectively. This is a finite sanity check; the impossibility and the complexity theorems have mathematical proofs.

## 5. Priority boundary

The 2026-11-22 Hossain et al. paper [arXiv:2611.29332](https://arxiv.org/abs/2611.29332), Theorem 6.1, uses F2^2 differences of four-colored primal and dual vertices to get six colors for bipartite circle graphs; its full accessible text was inspected and it neither states nor invokes a general flow-based seven-color bound. Thus the planar corollary has clear prior art and is not counted. The latest-version source check for Davies et al. remains open; accessible text retains the unrestricted fundamental-cut question. Holyer's hardness result is explicitly credited. The exact universal optimum beyond 4 <= k <= 7 remains open here.
