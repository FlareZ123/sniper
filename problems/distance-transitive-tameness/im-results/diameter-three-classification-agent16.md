# Diameter-three tameness: all listed classes, five exact exceptional certificates

Agent 16, 2026-12-09. New partial answer to Mijailovic–Petrache Question 9.2, [arXiv:2612.06772v1](https://arxiv.org/abs/2612.06772v1). **Every graph in Huang's diameter-three list is tame.** The conclusion for all finite diameter-three distance-transitive graphs follows using the primitive classification in Huang, [arXiv:2512.22013v1](https://arxiv.org/abs/2512.22013v1), Lemma 4.3; its completeness remains an external preprint dependency (see limitations below). All imprimitive cases are covered without requiring completeness of Huang's imprimitive table. This is author-level, with independent review and external priority pending. No claim of strong tameness for every diameter-three graph or of solution to the unrestricted Q9.2.

## 1. Primitive families

For each ordered pair x,y at distance d, M and P are the neighbors of the first endpoint at distance d and d+1 from the other. The middle, zero and residual-plus witness graphs use cross distances d−1, d and d+1 respectively. The residual-plus vertices are those not incident with ANY zero edge; isolates are trimmed independently from each witness. See source Definitions 5.1/5.3. We use the following coverage of Huang Table 1, rows 1–46 (Lemma 4.3). The table references proof families, not merely numerical intersection arrays.

| Rows | Mathematical coverage |
|---|---|
| 1–19 | All affine primitive DT families: [A16 primitive affine theorem](primitive-affine-dt-agent16.md), including four coordinate families, all three rank-form graphs, affine E6 and all Golay coset/distance-two graphs. Folded halved cubes also follow from [folding](antipodal-folding-director.md). |
| 20 | All Johnson graphs: explicit coordinate matches in [A14 §3](low-valency-agent14.md). |
| 21 | Odd graphs: [almost-bipartite theorem](zero-middle-quartic-agent61.md). |
| 22–23 | Folded Johnson: [folding theorem](antipodal-folding-director.md). |
| 24,29,43–44 | Sylvester, Perkel and both 63-vertex valency-six graphs: [valency-eight theorem](low-valency-agent14.md). |
| 25 | M23 truncated Witt graph on 506 vertices: exact all-pairs certificate below. |
| 26 | M24 759-octad graph is the regular near hexagon, hence [A9](near-polygon-agent9.md); see Brouwer's [construction and geometry](https://aeb.win.tue.nl/drg/graphs/M24.html). |
| 27 | All Grassmann graphs: [new all-ranks analytic theorem](grassmann-moore-line-agent16.md), §1. |
| 28,40–42 | Point graphs of generalized hexagons (including the order-(q,1) thin-side family): regular near polygons, so A9. Equivalently their arrays satisfy c2=1 and a_i=a1 c_i, which gives the near-polygon axiom by A14 §2. |
| 30–31 | Hall 65 and Doro 68: all-pairs certificates below. |
| 32–38 | Classical dual polar and half-spin graphs: [A82](polar-and-halfspin-agent82.md) and A9. |
| 39 | [A16 projective E7 minuscule theorem](e7-line-witness-agent16.md). |
| 45 | 208-vertex unitary orthogonality graph: all-pairs certificate below. |
| 46 | Hoffman–Singleton line graph: [new Moore line-graph theorem](grassmann-moore-line-agent16.md), §2, plus exact certificate. |

The full primitive classification dependency is explicitly separate from the matching proofs. We have checked the actual graph models for the finite exceptional cases, rather than identifying graphs from their parameters alone.

## 2. Imprimitive graphs

The standard imprimitive distance-regular dichotomy (BCN, as also quoted in Huang Lemma 2.12) says a connected imprimitive distance-regular graph is bipartite or antipodal. At diameter three an antipodal graph is a cover of a complete graph. All bipartite DR graphs are strongly tame by [A61](zero-middle-quartic-agent61.md). Every finite DT antipodal diameter-three graph is strongly tame by [A75 classification-complete cover theorem](unitary-and-dt-antipodal-diameter3-agent75.md), using Godsil–Liebler–Praeger. Thus all imprimitive rows 47–72 and any omissions of imprimitive examples from the table are covered. Cycles C6,C7 (row 73) are covered by A61 or A14.

## 3. Five finite exceptional certificates

The graph constructions in [check_diameter3_16.py](../sims/check_diameter3_16.py) are explicit and use no downloaded data, graph-catalogue binary or assumed transitivity. For every unordered endpoint pair the checker computes distances via exact BFS, independently confirms symmetry and the distance-regular intersection numbers for every ordered pair, trims isolates, constructs all three witness graphs in sequence, obtains perfect matchings by augmenting paths and verifies literally every matched pair's distance and full coverage of both trimmed sides. NumPy is used only for integer array/count operations. The constructions and identifiers are as follows.

* **M23 (506):** vertices are the weight-eight supports of the extended cyclic binary Golay code not containing the extension coordinate; adjacency is disjointness. Generator polynomial 1+x+x^5+x^6+x^7+x^9+x^11. The script enumerates all 4096 words, appends parity, finds 759 octads and the required 506. Brouwer's [M24 page](https://aeb.win.tue.nl/graphs/M24.html) explicitly identifies this induced graph (unique array by Brouwer–Lambeck 1987).
* **Hall (65):** nonisotropic projective points of nonsquare norm in F5^5 with Q(v)=sum v_i², adjacent by orthogonality, then restrict to the 65 neighbors of a point in this 300-vertex graph. This is the first subconstituent construction of the Hall graph; [DistanceRegular.org Hall65](https://www.math.mun.ca/distanceregular/graphs/hall65.html) identifies it. The script checks the square-norm and nonsquare-norm class sizes and local sizes, namely (325,60) and (300,65).
* **Doro (68):** on P^1(F16), use the field involution x↦x^4 and its conjugacy class under PGL(2,16), generated by translations, primitive scaling and inversion. The polynomial x^4+x+1 defines F16 (2 is primitive). The enumerated class has size 68; join involutions when their product has order 3. This is the Doro model in [Imprimitive distance-transitive graphs with primitive core of diameter at least three, §5.8.3](https://doi.org/10.1307/mmj/1242071683). PGL and the field automorphisms generate PΓL; the field automorphisms normalize PGL and fix the chosen involution, so its conjugacy class is already the PGL orbit.
* **Unitary (208):** nonisotropic one-dimensional subspaces in F16^3 for the standard Hermitian form sum a_i b_i^4, joined by orthogonality. See Huang Lemma 4.1 and [DistanceRegular.org PSU(3,4)](https://www.math.mun.ca/distanceregular/graphs/pgammau3.4.html). The same explicit F16 construction is used.
* **Hoffman–Singleton line graph (175):** 25 pentagon vertices P(i,j), 25 pentagram vertices Q(k,l), with cross adjacency l=j+ik mod 5, and internal edges j→j±1 and l→l±2. The checker verifies SRG(50,7,0,1) for the base; this uniquely characterizes the Hoffman–Singleton graph. Form its literal 175-edge line graph.

Observed output (local Python/NumPy, 2026-12-09; exact checker blob f7fcf432313aa1351be3a002298ee32456afd70b):

| Model | Intersection array | Unordered pairs | Literal matched edges |
|---|---|---:|---:|
| M23 | {15,14,12;1,1,9} | 127765 | 1221990 |
| Hall | {10,6,4;1,2,5} | 2080 | 14625 |
| Doro | {12,10,3;1,3,8} | 2278 | 18768 |
| Unitary | {12,10,5;1,1,8} | 21528 | 169728 |
| L(HS) | {12,6,5;1,1,4} | 15225 | 112350 |
| Total | | 168876 | 1537461 |

The complete profile output is reproducible with the checker; in particular each distance's layer sizes/support sizes were constant across all pairs. Hall's adjacent pairs have 6 residual-plus vertices per side and 12 mixed distance-one edges in total; we assert tameness, not automatically strong tameness, for Hall. For unitary and L(HS) at d=2 there are isolated middle vertices, which must be trimmed by the source definition. L(HS)'s analytic theorem handles strong tameness, including these isolates. In the 208-unitary case the actual middle support at distance two is 5 per side out of 6, and the zero witness is a full matching of the 5 plus vertices.

## 4. Classification limitations and an elementary exclusion

Huang is a recent preprint and not independently audited here. Its row 45 gives the Doro array, incompatible with 208 vertices by the sphere-size recursion; the exact unitary model above gives the independently documented correct array {12,10,5;1,1,8}. Row 20's n=5 endpoint is diameter two, already covered by A16's diameter-two theorem. The 15-vertex line graph of Petersen is an actual diameter-three antipodal DT example omitted from the table; it is covered by §2 and the new Moore theorem regardless. These defects motivate stating full coverage of the listed graphs unconditionally and the universal diameter-three inference with the precise primitive-classification dependency, not treating the entire Table 1 as a separately verified classification.

The proof of Huang's Lemmas 4.1–4.2 (exclusion of larger nonsingular-point actions from primitive diameter three) can be replaced by this uniform argument, avoiding individual coordinate calculations. For two distinct normalized nonsingular projective points x,y, prescribe pairings of a vector z with x,y both equal to some representative of the candidate adjacency relation (for Hermitian forms prescribe h(x,z),h(y,z) with the required absolute norms). The two linear or semilinear functionals are independent by nondegeneracy and the independence of x,y; hence the affine solution space is z0+W where W=<x,y>^perp. In a Hermitian space of dimension n≥4, W has dimension n−2 and radical dimension at most one, since <x,y> contains a nonsingular vector. It contains a nonsingular 1-space U. Orthogonally project z0 to U^perp by changing it within W. Then vary its U component; the norm on U represents every base-field value by surjectivity of the finite-field norm. Thus z can be chosen of the required unit norm. In an odd-characteristic quadratic space of dimension n≥5 the same argument gives a nondegenerate 2-space U inside W (radical at most one), and its quadratic form represents all field values. In an even-characteristic quadratic space of even dimension n≥6 with nondegenerate polar form the radical of W has dimension at most two, and again W contains a nondegenerate binary space U representing every field value. The binary assertion follows from the hyperbolic product form in the split case and the quadratic extension's norm in the anisotropic case (up to a nonzero scalar). Orthogonal projection and adjustment in U therefore give z of unit norm, with both pairings prescribed. For nonadjacent x,y the resulting z cannot be either endpoint because it satisfies the adjacency pairing condition to both. This proves diameter ≤2 for each graph whose adjacency is one full pairing class (or any nonempty union), including the classes in those two lemmas; for Hermitian and odd quadratic normalized points one may take any scalar in the allowed norm/pairing class, and in characteristic two the value itself. This is a proof of the larger-dimension exclusions independent of the preprint's individual examples. It does not by itself establish the exhaustive rank-four group list or the residual finite-orbital Magma calculations.

Conclusion: unconditional tameness of all listed diameter-three families and all imprimitive diameter-three DT graphs; conditional on the primitive classification, tameness of all finite DT diameter-three graphs. Combined with the preceding [diameter-two theorem](diameter-two-classification-agent16.md), primitive-affine result and broad infinite-family proofs, the main remaining frontier is nonaffine graphs of diameter ≥4 and verification of the classification dependencies.
