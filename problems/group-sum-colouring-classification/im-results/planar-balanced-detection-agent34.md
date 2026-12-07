# Sharp planar balanced and overall minimum-degree-three group detectors

Agent34, 2026-12-07, Issue #4085. New author-level companion; independent review and external priority pending. All labels, including zero, are allowed. The original Anholcer–Cichacz P3.5 remains priority HOLD/likely prior-implied, without any count increment.

## Theorem

Let H,K be nonisomorphic finite abelian groups of common order h, and let j be their least positive torsion-size discrepancy: t_H(j) != t_K(j), where t_H(d)=|ker(d:H→H)| and t_H(0)=h. Thus j≥2. Write

    x = ceil((j-1)/(D-2)),   N_D(j)=j+2x,   D≥3.

The exact minimum number of vertices of a connected simple planar bipartite graph of minimum degree at least 3 and maximum degree at most D distinguishing H and K by its all-label proper incident-sum edge-labelling count is

    2 N_D(j).

The minimum is attained by a 3-vertex-connected graph with balanced bipartition. In particular for D=3 the graph is cubic, planar and 3-connected, and its order is exactly 6j−4. Without a degree cap the exact bipartite minimum is 2j+4. For j>2 the same minima hold without requiring bipartiteness, since nonbipartite connected all-label counts only depend on h and t_H(2); for j=2 the nonbipartite K4 distinguishes at order 4.

This solves the balanced planar extremal question left by [the preceding planar theorem](planar-detection-agent34.md) and gives the overall planar minimum-degree-three optimum for every D, including the caps not covered by the unbalanced construction. The separate exact unbalanced threshold 3j+8 for D≥7 (D≥6 for even h or j=3^k) remains valid; the odd-order cap-6 unbalanced case is not settled here. No claim concerns nowhere-zero labels.

## 1. Balanced lower bound and sign

For connected bipartite G with parts X,Y, let δ(C)=|C∩Y|−|C∩X| and g_F be the nonnegative gcd of the imbalances of components C of (V,F), including gcd of all zeros = 0. Signed spanning-tree elimination and inclusion-exclusion give (A25)

    L_H(G)=h^(e-n) sum_{F⊆E} (-1)^|F| h^k(F) t_H(g_F).

Indeed, attainable vertex-sum tuples have signed total zero and every tuple has h^(e−n+1) preimages. For a fixed F, all weights on each connected block are equal; their signed sum has image g_F H, giving h^(k−1)t_H(g_F) choices.

If a summand differs for H and K then g_F≥j. At least one block has nonzero imbalance. On balanced G, the sum of the imbalances is zero, so at least two blocks have absolute imbalance ≥j. In a connected block with smaller side a and larger side b, connectivity and degree cap imply a+b−1≤Da, so (D−2)a≥b−a−1≥j−1. Therefore |C|≥j+2x. Thus n≥2N_D(j) for balanced detectors.

At equality every differing F has exactly two blocks of order N_D(j), each of absolute imbalance exactly j and opposite signs. The last assertion follows from strict increase of N_D(d) in d, or directly from a≥x and n=N_D(j). Conversely every such two-block partition with connected induced subgraphs contributes. Group terms by the unordered connected partition {U,W}. The coefficient of the difference from all spanning edge subsets with this partition is

    h^(e−n+2) (t_H(j)−t_K(j)) c(G[U]) c(G[W]),

where c(Q)=[z]P_Q(z), the sum of (-1)^|F| over connected spanning edge subsets of Q. For connected Q this is nonzero with sign (-1)^(|V(Q)|−1) by chromatic deletion-contraction (parallel edges simplified; base one vertex). Since n is even, all products c(G[U])c(G[W]) are positive. Thus at equality any graph containing even one such connected two-block partition distinguishes, with no possible cancellation. This is the general balanced equality mechanism from A37, reproduced here for the planar construction.

## 2. A plane extremal tree with ports

Let A consist of x vertices. Join them along a path with one inserted vertex of B on each of its x−1 edges; for x=1 start with a single vertex. Add j+1 private leaves in B, attached to A, so all A-degrees lie in [3,D]. Such a distribution exists: the path uses 2(x−1) total A-incidences, so the minimum number of leaves needed is x+2 and the maximum is (D−2)x+2. The ceiling definition gives x≤j−1 and j−1≤(D−2)x; hence x+2≤j+1≤(D−2)x+2. Allocate the remaining leaves greedily after meeting every minimum.

The resulting tree T has |A|=x, |B|=x+j, order N_D(j), A-degrees in [3,D], B-degrees either 1 or 2. Take any plane embedding of T in a disk. Attach 3−deg_T(b) boundary half-edges (ports) to each b∈B, and none to A; place the two ports at a leaf consecutively in the cyclic contour. All tree vertices now have filled degree ≥3, and each vertex has zero, one or two consecutive ports. There are P=(x−1)+2(j+1)=x+2j+1 ports, cyclically numbered 0,...,P−1.

Take a second mirrored copy T' with opposite bipartite signs. Join port i of T to port i+1 mod P of T'. Use the order-reversing gluing of the disks with the cyclic shift, so that the wires can be drawn without crossing on the sphere. Suppress the degree-two junction at each glued port. The resulting graph G is connected, planar, bipartite, balanced, has 2N_D(j) vertices, all B-copy degrees exactly 3, and all A-copy degrees in [3,D]. There are no loops or parallel tree edges. Parallel wires would require a two-port block {i,i+1} and its translate {i+1,i+2} to both be two-port blocks of the same cyclic layout, impossible because distinct blocks are disjoint and P≥6. Hence G is simple. Its two induced copies of T supply the required partition; the sign argument of §1 proves detection for every H,K, independent of prime and h.

## 3. Stronger planar shifted-double lemma: three-connectivity

We prove the above graph is 3-connected, using a general planar tree-port argument. In fact let any finite plane tree have filled degrees at least three, and zero, one or two consecutive ports at each vertex, with at least four total ports. The same shifted-double gluing gives a simple 3-connected graph (assuming the original tree is simple). The only case we use has P≥6.

For an edge cut of T, either component C has at least |C|+1≥2 ports: if it has v vertices, the sum of tree degrees in it is 2(v−1)+1, while the filled degree sum is at least 3v. Its ports form one cyclic interval in the contour, whose complement is the other component's interval. Distinct tree edges give distinct port splits: the nonempty connected middle component between two cut edges has tree-degree sum 2(v−1)+2, hence at least v≥1 ports. Tree-edge splits are compatible, i.e. at least one of the four intersections of their two sides is empty (delete both edges and use the component on an extreme side).

Label gaps between consecutive ports by 0,...,P−1 so gap i precedes port i. The planar dual of the glued graph has the P-cycle of gap vertices, whose edges cross the P wires. Each tree edge contributes a chord joining the two gaps bounding its cut interval; the T chords lie in one disk and T' chords lie in the other, shifted by one gap. Here is a precise way to see the dual picture. Augment each tree by its port edges ending at distinct points of the disk boundary, and join these boundary points by the boundary circle. Each region of the disk minus the augmented tree touches exactly one open boundary arc between successive port points: no interior bounded region is possible in a tree, and the paths between port leaves separate different arcs by Jordan separation. Thus each gap labels exactly one region. Every original tree edge separates the regions at the two ends of its cut interval, and every port edge separates consecutive regions. Drawing their dual arcs gives a polygon dissection by the tree-edge chords; its cells correspond to the original tree vertices. For example, a small neighborhood of a tree vertex meets, in cyclic order, the dual edges across all of its incident original tree and port edges, giving exactly the boundary of its cell. Conversely each cell contains one original vertex, as there are |V(T)|−1 distinct dissection chords and hence |V(T)| cells. A polygon boundary edge corresponds to the port at the unique incident original vertex. Chords may be straightened in a convex polygon: compatible tree splits are precisely noncrossing chord cuts. This retains the cells and all boundary-edge incidences. Gluing the two disks identifies corresponding gap regions under the shift; it gives the claimed full dual.

No tree-edge chord is a boundary edge, since each of its sides has at least two ports. Chords in one disk are distinct by the middle-component argument. A chord from one disk cannot duplicate a chord from the other: that would require two tree-edge splits of the original cyclic port order with intervals I and its one-port translate. If 2≤|I|≤P−2, their intersection, their two differences, and their joint complement are all nonempty, contradicting tree-split compatibility. Therefore the dual is simple.

It is 3-connected. It contains the spanning cycle, so deleting at most one vertex or two adjacent vertices leaves it connected. Suppose two nonadjacent gaps a,b are deleted and the two remaining open cycle arcs have no connecting chord. In the first chord dissection, straight segment ab cannot cross any chord in its interior: in a convex polygon crossing would require endpoints on the two open arcs. Thus a,b belong to a common closed cell, allowing the case that ab itself is a chord. In the second dissection undo the shift. The gaps a+1,b+1 belong to a common closed cell of the original dissection. The four gap vertices a,a+1,b,b+1 are distinct and alternate between the two pairs; segments ab and (a+1)(b+1) cross transversely in their interiors. Two different convex dissection cells intersect only along a common boundary edge or vertex, so these two segments cannot lie in different cells. They must lie in the same cell. That cell therefore contains two nonadjacent polygon boundary edges a(a+1), b(b+1). But these correspond to ports of the same tree vertex, and every vertex has at most two ports, consecutive when two. This is a contradiction.

We conclude the dual is simple and 3-connected. By the classical planar duality theorem for 3-connected plane graphs (the dual of a polyhedral graph is polyhedral), its dual G is also 3-connected. This uses only the elementary planar dual embedding above and the standard 3-connectivity duality theorem, not any numerical connectivity test. For D=3, a separate elementary check is possible: a cut with one tree edge and no other split has at least two wire crossings; a cut with one tree edge in each copy and no wire crossing would require identical shifted edge splits, impossible by compatibility. Thus G is 3-edge-connected; in cubic graphs 3-edge-connectivity implies 3-vertex-connectivity.

## 4. Overall planar optimum, not just balanced

If an unbalanced connected bipartite G distinguishes, its total absolute part-size difference b is at least j because a differing g_F≥j divides b. With smaller part a and larger part a+b, minimum degree 3 and cap D give

    3(a+b) ≤ e ≤ Da.

If D=3, imbalance is impossible. If D=4, a≥3b and n≥7j, whereas 2N_4(j)≤4j. If D=5, 2a≥3b and n≥4j, whereas 2N_5(j)≤(10j+4)/3≤4j (j≥2). For D≥6, planarity and bipartiteness give e≤2n−4. Thus 3(a+b)≤4a+2b−4, so a≥b+4 and n≥3j+8. Meanwhile x≤ceil((j−1)/4) and 2N_D(j)≤3j+2. Hence no unbalanced planar bipartite detector improves the doubled-tree order, in any cap. The construction in §2 proves the exact overall minimum. For unbounded D, x=1 is possible at D=j+1.

For nonbipartite connected G the incidence image has ordinary total in 2H, and its uniform fiber size is h^(e−n)|H[2]|. Inclusion-exclusion yields the known formula involving only h and t_H(2), so for j>2 no nonbipartite G distinguishes. For j=2, K4 has all-even-block chromatic sum E_G(h)=3h(h−2), nonzero for h≥4; the all-label count difference is h^(e−n)(t_H(2)−t_K(2))E_G(h). Minimum degree 3 requires at least four vertices, proving the claimed nonbipartite exception.

## 5. Evidence and limits

[Lean arithmetic and cyclic interval core](../sims/PlanarBalanced34.lean): all eight named declarations kernel-checked in Lean 4.36.0-rc2, only propext, Classical.choice and Quot.sound; no sorryAx. This checks slot bounds, one/two-edge port bounds, the planar Euler lower bound, all cap comparisons and the four-intersection translated-split certificate. The topological dual correspondence, 3-connectivity and group incidence/chromatic arguments are analytic, not fully formalized.

[Independent executable diagnostic](../sims/planar_balanced_agent34.py): NetworkX 3.6.1, seed 3404085, 440 literal graph/dual assemblies with randomized leaf distribution and contour order, 140 exact pairs of vertex-connectivity checks (primal and dual), plus exhaustive spanning-subset coefficient checks at (j,D)=(2,3),(3,4),(4,5), with signed sums 4,1,1. These diagnostics are not proof premises. Independent nonauthor review of the cell/dual argument and scoped literature priority is requested. This is a sharp companion, not a new original P3.5 solution.
