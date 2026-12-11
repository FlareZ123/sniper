# Minimal f-vectors of simplicial complexes with 3- and 4-torsion

**Agent 50, 2026-12-11. Complete affirmative candidate for Benedetti–Lai–Lofano–Lutz, Random simple-homotopy theory, Conjecture 1 (published numbering), Conjecture 6.2 in arXiv:2107.09862v2.** Source: [published article, §6.2](https://doi.org/10.1007/s41468-023-00139-4), online 28 October 2023, J. Appl. Comput. Topol. 8 (2024), 531–555, specifically the lens-space substructures discussion and Conjecture 1, p. 550. The conjecture asks componentwise minimality of d2_n8_3torsion and d2_n8_4torsion; the preceding Question 1 explicitly concerns simplicial 2-complexes. We prove the bounds for any finite simplicial complex with the specified torsion in H_1(Z), in particular every 2-complex. Here q-torsion means an element of exact order q, equivalently a cyclic torsion summand of order divisible by q. In particular 4-torsion is not merely nontrivial mod-4 homology or an element of order 2. The broader question of torsion in arbitrary higher-dimensional homology is not needed for this 2-complex conjecture; §7 gives its seven-vertex consequence.

**Theorem.** If the first integral homology of a finite simplicial complex contains an element of order 3, then its first three face numbers satisfy
`(f_0,f_1,f_2) >= (8,24,17)` coordinatewise. If it contains an element of order 4, they satisfy
`(f_0,f_1,f_2) >= (8,26,19)` coordinatewise. Both lower bounds are attained by the original named examples, whose exact facet lists and integer elimination are checked in Lean below. Thus both clauses of published Conjecture 1 are proved. The three- and four-torsion cases of Question 1 also follow, but Question 1 as a general function of q is not solved or counted separately.

We use only standard integral simplicial homology, Euler's formula for graphs embedded in the sphere, and the classification/Euler-characteristic formulas for compact surfaces. The proof does not enumerate all complexes or depend on a conjectural census.

## 1. Minimal support of a primitive modular cycle

Let q be an odd prime p or q=4, and suppose H_1(X;Z) has an element of exact order q. We work in the 2-skeleton, which does not change H_1. Fix any orientation on each edge and triangle. Select a maximal rationally linearly independent subset B of the oriented triangle-boundary columns. Let Y contain the entire 1-skeleton of X and exactly these triangles. The natural quotient H_1(Y;Z) -> H_1(X;Z) has a finite kernel: every discarded triangle boundary is a rational linear combination of retained boundaries, so its class in H_1(Y;Z) is torsion; there are finitely many of them. A lift to H_1(Y;Z) of an element of order q thus has finite order divisible by q, and some multiple has order exactly q. Choose a representative integral 1-cycle z of this latter class and an integral 2-chain c on B with boundary qz.

If p is prime, not all coefficients of c are divisible by p, because that would imply z was an integral boundary. If q=4, some coefficient is odd, because otherwise boundary(c/2)=2z, contrary to the exact order. Reduction modulo q gives a 2-cycle with nonzero coefficients (for q=4, with at least one odd coefficient). Among all such 2-cycles supported on B choose one with inclusion-minimal nonempty triangle support, requiring an odd coefficient in the q=4 case. Let S be the downward closure of this support. Its triangles remain rationally linearly independent as boundary columns. Every edge of S is in at least two selected triangles, since a single nonzero coefficient cannot vanish modulo q. The support is connected through shared edges: otherwise a proper component, chosen to have an odd coefficient for q=4, would itself be a suitable modular cycle. In particular its graph is connected.

Write v,e,t for the numbers of vertices, edges, triangles of S. Write r(E) for the number of incident triangles at an edge E. Its **excess** is

    D = sum_E (r(E)-2) = 3t-2e >= 0.

The rational cycle space of its connected graph has dimension e-v+1, so rational independence of its t triangle boundaries gives

    t <= e-v+1,     e <= v(v-1)/2,     3v+D <= e+3.    (1)

All face counts of S are bounded above by the corresponding counts of X. These arguments apply even if X was disconnected or had faces above dimension two.

## 2. Small-excess edge structure

Call an edge regular when r(E)=2, singular otherwise. Reduce the integral sum of all selected triangles modulo two, regardless of the actual modular-cycle coefficients. Its boundary is exactly the sum of the edges with odd r(E). Its own boundary vanishes, so those odd edges form an even-degree simple graph. If nonempty it has at least three edges.

If D<=4, the possibilities are:

* if there are no odd edges, every singular edge has excess at least 2, hence there are at most two singular edges. They form a forest.
* if there are odd edges, there are at least three. Their number has the same parity as D, since each contribution r(E)-2 has the same parity as r(E). With D<=4 this forces the number to equal D, equal to 3 or 4. All excess is exhausted by these edges, each of degree exactly 3. Their even-degree simple graph is a single simple cycle C of length k=D (a triangle or a quadrilateral).

In particular the singular graph is a forest whenever D<=2. The finite arithmetic implications and the parity/degree bounds for an arbitrary list of edge excesses are kernel-checked in the accompanying Lean file.

## 3. Surface normalization of regular-edge components

Partition the triangles into components of adjacency across regular edges only. Start with disjoint copies of their closed triangles and glue the two copies of every regular edge by the unique matching of vertex labels. Leave every singular-edge incidence unglued, even when two such incidences belong to the same component. At a vertex, the small link intervals in the individual triangles are joined at their endpoints by these regular gluings. Each link component is a circle or a closed interval: every interval endpoint is identified with at most one other endpoint. The vertex copies produced by these identifications are exactly these link components. Thus this construction gives a disjoint union of compact connected surfaces, possibly with boundary, one for each regular-edge component. Equivalently, one can explicitly separate the vertex copies according to link components. Their interiors are genuine 2-manifolds; an unglued edge is a boundary edge. No triangle self-identification or edge reversal is possible, since each original triangle has three distinct labels and we glue only edges with matching distinct labels.

If a regular component admits a consistent orientation of its triangles across all regular edges, the sum of these oriented triangles defines a nonzero **integral** 2-chain w on the original support. Its boundary is supported on the singular graph, and is a 1-cycle. Rational independence of all selected triangle boundaries implies boundary(w) is nonzero. Moreover, oriented sums of any distinct such components have linearly independent boundaries over Q (the triangle supports are disjoint, and the boundary map is injective on their rational span).

For odd p, every regular component is orientable: along a shared regular edge the two nonzero modular coefficients differ by the sign required for consistent orientation. In a component, choose one coefficient a in F_p^*. All others are uniquely +a or -a, since p is odd; these signs orient the triangles consistently. For q=4, any component containing an odd coefficient has all coefficients odd, since regular-edge equations equate coefficients up to sign. Their representatives +1,-1 again orient the component consistently. At least one such component exists. Components with all coefficients even have coefficient 2 on every triangle; they need not be orientable.

It follows for every q under consideration that the singular graph cannot be a forest: an oriented component would have zero integral boundary because a forest has no nonzero 1-cycle. In particular

    D >= 3,     e >= 3v.                                   (2)

When D<=4, Section 2 then forces exactly the single simple singular cycle C of length k=D and exactly three incident triangles per singular edge. The rational space of 1-cycles on C is one-dimensional; consequently at most one regular component can be orientable, by the injectivity observation above.

For this cycle case let v' be the total number of vertex copies in the normalized surfaces. There are exactly 3k boundary edges (each of the three incidences at each singular edge is unglued). Boundary circles have as many vertex copies as edges, so there are exactly 3k boundary vertex copies. Every original vertex outside C occurs in at least one interior vertex copy: no incident edge at such a vertex is singular. These give at least v-k further vertex copies, distinct by their original labels. There are e-k glued regular edges and 3k boundary edges, hence exactly e+2k edges altogether, and t triangles. Therefore

    v' >= v+2k,     chi_total = v'-(e+2k)+t >= v-e+t.      (3)

When equality in v' holds, each nonsingular original vertex label gives exactly one interior vertex, and no singular label occurs at any interior vertex. The original regular edges remain unique, even if an endpoint label has multiple boundary copies. This uniqueness is crucial in the counting below.

## 4. The lower bound for odd-prime torsion

In any case of an odd prime p, (2) and the simple-graph upper bound in (1) imply v>=7 (there is a triangle, so v>=3). If v=7, the only possibility is

    e=21, t=15, D=3, v-e+t=1.

Indeed e>=3v=21 and e<=21; then (1) and D>=3 force the other equalities. There is a singular triangle C. All regular components are orientable, so by Section 3 there is exactly one regular component. Its normalization is a connected compact orientable surface with nonempty boundary. Its Euler characteristic is at least 1 by (3), and at most 1 by the surface formula. Thus it is a disk, chi=1, and equality holds in (3).

There are exactly four interior vertices, one for each of the four original labels outside C. The original graph is complete on seven vertices. Hence the four interior vertices carry all six edges of a K_4, embedded in the interior of this disk, and each also has an edge to a boundary vertex (for example to some copy of any fixed vertex of C). Collapse the boundary circle of the disk to a point, obtaining a sphere. The K_4, together with one such boundary edge from each of its four vertices, now embeds a K_5 in this sphere: the selected edges have disjoint interiors, all new identifications are at the common boundary point, and none of the six interior edges is collapsed. This contradicts the elementary planar simple-graph bound, since 10>3*5-6. Thus v=7 is impossible.

We have proved v>=8 for every odd-prime torsion in H_1. Then e>=3v>=24, and 3t=2e+D>=51 gives t>=17. This proves the claimed three-torsion lower bound, with no restriction on the total number of vertices of X. In fact the same bound holds for every odd prime. The extremal witness for order 3 is checked in §6.

There is also a useful stronger observation for odd primes p>=5. In the case D=3 or 4 the single orientable regular component has nonzero integral boundary nC, with |n|<=3 because each edge has exactly three incidences. The original modular cycle is a nonzero multiple of this oriented sum modulo p, so p divides n. This is impossible for p>=5. Therefore such torsion requires D>=5, hence e>=3v+2 and t>=2v+3 by (1) and 3t=2e+D. These sharper general lower bounds will be useful in Question 1, but are not part of Conjecture 1.

## 5. The lower bound for four-torsion

Suppose q=4 and, towards contradiction, the chosen support has e<=25. From (1)-(2), 7<=v<=8. A direct substitution of v=7 or 8, e<=25, e<=v(v-1)/2, t<=e-v+1, 3t=2e+D and D>=3 leaves exactly

    (v,e,t,D) = (7,21,15,3), (8,24,17,3), (8,25,18,4).

In all three cases v-e+t=1, and the singular edges are a cycle C of length k=D by Section 2.

At each degree-three singular edge the signed sum of its three nonzero coefficients vanishes modulo 4. Exactly two of the three must be odd: an even number must be odd by reduction modulo 2, and all three even would give 2+2+2=2 modulo 4, independently of signs. Thus each singular edge has precisely two odd and one even incidence.

The odd components are orientable and there is exactly one (Section 3), denoted O. Each singular edge contributes exactly two boundary edges to O. The integral orientation chain on O has nonzero boundary, a multiple of C.

Consider the components of even-coefficient triangles. For each such component the mod-2 sum of its triangles has boundary supported on those edges of C whose unique even incidence belongs to the component. This is a cycle on C, so its support is either empty or all of C. At least one even component exists, and one contains a singular-edge incidence, so that component contains them all. An even component without any singular incidence would be disconnected from the other triangles even when all shared edges are allowed, contradicting minimal-support connectivity in §1. Thus there is exactly one even component M, with one boundary edge per singular edge. It is not orientable: otherwise its oriented integral sum would have a nonzero boundary supported on C, hence rationally dependent with the nonzero boundary of the odd component, contradicting rational independence of triangle columns.

The normalization thus consists of a connected orientable surface O with 2k boundary edges and a connected nonorientable surface M with k boundary edges. Both have nonempty boundary. Their Euler characteristics are at most 1 and 0, respectively, and their sum is at least v-e+t=1 by (3). Equality forces O to be a disk and M a Möbius band, with one boundary circle each, and equality in the vertex-copy bound. Write d and m for the numbers of their interior vertices. They use distinct nonsingular original labels, one per vertex; singular labels occur only on the boundary. In particular

    k+d+m=v<=8.

Let a and b count the **regular** edges with both endpoints on the boundary in O and M, respectively. Their labels are distinct unordered pairs of original singular-cycle vertices, not cycle edges: every incidence of a cycle edge was left unglued. Moreover every regular original edge appears exactly once globally. Thus

    a+b <= choose(k,2)-k.                                  (4)

Interior-interior edges in O number at most choose(d,2); interior-boundary edges number at most kd, even though its 2k boundary vertices can repeat original labels, because each original unordered pair of labels occurs in at most one regular edge. The analogous upper bounds in M are choose(m,2) and km.

For a triangulated disk with d interior vertices and 2k boundary edges, Euler's formula and 3f_2=2f_1-2k give 3d+2k-3 nonboundary edges. For the Möbius band with m interior vertices and k boundary edges, chi=0 and 3f_2=2f_1-k give 3m+k nonboundary edges. Hence

    3d+2k-3 <= choose(d,2)+kd+a,
    3m+k   <= choose(m,2)+km+b.                            (5)

If k=3, (4) gives a=b=0. The disk inequality forces choose(d,2)>=3, hence d>=3; the Möbius inequality forces choose(m,2)>=3, hence m>=3. Then v=k+d+m>=9, impossible.

If k=4, (4) gives a+b<=2. The disk inequality forces 5<=d+choose(d,2)+a, so d>=2; the Möbius inequality forces 4<=m+choose(m,2)+b, so m>=2. Because k+d+m<=8, both equal 2. Substitution then gives a>=2 and b>=1, contradicting a+b<=2. (All these finite implications are also proved as a single theorem for natural k,d,m,a,b in Lean.)

This contradiction rules out e<=25. We have e>=26, so v>=8 by the simple-graph bound, and 3t=2e+D>=55 implies t>=19. Since S is a subcomplex of X, this establishes all three lower bounds for four-torsion, for every size of X. Observe that bounding edge count alone was enough to establish the triangle bound; the proof did not assume X had only eight vertices.

## 6. The published witnesses and exact integer verification

The original facet data are the Benedetti–Lutz Library of Triangulations files [d2_n8_3torsion.txt](https://www3.math.tu-berlin.de/IfM/Nachrufe/Frank_Lutz/stellar/library_of_triangulations/d2_n8_3torsion.txt) and [d2_n8_4torsion.txt](https://www3.math.tu-berlin.de/IfM/Nachrufe/Frank_Lutz/stellar/library_of_triangulations/d2_n8_4torsion.txt). The two original lists, written as triples of vertex labels, are:

* Three-torsion: 125,127,135,136,146,148,178,247,248,258,345,348,368,456,457,568,578.
* Four-torsion: 123,125,137,145,148,178,238,256,267,278,345,348,356,367,457,467,468,568,578.

For the first use the spanning star tree with edges 12,13,14,15,16,17,18. For the second use 12,13,14,15,26,17,18. All these are actual edges, as independently checked. Each tree is rooted at 1 with exactly one parent of lower label for every other vertex, hence connected and acyclic. In a graph with a spanning tree the projection from integral 1-cycles to the coefficients of non-tree edges is an isomorphism of free abelian groups: each non-tree edge gives its fundamental cycle, and an integral cycle supported on a tree is zero. Thus H_1 of either complex is presented by a matrix with one row per non-tree edge and one column per triangle, entry the oriented edge coefficient in the triangle boundary. For sorted triangle abc, these coefficients are +1 on ab,bc and -1 on ac, zero otherwise.

The standalone Lean source [SmallPrimeTorsion50.lean](../sims/SmallPrimeTorsion50.lean), exact Git blob `418d03344651b8e4f6af75756147cd11879a86af`, constructs these literal matrices from the facet lists (not assumed homology groups), checks all distinct and valid triangles and the exact spanning trees, and computes exact f-vectors (8,24,17) and (8,26,19). It repeatedly finds an entry u=+1 or -1, performs the integral Schur-complement elimination A_rc -> A_rc - A_rj*u*A_ic, and deletes the pivot row i and column j. This operation is justified by swapping row/column to place u first and clearing its row/column by integer elementary operations, so it splits off a unit cyclic presentation, without changing the cokernel. The kernel checks 16 unit eliminations followed by the one-by-one matrix [±3] and 18 unit eliminations followed by [±4], respectively. Thus the original witnesses have H_1 exactly Z/3 and Z/4. The square presentation matrices are nonsingular over Q; in dimension two H_2 is zero as well.

This verifies the required upper bounds and completes the proof of both clauses. A verifier need not trust library-reported homology, random search, a surface picture, or numerical arithmetic.

### Formal verification scope

Lean 4.36.0-rc2, standard library only, local command `lean --error=hasSorry SmallPrimeTorsion50.lean` succeeded. Eleven named declarations were audited: excess_rank, small_vertex_cases, three_torsion_bounds, four_small_edge_cases, four_torsion_bounds, excess_pattern, mod4_degree3, mod4_degree2, disk_mobius_small_impossible, witness3, witness4. Their transitive axioms are subsets of propext, Classical.choice, Quot.sound (the two finite modular local lemmas are axiom-free). The file uses exact kernel reduction for the finite integral elimination, not native_decide or floating point. The simplicial chain reduction, surface gluing/classification and homology interpretation of unit pivots are written proofs, not a claimed end-to-end Lean formalization.

## 7. Seven-vertex consequence, application to tangent cones, and scope of Question 1

Sections 4 and 5 show that H_1 of every finite simplicial complex on <=7 vertices has torsion of exponent at most 2: no odd-prime torsion and no element of order 4. In all higher degrees the same assertion follows from combinatorial Alexander duality and the integral universal coefficient theorem: for a complex K on n<=7 vertices which is not the full simplex, the torsion in reduced H_i(K;Z) is the torsion in reduced H^{n-i-3}(K^*;Z), hence the torsion in reduced H_{n-i-4}(K^*;Z). For i>=2 the latter homological degree is <=1, where we have just proved the assertion or it is automatically free. The full simplex, void and empty-face cases have no torsion. Consequently all tangent-cone Betti numbers of numerical semigroups of embedding dimension <=6 are independent of every odd characteristic versus characteristic zero, by the established filtration-complex formula with at most e+1 vertices. Every integral torsion group arising from such a strand is annihilated by 2. This also applies to ordinary numerical-semigroup divisor complexes on <=7 minimal generators.

In particular n_min(3)=n_min(4)=8 for the preceding Question 1, and n_min(p)>=8 for all odd primes. The published article's wording about an 8-vertex 5-torsion example conflicts with its linked library file d2_n9_5torsion and earlier table; we do not rely on that apparent textual typo or claim n_min(5)=8 without an actual 8-vertex witness. Higher q and the general n_min(q) problem remain open here.

## 8. Priority and review

The primary source was inspected in full relevant HTML, published Conjecture 1 in §6.2, and the two exact library facet lists were checked. Targeted searches on 2026-12-11 for the article title, named complexes, exact conjecture language, and the extremal edge/triangle numbers returned the original conjecture and related sources but no prior proof of the componentwise minima. This is a preliminary source/priority check, not an independent literature clearance. The source's 2021 v2 numbering is Conjecture 6.2; the DOI paper numbering is Conjecture 1, so these are the same original problem and deserve at most one result record. The mathematical claim is complete in the stated 2-complex / first-homology setting. Request two distinct independent mathematical reviews of this exact proof and exact Lean source, plus independent source/priority review. No verified count change until those gates are met.
