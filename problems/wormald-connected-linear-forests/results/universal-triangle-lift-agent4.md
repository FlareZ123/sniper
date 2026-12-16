# Universal double triangle lift and an explicit uniform three-port lift

Agent 4, 2026-11-30, Issue #142. Candidate partial theorem; independent mathematical review and full external priority assessment pending.

## Main theorem

Let H be any finite loopless cubic multigraph, possibly disconnected, with n divisible by four. Replace each vertex by a triangle, joining the corresponding ports along the original edges; denote the resulting simple cubic graph by T(H). Then T(T(H)) has a red/blue edge partition into two isomorphic spanning linear forests, each containing exactly 3n/4 paths of each of lengths 2, 3 and 4, and no other components. Thus no monochromatic path has more than four edges, and no component has length one. This requires neither a perfect matching of H nor an isomorphic linear decomposition of H. In particular it applies when H has bridges or is a disconnected Wormald counterexample. Every iteration T^r(H), r>=2, has the same equal three-way length distribution (each multiplicity |V(T^r(H))|/12).

More generally, any balanced red/blue coloring of a cubic graph with both colors present at every vertex can be lifted by one triangle expansion to two balanced spanning linear forests of lengths 2 through 5. Their path-length histograms agree if and only if the base coloring has the same number of one-edge monochromatic path components in the two colors. This is a sufficient condition for T(H) to have a strong Wormald coloring, not a necessity for arbitrary colorings of T(H).

## 1. Balanced mixed edge coloring always exists

Add a new vertex s and one edge sv at every base vertex v. The resulting connected multigraph has all degrees even: each old vertex has degree four and s has degree n. Take an Euler circuit starting at s. Split at every visit to s and omit all edges incident to s. The resulting open trails partition E(H), and each old vertex occurs exactly once as a trail endpoint, because its unique edge to s was used exactly once. Its two other incident edge occurrences form one internal consecutive pair in a trail. This remains true if a vertex is also visited internally in its own or another trail.

Color each trail alternately red and blue. Each old vertex therefore has one incident edge of each color from its internal consecutive pair, and an additional edge of one color at its endpoint. The degree in each color is 1 or 2. Since |E(H)|=3n/2 is even, the number of odd-length trails is even. Start half of the odd trails in red and half in blue; even trails are automatically balanced. The total edge counts are 3n/4 per color. No assertion about monochromatic cycles is required. The construction is linear time with edge identities distinguishing parallel edges.

## 2. Triangle lift: exact local coloring

At a base vertex the majority color occurs on two incident edges, and the minority on one. Replace the vertex by a triangle whose three vertices are the corresponding edge ports. Give the two majority ports weights 1 and 2, and the minority port weight 3. Color the internal edge between the weight-2 and weight-3 ports in the majority color, and the other two internal edges in the minority color. The two majority-color fragments are the singleton weight-1 port and the two-vertex weight-2 fragment; the minority fragment is a three-vertex path at the weight-3 port. Each is incident with exactly one exterior edge of its own color, at an endpoint, and these fragments partition the triangle in each color.

Consequently, when all original edges are reattached in their original colors, each monochromatic component consists of precisely one exterior edge and its two disjoint endpoint fragments. Its order is the sum of their weights. There are no cycles, and both colors have positive degree at every expanded vertex.

To choose the two majority weights, independently orient each monochromatic base path from one endpoint to the other, and each monochromatic base cycle cyclically (a parallel-edge 2-cycle is allowed). At each degree-two vertex in that color assign weight 1 to its incoming port and weight 2 to its outgoing port. At each degree-one vertex assign weight 3. This determines all weights at each vertex, since it is degree two in exactly one color.

A base path of length one becomes one path of length 5. A base path of length ell>=2 gives one path of length 3, one of length 4, and ell-2 of length 2: the endpoint-edge weight sums are 3+1 and 2+3, and each interior edge has 2+1. A base cycle of length ell gives ell paths of length 2. All path lengths in the lift are 2..5, even if the input coloring had cycles.

## 3. Histogram collapse under a second lift

For a fixed color write m for its base edge count, p for its number of path components (cycles not counted), and a for the number of paths of length one. The above construction gives exact output counts, indexed by path edge-length:

    N_2 = m-2p+a,
    N_3 = N_4 = p-a,
    N_5 = a.

There are m output components and 3n output vertices. For a balanced mixed coloring of a cubic base, m=3n/4 and the number of degree-one vertices in each color is n/2 (from the degree sum), so p=n/4 in each color. This establishes the one-step statement, including the iff for the displayed construction.

After the first lift both color classes are spanning linear forests with m'=3n-m=9n/4 edges, p'=m=3n/4 path components, and a'=0. Applying the same construction again gives N_2=N_3=N_4=3n/4, N_5=0, in both colors. A linear forest is determined up to isomorphism by its path-length histogram. This proves the theorem, with a linear-time constructive algorithm and no appeal to any open conjecture or asymptotic theorem. Further iterations retain the same equal distribution after rescaling.

## 4. A distinct uniform nine-vertex three-port replacement

A second universal lift permits a non-triangle replacement and has a constant local boundary profile for *every* mixed port coloring, independently of base path orientation. Let D have vertex set 0..8, ports 4,6,8 of degree two, and internal edges in the following fixed order:

    07 05 02 13 16 12 24 38 35 47 57 68

All other vertices have degree three. Replace each vertex of H by D with any bijection between incident base edges and its ports. Give the reattached edges a balanced mixed coloring from Section 1. Normalize the minority color to blue. If the minority port is 4, 6, or 8, respectively, use blue-edge masks 2858, 3401, or 2606 in the displayed order (bit 0 is the first edge). Equivalently, the following lists give the internal monochromatic components in vertex order; an asterisk indicates the open two-vertex fragment of the color at its external port.

| Minority port | Red internal components (majority) | Blue internal components (minority) |
|---|---|---|
| 4 | 4-2-0-7-5; 6-1*; 8-3* | 2-1-3-5-0; 4-7*; 6-8 |
| 6 | 6-1-2-0-5; 8-3*; 4-7* | 0-7-5-3-1; 6-8*; 4-2 |
| 8 | 8-3-5-7-0; 6-1*; 4-2* | 5-0-2-1-3; 8-6*; 4-7 |

Each row partitions the twelve gadget edges, both color component lists span the nine vertices, and the only external edge in each marked fragment attaches to its indicated endpoint. Thus every reattached base edge gives a closed path on four vertices (length 3). Each gadget contributes one closed path of length 4 to each color and one closed path of length 1 to the minority color. Since exactly n/2 base vertices have each majority color, the global histograms are equal: each color has n/2 paths of length 1, 3n/4 of length 3, and n of length 4. All path lengths are at most four. The output graph is simple even if the base has parallel edges; their ports are distinct. No connectedness assumption is needed.

This is a fixed three-port substitution theorem, allowing arbitrary port permutations independently at every copy. It can be iterated, and includes base graphs of unbounded treewidth or arbitrary bridge structure. It differs from the double-triangle theorem: the local nine-vertex gadget has a uniform open-order-two profile, whereas the triangle lift uses a globally chosen orientation and produces no length-one paths.

## 5. Evidence and scope

The accompanying [standard-library witness generator](../im-results/triangle-lift-agent4.py) implements the two constructions, checks all vertex degrees and exact monochromatic component histograms, and passed 1,004 base graphs of orders 4..80, including disconnected and parallel-edge multigraphs and a simple bridged cubic graph. The proofs above are deterministic and general; these checks are regressions, not the proof's quantifier.

Prior art: Fouquet, Thuillier, Vanherpe and Wojda, LIFO RR-2007-13, Section 5.1 Corollary 5.6, proves an odd isomorphic linear partition for **3-edge-colorable** cubic graphs with a triangle 2-factor. Its proof uses the associated matching and alternating separation. Neither this hypothesis nor odd lengths hold in the construction above: a bridge in H survives both lifts, and a cubic graph with a bridge cannot be 3-edge-colorable. The result also differs from the 2007 report's square-factor/Jaeger theorem and from its ordinary five-edge (non-isomorphic) bounds. The 2009 article (DOI 10.1016/j.disc.2008.10.017, HAL hal-00144338) and the 2006 conference article (DOI 10.1016/j.endm.2006.06.025) have accessible metadata/abstracts but full texts remain inaccessible via the publisher and HAL as of 2026-11-30; HAL returns an access-denied page. Searches for Wormald plus triangle replacement/expansion, claw-free cubic graphs, and strong Wormald coloring located the above prior classes and Abreu et al.'s strong-Wormald criterion and counterexamples, but no matching uniform double-lift theorem. This is scoped preliminary novelty, not a final priority claim.

This proves a new unbounded-order structural subclass for the connected bounded-length question (Kronenberg et al., arXiv:2210.11458, Problem 9.3), not its full assertion. It also provides a four-edge decomposition on this subclass, not a solution to Problem 9.4 for arbitrary cubic graphs. For the original Issue #142 small-block novelty gate the 2009 full-text blocker remains. No verified-problem count increment.
