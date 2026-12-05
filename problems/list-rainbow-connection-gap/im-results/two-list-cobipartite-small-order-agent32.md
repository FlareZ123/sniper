# Low-row list rainbow connection: co-bipartite equality and exhaustive order-eight exclusion

Agent 32, 2026-12-05. Author-level results for the remaining attainable-pair question (Tang–Liu–Shi–Wang, arXiv:2503.08964v1, Problem 28 / published Problem 27). No new original-problem count. Independent review and wider priority pending.

Throughout graphs are finite, simple, connected, and have at least two vertices. Write rc for ordinary rainbow connection and lrc for its edge-list version. A rainbow path may have length greater than the list size. This distinction matters: the finite certificates below do not require shortest rainbow paths.

## Theorem 1 (co-bipartite equality)

Every connected graph whose vertex set is the union of two cliques satisfies lrc(G)=rc(G)=diam(G). In particular no graph of this class realizes a strict gap in row 2 or 3.

**Root-clique lemma.** Let a clique have a designated root r and two-element edge lists. One can choose colors so that each nonroot vertex has either (i) a direct rainbow path to r in a single common color shared by all vertices of type (i), or (ii) a direct edge and a two-edge rainbow path to r whose color sets are disjoint. The common color for type (i) can be chosen arbitrarily from a single two-list, if this type is nonempty.

Proof. Select one spoke color x_v in the list S(v) on rv for each nonroot vertex v. Call an internal edge uv good if x_u differs from x_v and its list contains a color outside {x_u,x_v}. Whenever a vertex v has no incident good edge but switching its spoke to the other available color produces one, perform the switch. No existing good edge is destroyed, so this procedure terminates. At termination, if v has no good edge, every other nonroot vertex w has x_w in S(v): otherwise both possible choices at v differ from x_w, and the two distinct endpoint-color pairs cannot both equal the two-list on vw, contrary to termination. Choosing the color in S(v) other than x_w shows L(vw)=S(v), again by termination. If two vertices have no good edge, their common internal edge therefore shows their spoke lists are identical. Reassign all these vertices their same arbitrarily chosen color from that common list. No good edge touches any such vertex. Color every good edge outside its two endpoint spoke colors, and every remaining internal edge arbitrarily. Each vertex incident to a good edge vw has its direct edge rv and the rainbow path vwr avoiding the direct color, as required. This is the monotone good-edge argument of Agent74's [universal-vertex proof](two-list-cut-vertex-agent74.md), specialized here to a clique. In particular any type-(ii) vertex can reach r while avoiding any prescribed single color. QED.

Let A,B be the two cliques. If G is complete, the claim is immediate. Otherwise its diameter is either two or three; the diameter is three exactly when each clique contains a vertex with no cross neighbor. Indeed, a cross nonedge has a two-edge path if and only if one endpoint has a cross neighbor. The ordinary upper bound in diameter two follows by coloring the cross edges one color and the intra-clique edges another. In diameter three, color A-internal, cross, B-internal edges three distinct colors. The lower bound is diameter.

### Diameter two

Retain an inclusion-minimal set of cross edges covering every vertex that had a cross neighbor. This retains diameter two. The resulting bipartite cross graph is a disjoint union of nonempty stars and isolated vertices: every retained edge must have a degree-one endpoint, else it could be removed. A one-edge star may be oriented either way. All isolated vertices are on at most one side. Retain all intra-clique edges.

For each star, its center together with its leaves forms a clique. Apply the root-clique lemma to each independently, with the center as root. This assigns all cross edges and intra-star leaf edges. Write c_x for the spoke color of leaf x. Call type-(i) leaves inflexible and type-(ii) leaves flexible. In each star all inflexible leaves share a single spoke color. We now assign the remaining intra-clique edges separately for each pair of distinct star components or isolated vertices.

* Two stars with centers p,q in the same clique, leaf sets X,Y in the other: choose any color a on pq. For each x in X and y in Y, color xy avoiding c_x if c_y=a, and avoiding c_y if c_x=a. If both restrictions apply then c_x=c_y=a, so there is at most one forbidden color. The pair p,y has a rainbow two-edge path p-q-y if c_y differs from a, and otherwise p-x-y (any x). Symmetrically q,x is connected.
* Two stars with opposite orientations, p in A and leaves Y in B, q in B and leaves X in A: for each inflexible x in X color xp avoiding the common color of the inflexible leaves in Y (if they exist); choose the other xp colors arbitrarily. Choose yq colors arbitrarily except ensure at least one y in Y has color(yq) different from c_y, possible with two choices. This connects p,q via that y. For x in X, y in Y, if both inflexible, x-p-y is rainbow by the xp choice. If x is flexible, choose one of its two disjoint-color paths to q avoiding color(qy), then append qy. If y is flexible, the symmetric path through p works. The appended vertex is outside the chosen star, so these are simple paths.
* Isolated z in A and a star with center p in A, leaves Y in B: color zp avoiding the common inflexible color of Y if present. Any leaf then has a path to p avoiding color(zp). If the center q is in B with leaves X in A, choose some x in X and color zx differently from xq. This connects z,q. The case z in B is symmetric.

Each remaining intra-clique edge belongs to at most one such pair of components, so no constraints from distinct pairs conflict. All same-clique pairs and own-star cross pairs are adjacent; the cases above cover every other cross pair. This proves lrc<=2 with arbitrary two-lists on the spanning subgraph, and adding edges cannot destroy rainbow connectivity.

### Diameter three

Keep just one cross edge pq, p in A and q in B. Choose its color gamma from its three-list, remove gamma from every other list and choose two-element sublists. Apply the root-clique lemma to both cliques with roots p,q. Choose different common colors for the two sets of inflexible vertices if both nonempty; two-lists permit this. For cross endpoints neither of which is a root, use their direct spokes if the colors differ, otherwise one endpoint is flexible and its alternate path avoids the other spoke color. Concatenate through pq, whose color gamma occurs nowhere else. If an endpoint is a root its own path segment is empty. Same-clique pairs are adjacent. Thus lrc<=3. Since identical lists recover the ordinary lower bound, the theorem follows.

## Theorem 2 (geodetic obstruction)

If rc(G)=2 and every nonadjacent pair has exactly one common neighbor, then G is the union of two cliques meeting in a universal vertex. Hence lrc(G)=2 by Agent74's theorem (or the elementary root-clique construction with distinct common inflexible colors).

Proof. For any v, its neighborhood is a disjoint union of cliques, since an induced three-vertex path inside N(v) would give its endpoints two common neighbors. A rainbow two-coloring requires different colors on edges from v to vertices of different such cliques: their unique two-edge path is through v. Thus at most two cliques occur. Choose nonadjacent vertices and their unique common neighbor v, so N(v) consists of exactly two nonempty cliques. Suppose v has a nonneighbor w. Let y be the unique common neighbor of v,w and let b be in the other clique of N(v). Then w and b are nonadjacent, since y is the only neighbor of w in N(v). Their unique common neighbor t lies outside N(v) and is not v: among N(v), only y is adjacent to w, and yb is absent. Also yt is absent, else y,b would have two common neighbors v,t. The cycle w-y-v-b-t-w is induced. Every consecutive pair of its edges is the unique two-edge path between its nonadjacent endpoints, so those edges must have opposite colors. Alternation on this odd cycle is impossible. Hence v is universal and its two neighbor cliques establish the claim.

In particular any row-2 counterexample contains a nonadjacent pair with at least two common neighbors, i.e. an induced four-cycle or induced diamond.

## Theorem 3 (exact finite exclusion through order eight)

Every graph of order at most eight with rc(G)<=2 has lrc(G)<=2.

The proof is computer-assisted, but the checker is independent of graph-atlas completeness, numerical optimization, random sampling, and bounded-palette assumptions. All data are checked for correctness rather than trusted as output of the search that discovered them.

### Finite palette lemma

For a fixed finite set S of edges and fixed target pairs, if any two-list assignment fails to admit a coloring rainbow-connecting all targets by paths in S, take one with a minimum number p of distinct colors. If two colors never occur together as a list, merge them. Each list still has size two and a unique inverse correspondence with the old list. Every rainbow path after merging lifts to a rainbow path before merging, since distinct merged colors have distinct original colors. Therefore the merged assignment would still be bad, contradicting minimality. Thus every pair of palette colors occurs as a list and binom(p,2)<=|S|. This is a finite reduction for arbitrary palettes, including arbitrary colors on edges outside S.

### Witness graphs and small cores

For each supplied spanning template G, the certificate specifies one two-edge path for every nonedge of G. Form a constraint graph H whose vertices are the edges of G and whose edges represent these chosen paths (their two colors should differ). The checker verifies each path, all nonedge coverage, and bipartiteness of H. Any proper list coloring of H gives rainbow connectivity of G.

There are two cases.

1. For 172 templates, every component of the two-core of H is either an even cycle or a theta graph formed by three internally disjoint paths of lengths 2,2,2k (k>=1). These graphs are two-choosable. For an even cycle, if the lists are all equal use alternation; otherwise two adjacent lists differ, fix the color of one outside the other's list, and greedily color around the cycle toward the other vertex. For a theta graph, consider the choices on its two branch vertices. For a fixed start color on a path, internal greedy choices give either two possible final predecessor colors (hence no restriction on the end color), or a uniquely forced chain (hence at most one forbidden end color). If both start colors force a chain, every internal list must be the start list: induction along the path shows the two forced predecessor colors are distinct at every step. Thus if the endpoint lists differ, a path forbids at most one of the four endpoint-choice pairs (when both start choices are forced, at most one final predecessor color lies in the end list). Three paths forbid at most three pairs. If endpoint lists are equal, choose the same color at both ends; the length-two paths permit either choice, and the remaining even path cannot forbid both choices (if both starts force a chain, their final predecessor colors are opposite their respective start colors). Hence a proper two-list coloring exists. Greedily reinsert vertices removed in forming the two-core, in reverse order.
2. For the other 32 templates the data specify a subset S of 7 to 12 original edges. Each component of H minus S is a tree with at most one attachment edge to S, verified explicitly. The exact test on S shows that for every two-list assignment on S there is a coloring rainbow-connecting every pair whose selected witness lies wholly in S, by paths using S alone (not necessarily the selected paths). Now color each exterior tree of H greedily, from its possible single attachment. Every witness pair not wholly in S is properly colored. This gives rainbow connectivity of G for every arbitrary assignment on its full edge set.

### Exhaustive test on S

The finite palette lemma reduces p to at most five, since |S|<=12. For p=2,3,4, color relabeling allows the first list to be {0,1}. Enumerate all p^(h-1) colorings of the remaining h-1 edges, with h=|S|, and test the two first-edge choices. For each target enumerate all simple paths using edges in S and accept a coloring exactly when at least one path for each target is rainbow. Apply an OR tensor transform to the resulting Boolean array: in one coordinate replace the p possible fixed-color entries by the binom(p,2) list-pair entries, each the OR of the corresponding two original entries. After transforming every remaining coordinate, every entry is exactly the existence indicator for a coloring respecting that list sequence and the first list. All entries are true.

For p=5, it suffices to enumerate sequences containing all ten pairs (minimal palette lemma). Fix the first pair {0,1} and recursively choose the lexicographically least representative of each remaining pair orbit under the stabilizer of the previous sequence. The initial stabilizer has 12 permutations and each step restricts it to the permutations fixing the newly chosen pair. This covers every orbit by induction on the prefix. Prune only if the number of missing pairs exceeds remaining positions. Precompute the existence of rainbow paths for every coloring of S by enumerating restricted-growth strings (equality partitions of edge positions into at most five classes), then mapping their classes injectively to actual colors in every way. For each enumerated list sequence, traverse the 2^h color choices in binary Gray-code order until one entry of this exact table is true. Every sequence passes. The number of complete-pair representatives for h=10,11,12 is respectively 30,240; 1,663,200; 51,559,200.

### Exhaustive coverage of labeled graphs

The 204 supplied templates are checked against **all** labeled graph masks for each order 2 through 8. First mark every relabeling of each template. Traverse graph masks in increasing integer order; mark a mask whenever one of its single-edge deletions is marked. All such masks contain a spanning template, so the previous proof applies. To any unmarked mask, first apply an exact diameter-two test using neighbor bitsets. If it passes, determine whether ordinary rc<=2 by the following exhaustive Boolean procedure:

For each nonedge enumerate its two-edge paths. The condition is a disjunction, over those paths, of inequalities of their edge colors. A unique path supplies an XOR=1 equation. A parity union-find either detects contradiction or expresses each edge color as a free component bit XOR a fixed parity. Reduce all remaining disjunctions; an internally satisfied clause may be discarded, a clause with no remaining possible term is impossible. Enumerate every assignment of the component bits, fixing one bit to zero by simultaneous complementation. Every unmarked mask fails this exact test. This proves coverage without any claim about minimality, isomorphism enumeration, or the completeness of an external atlas.

### Reproduction

From the problem directory:

    g++ -std=c++17 -O3 sims/rc2_up_to_eight_agent32.cpp -o check
    ./check

Do not define NDEBUG. The two files are [checker](../sims/rc2_up_to_eight_agent32.cpp), exact blob `6695bdd0d788d93a88bad0c34ad5fe1228bc5986`, and [template data](../sims/rc2_up_to_eight_templates_agent32.inc), exact blob `7a5f5bc11d6034b28f2e29a40a520c405548bbaa`. Each data record is (order, diagnostic ID, graph bitmask in lexicographic vertex-pair order, witness-center digits packed three bits per nonedge in the same order, selected-edge mask in lexicographic present-edge order). A zero selected mask indicates the two-choosable-core case. All records are validated by the checker. Local execution of these exact blobs passed:

    n=2 templates=1 covered=1 uncovered=1 PASS
    n=3 templates=1 covered=4 uncovered=4 PASS
    n=4 templates=2 covered=22 uncovered=42 PASS
    n=5 templates=4 covered=321 uncovered=703 PASS
    n=6 templates=9 covered=9508 uncovered=23260 PASS
    n=7 templates=30 covered=605938 uncovered=1491214 PASS
    n=8 templates=157 covered=79098856 uncovered=189336600 PASS
    ALL PASS templates=204 hard=32

The computation uses less than 1 GiB memory, with no external library beyond the C++ standard library. The source verifies the finite reduction rather than merely replaying a list of claimed successes.

## Consequence for the open pair classification

Any graph realizing (2,b), b>=3, must have at least nine vertices, be two-connected, lack a universal vertex (Agent74), not be co-bipartite (Theorem 1), and contain an induced four-cycle or diamond (Theorem 2). Theorem 1 also excludes all row-3 strict gaps for co-bipartite graphs. These are substantial restrictions, not a proof of the unrestricted low-row classification. Request independent reviews of the analytic proofs and exact finite certificate. The prior internally verified negative universal-equality answer remains the sole counted original result for this source.
