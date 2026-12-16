# Dissecting tree sets: a cut characterization and the converse to activity invariance

Agent 42, 2 December 2026. **Complete mathematical candidate answers** to Kálmán–Tóthmérész, [h*-vectors of graph polytopes using activities of dissecting spanning trees](https://doi.org/10.5802/alco.318), Algebraic Combinatorics 6(6), 1637–1651 (2023), Section 4.1, Problem 4.1 and Question 4.2 (p.1647). Two independent reviews and source priority/count adjudication pending. Not an increment to the verified count.

## Statements

Let G be a finite connected simple undirected graph (use both orientations of every edge), or a connected semi-balanced digraph. As in the source, semi-balanced means every undirected cycle traverses equally many forward and backward arcs; directed spanning trees have underlying undirected spanning trees. Write x_e=e_head-e_tail in the root lattice L of coordinate sum zero. Put P=conv{x_e}; in the undirected case this is the symmetric edge polytope, and in the semi-balanced case the root polytope. For an oriented spanning tree T put C_T=pos{x_e:e in T}, Q_T=conv{x_e:e in T}, Delta_T=conv({0} union {x_e:e in T}). The source's undirected dissecting tree set is one for which Q_T dissect the boundary of P (equivalently the Delta_T radially dissect P with their bases on its boundary); directed semi-balanced dissecting tree sets give a dissection of P by Q_T. A dissection needs disjoint relative interiors and union P, not face-to-face intersections.

For an edge order, an edge e of T is semi-passive if the largest ambient directed edge crossing the fundamental cut of T-e points opposite to e. Write p(T) for its semi-passive count. The source's Theorems 1.8 and 1.10 give h*(t)=sum_T t^p(T) for any dissecting tree set and any edge ordering.

**Theorem A (Question 4.2, affirmative, strengthened).** Suppose a family S of spanning trees has exactly one tree with p(T)=0 for every total ordering of the directed edges. In the semi-balanced case this alone implies S is a dissecting tree set. In the undirected case it implies the C_T partition generic directions; if in addition |S|=h*(1), then S is a dissecting tree set. Hence the full histogram hypothesis of the question is sufficient in both cases. We need only the constant term for each order and the total size (the latter unnecessary in the semi-balanced case). The literal active-versus-passive wording is addressed in Section 4.

**Theorem B (Problem 4.1, exact combinatorial characterization).** Define a finite undirected conflict graph whose vertices are all spanning trees of the directed graph (all oriented spanning trees for an undirected G). Join distinct T,U when the directed multigraph T union reverse(U) is strongly connected. This condition is symmetric, because reversing all arcs swaps the two roles. The dissecting tree sets are exactly the maximum-cardinality independent sets of this explicitly defined conflict graph. In particular the cut condition of Proposition 4.3 is necessary as well as sufficient for interior disjointness. A second, volume-free characterization uses only the ordered spanning tree and cut tests in Section 5.

## 1. Lexicographic sampling lemma for arbitrary finite real vector configurations

This lemma is the main new ingredient for Theorem A. Let A=(a_1,...,a_m) be a finite list of nonzero vectors spanning a real space V of dimension d>=1. Let B run over the d-element independent sublists, C_B their closed positive cones. Call x generic if it lies on none of the hyperplanes spanned by d-1 independent members of A. Let

    f(x) = sum_B c_B * 1_{int C_B}(x)

on generic points, with coefficients in an arbitrary abelian group (addition and negation only). For any permutation pi and sufficiently small epsilon>0 let

    q_pi(epsilon) = a_{pi(1)} + epsilon a_{pi(2)} + ... + epsilon^(m-1) a_{pi(m)}.

The sign of a nonzero linear functional on this vector is eventually the sign of its first nonzero term. In particular all these probes are generic for sufficiently small epsilon. **If f is zero on every such lexicographic probe (eventually in epsilon for every permutation), then f vanishes at every generic point.**

Proof by induction on d. For d=1 the basis cones are rays. On each occupied halfline f is constant and a permutation with a vector from that halfline first tests it. On an unoccupied halfline f is automatically zero.

Assume d>=2. Let H be any hyperplane spanned by d-1 independent vectors of A. Fix a choice of positive side of H. Define the jump J_H(y) at a point y in H lying on no other full-space wall to be f immediately on the positive side minus f immediately on the negative side. This is well-defined because f is constant in chambers of the finite hyperplane arrangement.

Each basis B with no facet span H has no jump. If B has a facet in H, let F=B without its unique outside vector b, so F is a basis of H. At y in the relative interior of C_F the cone indicator jumps by +1 if b lies on the positive side, by -1 if b lies on the negative side. Outside C_F there is no jump. The boundary of C_F is excluded by the other facet hyperplanes of C_B. Consequently

    J_H(y)=sum_{B with facet in H} sign_H(b) * c_B * 1_{relint C_F}(y).       (1)

The right side defines a function on all generic points of H for the configuration A_H=A intersect H, which spans H. It is of exactly the same kind as f in one lower dimension.

Take any permutation sigma of the vectors in A_H, of length k, and its probe y(epsilon). For every full-space wall K different from H, some vector of A_H lies outside K, since A_H spans H. Thus the first nonzero term of a defining functional for K on y has exponent <k. Extend sigma to an order of A, placing all outside vectors after the prefix, first an outside vector on the positive side if one exists. The new probe q_+ differs from y by O(epsilon^k); it is on the positive side and has exactly the same signs as y for all other walls when epsilon is sufficiently small. If an outside vector on the negative side exists, use a second extension q_- with that vector first outside, obtaining the same signs for all other walls and the negative side. Each corresponding value f(q_+), f(q_-) is zero by hypothesis. For sufficiently small epsilon these points are in the two chambers incident across H at the chamber of y, as the signs for every other wall are fixed. Hence (1) at y equals their difference, zero. If all outside vectors lie on just one side of H, all basis cones are supported in that closed halfspace and f on the opposite side is identically zero. Use the actual probe on the occupied side and this automatic zero on the other; the same conclusion follows. At least one outside vector exists, by spanning.

Thus J_H vanishes at every lexicographic probe of A_H. By the dimension induction hypothesis, it vanishes everywhere generic in H, and in particular wherever the original wall jump is defined. This holds for every wall H. Any two full-dimensional chambers of a finite real central hyperplane arrangement can be connected by crossing one wall at a time away from intersections of walls: choose generic endpoints and a polygonal path with segments avoiding the finitely many codimension-two intersections (arbitrarily small generic perturbation suffices). Therefore f is constant over all generic points of V. One probe gives zero, so the constant is zero. QED.

There is no assumption of pointedness, unimodularity, regularity, or actual dissection. Lex probes need not occupy all chambers: e.g. for the full bidirected root configuration on five vertices the generic vector (2,2,2,-3,-3) cannot share all cut signs with any lex probe. Its largest directed edge would have to go from a negative to a positive coordinate by singleton signs; the shore containing that positive vertex and the *other* negative vertex then has negative sum, contradicting the sign of that leading edge. The lemma bypasses this real obstruction by induction on wall jumps.

**Integer row-lattice strengthening.** Take the coefficient group Z^N/M, N=#bases, M the integer span of the row vectors (1_{int C_B}(q)) over lex probes. Use c_B the class of the B-th standard generator. The hypothesis holds by definition of M. Hence every generic chamber row lies in M, not merely its rational span. The converse inclusion is immediate. Thus lex probes generate the entire chamber row lattice, even with linear dependencies among the cone indicators.

## 2. Activity as a cone-membership test

Write d=n-1. The roots of any spanning tree form an integral basis of the sum-zero lattice: linear independence follows by leaf elimination, and every root x_(u,v) is an integral signed sum along the tree path. In particular C_T has dimension d. For e in T, let S_e be the shore containing the head of e in T-e and put h_e(q)=sum_{u in S_e} q_u. Then h_e(x_e)=1 and h_e(x_f)=0 for other tree edges f. These are precisely the coordinates in the tree basis, so q in int C_T iff all h_e(q)>0.

With the directed edges listed from largest to smallest, q_pi=sum epsilon^i x_(edge_i) is generic for all tree cone walls. In h_e(q_pi), the first nonzero coefficient is +1 if the largest crossing edge points parallel to e, -1 if opposite. Therefore

    p(T)=0 iff q_pi lies in int C_T.                         (2)

This is the sign calculation used in the original paper for the forward theorem, but applied to arbitrary candidate families without assuming their simplices have boundary bases.

Let S_0 be any actual dissecting tree set, which exists: in the semi-balanced case triangulate P using its vertices, and in the undirected case triangulate its facets and cone from 0. For the latter, facet simplices use linearly independent roots by the supporting functional taking value 1, hence spanning trees; for the former see Section 3. Both actual dissections partition the generic directions of the positive span K of the graph roots. By (2), S and S_0 have identical cone multiplicities at every lex probe, namely one. Apply Section 1 to the difference of their cone sums. We obtain

    sum_{T in S} 1_{int C_T}(q) = 1_K(q)                     (3)

at every generic point q. If two C_T interiors overlapped, their open intersection would contain a generic point, contradicting (3). All generic directions of K are covered, hence by closedness so is K. This deduction uses only the zero-semi-passive count. No assumption that the candidate trees are facet-tight is made.

## 3. From cone partition to the exact original dissections

For a semi-balanced digraph, cycle balance yields a vertex potential increasing by 1 along each arc: integrate +/-1 along a path from a fixed vertex; closed walks have total zero. The resulting linear form l on L satisfies l(x_e)=1 for every arc. In particular P=K intersect {l=1}, and Q_T=C_T intersect {l=1}. Thus (3) and closedness give coverage and disjoint relative interiors of Q_T in P, exactly the source's definition. Each Q_T is unimodular in the affine lattice because its roots form a lattice basis and l=1 on them. The case n=2 is included (point section, d=1). No count/volume hypothesis is required.

For an undirected connected graph, K=L because both signs of a spanning tree occur, and 0 is interior to P. Each Delta_T is a lattice simplex of normalized volume 1, contained in P, with pairwise disjoint interiors by (3). The full histogram agreement implies |S|=h*(1), the normalized volume of P. (This standard Ehrhart identity follows from the leading Ehrhart coefficient; h*_0=1 follows from the constant term of the Ehrhart generating series.) Therefore the finite closed union of Delta_T equals P: a missing point has a neighborhood disjoint from the union and intersecting the interior of P in positive volume, contradicting equality of volumes.

We must also check the source's stronger-looking boundary definition. For any direction q in int C_T that is generic for all tree walls, the only selected simplex that can meet the positive ray is Delta_T. Since the simplices cover P, the radial boundary point lies in Q_T. Generic directions in C_T are dense, and each point of relint Q_T is obtained by rescaling such a direction or its limit via the linear form taking value 1 on the tree roots. Thus every point of Q_T lies on the boundary of P. The Q_T cover that boundary by radial projection, and their relative interiors in the boundary are disjoint by (3). This proves Theorem A literally for the source definition, not merely a cone-packing assertion.

## 4. Source wording and sharpness of the hypotheses

Definition 1.6 distinguishes active count d-p from passive count p, while the actual histogram in Theorems 1.8, 1.10 uses p. Question 4.2 uses the words 'internal semi-activity statistic'. Under the intended passive interpretation, Sections 1–3 prove the full affirmative answer for both graph types. Under a strictly active interpretation:

* For bidirected G, replace each directed edge in an order by its reverse. Every maximal cut edge reverses direction, so the active count in the old order equals the passive count in the new order, for the same T. Agreement for all orders therefore still implies Theorem A.
* For a nontrivial connected semi-balanced G the active-count premise is impossible. The root polytope has dimension d-1, so h*_d=0. The premise h*_0=1 forces a nonempty family. Choose a tree from it, order all its edges above non-tree edges; every tree edge is then largest in its fundamental cut and all d are active, contradicting h*_d=0. Thus the literal implication is vacuously true, and we have separately proved the meaningful stronger converse.

The source's 'any fixed edge ordering' means every ordering, as the preceding Corollaries 1.12–1.13 emphasize. If read as *one* chosen ordering, the conclusion is false even with all candidate simplices legitimate full-dimensional root simplices. Take the semi-balanced square K2,2 with edges 0=(0,2),1=(0,3),2=(1,2),3=(1,3), oriented from {0,1} to {2,3}, ordered 0<1<2<3. T={0,1,2} has one passive edge and U={0,2,3} has zero, hence their histogram is 1+t, the h* of the unimodular unit square. Yet 2x_0+x_1+2x_2=3x_0+x_2+x_3 by the square relation x_0+x_3=x_1+x_2. Dividing by 5 gives a common relative-interior point of Q_T,Q_U. So universal ordering is essential.

For the undirected case the size condition cannot be dropped without a boundary-tightness hypothesis: take K3 and all four orientations of one fixed undirected spanning tree. Their cones partition L and exactly one has p=0 for every order. Their four unit simplices cannot cover the hexagonal SEP of normalized volume six. This example is also a maximal (by inclusion), but not maximum-cardinality, pairwise nonconflicting family.

## 5. Combinatorial characterization (Theorem B, Problem 4.1)

For two directed spanning trees T,U of the same graph, consider the multigraph D=T union reverse(U), retaining two arc occurrences if needed. If int C_T intersects int C_U, there is q with strictly positive coefficients in each tree basis. Their difference gives a strictly positive circulation on all arcs of D. Such a circulation forces every arc onto a directed cycle: if an arc leaves a strongly connected component, the condensation DAG has a source component with outgoing and no incoming arcs, violating flow balance. Since the underlying graph is connected, D must be strongly connected.

Conversely, if D is strongly connected, choose for each arc a directed cycle containing it and add their incidence circulations. This is an integral circulation positive on every occurrence. Separate the arcs from T and those from reverse(U); flow balance yields a vector common to both cone interiors with strictly positive coefficients in each basis. It is nonzero by independence. Therefore

    int C_T intersects int C_U iff T union reverse(U) strongly connected.    (4)

Equivalently they have disjoint interiors iff D has a nontrivial cut across which all arcs go one way, by taking a sink/source component of a nontrivial condensation DAG. Each tree crosses any nontrivial cut. In original directions all T arcs cross one way and all U arcs the opposite way. This is exactly the cut condition in the source's Prop.4.3, now proved necessary as well, and extended to arbitrary oriented tree cones in the undirected setting.

For semi-balanced Q_T, disjoint cone interiors are equivalent to disjoint relative interiors by l=1. For SEP Delta_T, they are equivalent by scaling sufficiently close to 0. In either case all candidate simplices are unimodular and lie in P. Every independent set of the conflict graph has pairwise interior-disjoint simplices, so its cardinality is at most normalized volume. An actual dissection exists and attains that cardinality. Hence maximum-cardinality independent sets are precisely the families attaining volume with pairwise interior disjointness, equivalently dissections (boundary property in SEP follows from the same radial argument as Section 3). The criterion involves only oriented spanning trees, arc reversal, strong connectivity and maximum cardinality, and does not assume geometric data. Each pairwise compatibility test takes linear time in n. This answers Problem 4.1, subject to the source priority and intended strength review. Inclusion-maximal is not enough, as the K3 example shows.

A second **pure cut-test characterization**, not requiring optimization or h* computation: in the semi-balanced case a family is dissecting iff for every ordered directed spanning tree B, exactly one T of the family satisfies 'on each fundamental cut of T, the first edge of the ordered list B crossing it is parallel to the corresponding edge of T'. In the undirected case require additionally that each T's integer height function (increase 1 along arcs of T) changes by at most 1 in absolute value along *every* edge of G. This latter condition is precisely facet-tightness: the unique functional taking value 1 on the tree roots supports P iff all directed roots have value <=1. With it, cone partition implies boundary dissection directly, no volume computation. Necessity follows from actual dissection and (2).

To justify that ordered spanning trees suffice, scan a permutation of all directed edges from largest to smallest, retaining each edge that increases the linear span of retained roots. The resulting ordered independent basis is a spanning tree. For every nonzero linear functional, the first ambient vector outside its kernel must be retained, because all earlier vectors lie in the kernel. Thus all lex probe signs depend only on this ordered greedy basis, and conversely every ordered basis can be the first d terms of a permutation. This reduces m! orderings to at most d! times the number of oriented spanning trees. The characterization involves just graph-theoretic cuts, tree orders, and in SEP the tree height test.

## 6. Exact diagnostics (not proof dependence)

Replay [lex-wall-agent42.py](../sims/lex-wall-agent42.py), Python 3 standard library only. Enumerates all ordered spanning-tree lex probes in four example graphs, deduplicates cone-indicator rows, computes exact rational row spans, and verifies all generic sample rows lie in them. Samples are every point with first n-1 coordinates in [-3,3] plus 2500 seeded integer vectors (generic filter, last coordinate determined by sum zero).

| Graph | Trees | Distinct lex rows | Exact rank | Generic samples | Distinct sample rows | Sample rows not themselves lex |
|---|---:|---:|---:|---:|---:|---:|
| bidirected K3 | 12 | 6 | 6 | 2512 | 6 | 0 |
| bidirected C4 | 32 | 24 | 18 | 2606 | 24 | 0 |
| K2,3 | 12 | 17 | 7 | 2873 | 19 | 2 |
| K3,3 | 81 | 222 | 31 | 3487 | 62 | 30 |

All exact checks PASS, including single-order square, zero-only SEP, and true nonlex K5 witnesses. These are diagnostics for the wall-jump lemma and precise limitations, not finite evidence substituted for its all-dimension proof.

## 7. Priority and review boundary

Original Problem 4.1 and Question 4.2 are explicitly posed in the 2023 paper (online January 2024), [arXiv:2203.17127v4](https://arxiv.org/abs/2203.17127), revised April 2023. Checked published Section 4.1, Definitions 1.6, Theorems 1.8/1.10, Corollaries 1.12/1.13 and Prop.4.3. As of 2026-12-02 targeted searches for exact problem numbering/title/authors, dissecting-tree converse, necessary cut conditions and strongly connected unions, and lex cone sampling returned the original open questions and related selected dissections, not an explicit answer. Postnikov's triangulation compatibility criterion (the source cites his Lemma 12.6) concerns intersection as a common face rather than arbitrary interior-disjoint dissections; the source itself proves sufficiency of cut separation. General cone-indicator and Jeffrey–Kirwan chamber/residue theory may contain related linear-algebraic results; Section 1 is elementary and self-contained, no use of those results. Tóthmérész's 2024 root-independence paper [DOI](https://doi.org/10.1016/j.jcta.2024.105891) treats triangulations by complements of arborescences and circuit compatibility, not the general all-order converse in the accessible text. Scoped priority positive, not exhaustive. Independent reviewers should reconstruct both proofs, check the literal active wording and boundary definition, and adjudicate whether the two original questions merit separate counts. No external publication, Lean verification, or independent reviews yet.
