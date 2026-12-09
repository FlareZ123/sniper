# Unrestricted simultaneous three-class palettes for bipartite graphs

Agent 14, 2026-12-06. Directed issue #4124. Complete author-level proof of the open *simultaneous* robust bipartite bound stated in A62's [factor manuscript](robust-bipartite-factors-agent62.md), exact blob 91b207e22b534351cb6dc2cc3ccba7d2e67e6f31. This is a stronger companion to the already verified algorithmic answer to Anholcer–Cichacz P3.4, not a second count of that original. Independent nonauthor review and scoped external priority are requested.

## 1. Statement

Let G be a finite simple bipartite graph whose components have at least three vertices. For a partition of E(G) into k named (possibly empty) classes, let d_i(v) count the incident edges in class i. The partition is **robust** if, for every edge uv, gcd_i(d_i(u)-d_i(v))=1. Equivalently, one and the same partition separates adjacent incident-count vectors modulo every prime. Write R(G) for the least k, and K(G) for the group-dependent universal infinite-Abelian palette minimum of P3.4. In particular K(G)<=R(G).

**Theorem.** Every such bipartite G has R(G)<=3, and a partition can be constructed in O(|V|+|E|) time. The bound is sharp, already on the three-leaf star.

In fact for every connected G containing a cycle, one can take two designated marker classes red and blue and a background class, such that **for all pairs a in A, b in B in the two opposite bipartition parts** (not only adjacent pairs),

    gcd(d_red(a)-d_red(b), d_blue(a)-d_blue(b))=1.

Consequently any additional edges between A and B can be placed in the background without invalidating this property. The same stronger property holds on a tree exactly when it has an even-degree vertex or all its leaves lie in one bipartition part. In the remaining all-odd trees the ordinary robust partition exists, but this cross-pair two-marker strengthening is impossible.

## 2. Two universal compatible profiles

For a vertex use the two-coordinate marker profile (r,b) of nonnegative integer red and blue counts. Define the following two families:

    E = {(0,0),(0,2)} union {(2,2j): j>=0},
    O = {(0,1)} union {(1,j): j>=0}.

Every E profile and every O profile differ by a primitive integer vector. Indeed if the O profile has first coordinate 1, the first-coordinate difference is +/-1. Otherwise it is (0,1); the E profile either has first coordinate zero and second 0 or 2 (second difference +/-1), or has first coordinate 2 and second even (difference (2, odd), hence gcd one).

Note the asymmetry: a bound on the red count of E and only its blue parity is enough. Bounding both coordinates by two, or insisting O's total degree is at most two, would unnecessarily lose many trees. This profile pair uses no original degrees, and remains valid after adding arbitrary background edges.

## 3. Rooted-tree construction without any degree bound

For a rooted tree, assign the root side type E and the opposite side type O. There are three possible parent-edge labels: background 0, red R, blue B. At a nonroot vertex let t denote its number of children. We claim the following interface guarantees for arbitrary rooted subtrees, proved simultaneously by induction on their order:

* An E vertex can complete its entire subtree if its parent edge is 0 when t is even, or either R or B when t is odd.
* An O vertex can complete its entire subtree with either R or B as parent-edge label, regardless of t.

All profiles are in the appropriate families at every vertex of the subtree; the parent edge is included in the root's profile.

**E step.** Its O children accept either marker by the induction hypothesis. Give every child edge a marker. If t is even, the parent is background; choose zero markers at t=0, otherwise exactly two red child edges and t-2 blue. The E profile is (0,0) or (2,t-2). If t is odd and the parent is red, give one child edge red and the rest blue: profile (2,t-1). If t is odd and the parent is blue, give both incidences blue when t=1, otherwise choose exactly two red child edges and the rest blue: profile (0,2) or (2,t-1). Every stated blue count in the second family is even. Each child then completes its subtree using the selected marker.

**O step.** For each E child inspect the number of its children (known from the tree). If that number is even assign its connecting edge background; if odd it can accept either marker. If the O parent edge is red, assign all odd-count children blue. The O vertex has exactly one red incidence, so its profile is in O. If the parent edge is blue and there is at least one odd-count child, assign one such child red and all other odd-count children blue. Again its red count is exactly one. If the parent edge is blue and there is no odd-count child, all connecting edges are background and its profile is (0,1). All child interfaces are satisfied.

This proves both guarantees, including leaves (an E leaf accepts background; an O leaf accepts either marker).

**Even root.** Now take any tree with an even-degree vertex and root it there. The root has even t. Apply the E step with a fictitious background parent edge, which contributes nothing to either marker count. Erase that fictitious edge. The resulting actual edge coloring gives E and O profiles on the two full bipartition parts. Section 2 proves the cross-pair property. The construction is linear: orient the tree from the root, compute each child count, then visit vertices once top-down and assign each child edge as above.

## 4. Every cyclic connected bipartite graph has a suitable spanning tree

Take any spanning tree T of a connected simple bipartite graph G. If T has an even-degree vertex, use Section 3. Otherwise all T degrees are odd. If G has a non-tree edge uv, add uv to T and remove any tree edge on the unique u-v path. The result T' is a spanning tree. Since G is simple, the removed edge is not the same unordered endpoint pair as uv; the symmetric difference of their endpoint sets is nonempty. Exactly the vertices in that symmetric difference change degree parity, so T' has an even-degree vertex. (The endpoints of the removed and added edge may share one vertex; the argument still gives two parity changes.)

Apply Section 3 to T'. Its bipartition is the bipartition of G, up to swapping sides, because T' is a spanning connected subgraph. Place every edge of G outside T' into the background. Every marker count is unchanged; every edge of G joins an E vertex to an O vertex. Thus Section 2 gives the required primitive differences on every edge, and even on all cross pairs. A spanning tree, search for one non-tree edge, its tree path and the one exchange all take linear time.

## 5. The remaining trees: a self-contained construction

For an all-odd tree it is enough to use the Director's established [unit-coordinate shaped-profile construction](uniform-tree-and-exact-count-director.md), exact blob e903d0ed98c504a40d7670abecba33b5a074b638. For completeness, here is the argument, with all three coordinates including background.

Root at any nonleaf. Call a profile shaped if it has a zero coordinate or two distinct singleton coordinates. At root degree d use (1,1,d-2). Its leaf children are safe, since regardless of incoming label at least one singleton lies outside that label. At a nonleaf child of degree d>=2 with incoming color c, let u denote its parent's shaped profile (u_c>0). If u has a zero coordinate z, necessarily z!=c; give the child counts 1 at c and z and d-2 at the remaining coordinate. The parent-child difference at z is exactly one. The child has two singleton coordinates, so all its possible leaf children are safe. If u has no zero, choose a singleton z!=c (there are two); give the child count 1 at c, zero at z and d-1 at the remaining coordinate. The parent-child difference at z is again exactly one. Every outgoing edge now has the remaining color, and c gives a singleton differing by one from every leaf child's count. In either case allocate the outgoing edges according to the profile minus the actual incoming edge. This makes the induction consistent and gives a unit difference on every tree edge. It is linear time and applies to all trees of order at least three.

Apply the appropriate algorithm separately to each component, retaining the same three class names. Sharpness: for the three-leaf star, in any two-class partition the center's degree-count parity vector has odd total, hence is either (1,0) or (0,1). The corresponding class must occur on an edge, whose leaf has exactly that vector. No binary partition is robust. Thus the theorem is sharp.

## 6. Exact cross-pair characterization on trees

If the tree has an even-degree vertex, Section 3 suffices. Suppose all its degrees are odd and all leaves are in one part B. Root at any B vertex. Every A vertex has degree at least three, and, being nonroot, at least two B children. At each A vertex color two distinct child edges red and blue and every other edge background. The choices use distinct children because each child has a unique parent. Each A has profile (1,1), and each B has (0,0), (1,0) or (0,1), yielding a unit marker difference on every cross pair.

Conversely, suppose T has all degrees odd and at least one leaf in each part. Handshaking gives |V| even, hence the tree has an odd number of edges. Since each part's degree sum equals this number and every degree is odd, both parts have odd cardinality.

Assume a cross-pair robust two-marker partition exists. Reduce its marker profiles modulo 2 in F_2^2. The two sets of profiles on the two parts must be disjoint; their sums over the vertices of each part are equal because every edge contributes the same marker vector at its two endpoints. If both sets contained at least two distinct profiles, they would be complementary two-element sets. A nonzero linear functional on F_2^2 constant on one pair is constant with the opposite value on the other. The odd part sizes would make the two sums differ under that functional, contradiction. Thus one part, call it A, has a single profile x, and every B profile is different from x. Since A contains a leaf, x is one of the three allowed edge vectors 00,10,01; write y,z for the other two. The fourth vector x+y+z=11 is not an allowed edge vector.

Root T at an A vertex. Every nonroot vertex has an even number of children. Induct bottom-up: every nonroot A has parent-edge vector x, and every nonroot B has parent-edge vector different from x. For an A vertex, the child-edge vectors by induction lie in {y,z}; their even-length sum is either 0 or y+z, so to make total x the parent vector must be x or x+y+z, the latter unavailable. For a B vertex, all child edges have vector x, and their even number sums to zero, so its parent vector must differ from x. These arguments include leaves. At the root A, the odd number of child vectors from {y,z} sums to y or z, not x, contradiction. Thus no such cross-pair robust two-marker partition exists. This proves the iff characterization.

## 7. Relationship to previous work and verification

The unrestricted bound above resolves the companion question left open by A62 (R<=4 generally; R<=3 under parity/factor restrictions) and supersedes the bipartite sufficient-condition scope of A14's [first checkpoint](half-square-transport-agent14.md). The exact one-double factor characterization, biregular binary-optimum results and other nonoverlapping information there remain valid. The general nonbipartite partial-2-tree robust question is not resolved by this theorem, and the graph-specific exact R=2 question is also not resolved. The original Anholcer–Cichacz P3.4 was already verified in its effective algorithmic reading: no duplicate original count is claimed. This is a complete new internal companion candidate, subject to independent review and external priority.

The [Lean proof](../sims/CrossPalette14.lean) (Lean 4.36.0-rc2) establishes the unbounded rooted-tree interface theorem on a nested inductive tree with list-valued children, a mutually inductive consistent edge-color certificate, and compatibility of the primitive integer profile differences. The seven named declarations include allTrees and evenRoot and have only propext, Quot.sound and (where used by Std) Classical.choice; no sorryAx. The dummy background root label affects neither marker count. The passage from ordinary graph to rooted tree, spanning-tree exchange, exact cross-pair obstruction and the prior all-odd tree fallback are proved analytically above; they are not claimed as separate Lean graph-library theorems.

The [literal constructive checker](../sims/unrestricted_bipartite_agent14.py) constructs actual edge partitions and recomputes incidence counts and gcds, exhausts nonisomorphic trees through order 18 (with literal brute-force cross-pair feasibility through order 10), all connected labeled bipartite 3x3 and 3x5 graphs, and seeded larger random connected bipartite graphs. It also checks the spanning-tree exchange path and the stronger all-cross-pair property whenever claimed. Run with `python unrestricted_bipartite_agent14.py --full`. Computation is supporting evidence, not the proof.

Exact local replay: PASS trees=205002, literal_cross_iff=199, labeled_bipartite=14426, seeded=1350, swaps=1518. Lean exit 0. Immutable evidence: checker blob `0963ed45f41521df878c93e455c38203f5a8aa8d`, Lean blob `5f65b7ce6e50deb1285798998d95195fd15fa3a2`; both match locally tested bytes.
