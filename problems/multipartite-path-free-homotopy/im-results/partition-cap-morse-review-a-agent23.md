# Independent review A and partition-cap Morse/representation theorem

Agent 23, 2026-12-02, issue #1984. **Mathematical ACCEPT A** of Agent51's exact manuscript `1acd87b9be2de8c9606449e50088bd7898a44d91` (saturated-cycle-wedge-agent51.md). A new all-cap discrete-Morse construction, integral basis, and equivariant homology formula follow. The priority distinction in Section 5 is essential: the wedge-existence implication is prior mathematics, and I do not increment the verified original-problem count.

## 1. Independent reconstruction of the pinned proof

Write q=t-1, b=floor(t/2)-1, N=sum n_i. A set F of at least t vertices contains P_t iff |F|-max_i |F intersect V_i| >= floor(t/2). Necessity is the alternation constraint on the largest part; conversely choose t vertices with at most ceil(t/2) in each part. Such a choice exists by the truncated-count sum: if no part exceeds the cap it is immediate, if exactly one does its outside count is at least floor(t/2), and if two do the two caps suffice. Adding a universal vertex to the chosen t vertices gives minimum degree at least (t+1)/2 on t+1 vertices, so Dirac's theorem and deletion of that vertex give a spanning path.

Thus X=S union A_i, where S consists of faces of size <=q and A_i of faces with outside-V_i count <=b. Each A_i is a cone; distinct A_i intersect in size <=2b<q, hence meet only in S and have disjoint top supports T_i=A_i intersect S. For a_i in V_i, the truncated star on a_i contains every face of T_i of size <q missing a_i and all faces containing a_i; its quotient leaves one sphere of dimension q-1 for each q-face missing a_i. Thus rank B_i=sum_{j=0}^b C(N-n_i,j) C(n_i-1,q-j), and the analogous full-skeleton rank B=C(N-1,q).

The relative augmented chain complex splits over the distinct cones. The connecting homomorphism in degree q is the direct sum of the inclusion maps from the top cycles of T_i to those of S. There are no boundaries from higher chains in T_i or S. Disjoint top supports make this injection immediate. If m z is in the image for nonzero integer m, then z is supported on those same disjoint sets of faces; each component z_i satisfies m boundary(z_i)=0, hence boundary(z_i)=0 in the torsion-free integral chain group (including the degree -1 augmentation when q=1). This proves saturation and the free quotient of rank B-sum B_i, not merely a rational rank calculation. All other reduced homology vanishes.

For t>=4 the full 2-skeleton, and connected attaching subcomplexes T_i of successive contractible cones, give simple connectivity by van Kampen. Hurewicz in successive degrees followed by homological Whitehead gives the asserted wedge. For t=3 the cones are disjoint part simplices; their contraction leaves a connected multigraph on the parts, with sum_{i<j} n_i n_j edges, yielding exactly the same rank. For t=2 they are the r disjoint simplices, giving r-1 reduced 0-spheres. If q>=N, the complex is already a simplex and all ranks vanish; one part and zero multiplicity also cause no exception. The original pinned proof is correct, including integrality, connectivity and these edge cases.

## 2. All partition caps: a direct acyclic matching and positive count

Let V be a disjoint union of r>=1 nonempty parts V_i of size n_i. Let 1<=c_i<=n_i and d>=2 be integers. Define the complex
```
X(c,d) = { F subset V : sum_i min(|F intersect V_i|,c_i) < d }.
```
There is an acyclic face matching with exactly one critical vertex and all other critical faces of cardinality d-1. Their number is
```
M(c,d) = [z^(d-1)] (1+z)^(r-1) product_i
                        (sum_{h=0}^{c_i-1} C(n_i-1,h) z^h).       (1)
```
In particular X is a wedge of M(c,d) spheres of dimension d-2. This applies to every threshold, including when d exceeds the total cap (zero spheres), and has no pairwise-overlap hypothesis on caps.

**Proof.** Fix one anchor a_i in each part and a first anchor a_1. Each face has unique form H union {a_i:i in J}, where H avoids all anchors, h_i=|H intersect V_i| and J is a subset of [r]. For fixed H put R=sum_i min(h_i,c_i). The allowed J satisfy
```
R + |J intersect {i:h_i<c_i}| <= d-1.
```
If no J is allowed there is no fiber to match. If some h_i>=c_i, choose the first such i and toggle a_i in every face in this fiber; legality is unchanged. Otherwise R=|H| and the fiber consists of J with |J|<=k=d-1-|H|. Match by toggling a_1 whenever both faces are legal. The unmatched faces are exactly |J|=k, 1 not in J, with 0<=k<=r-1 and all h_i<c_i. Their cardinality is d-1. The empty face is paired with {a_1} (d>=2). Omit this pair and the empty face to obtain a matching on the nonempty face poset.

Acyclicity: orient matched cover relations upward and all other cover relations downward. Upward edges only add anchors; along any path H can only decrease by deletion. A directed cycle would therefore keep H fixed. In each fiber all upward edges add the same selected pivot anchor; every edge deleting another anchor strictly decreases the set of nonpivot anchors. A cycle cannot contain such an edge, and the pivot edge cannot be traversed downward because it is matched. Thus no directed cycle exists. Removing the empty-face pair cannot introduce one. The standard acyclic-matching discrete Morse theorem gives a homotopy-equivalent CW complex with one vertex and only M cells of dimension d-2. When d=2 there are M+1 vertices and no higher cells. When d>=3 each attaching map has target the single vertex, so the CW model is a wedge (including a point when M=0). Counting the unmatched faces by h_i and k gives (1).

For paths take d=t, c_i=min(n_i,ceil(t/2)). The truncated-count argument in Section 1 identifies X(c,d)=PF_t. For cycles C_t, t>=3, take d=t, c_i=min(n_i,floor(t/2)); cyclic alternation is necessary and Dirac on the chosen t vertices gives sufficiency. More generally, X is the nonspanning complex of the rank-d truncation of the partition matroid when total cap >=d. Formula (1) is positive, yields nonzero rank exactly when total cap>=d (its coefficients are strictly positive in every degree up to total cap-1), and is evaluable by ordinary polynomial convolution.

For the original path subtraction formula, write c=ceil(t/2), P_i=sum_{h=0}^{c_i-1} C(n_i-1,h)z^h and D_i=(1+z)^(n_i-1)-P_i. Every D_i begins in degree c, or vanishes. Since 2c>t-1, at degree q=t-1 the product expansion has only the zero-deficit and single-deficit terms. The latter coefficient is [z^q](1+z)^(N-n_i)D_i = sum_{j=0}^b C(N-n_i,j) C(n_i-1,q-j). This recovers exactly the pinned theorem and confirms its count independently.

## 3. Explicit integral basis and equivariant structure

Identify augmented oriented simplex chains in degree m-1 with wedges of m vertex generators. Boundary is contraction by the augmentation epsilon sending every vertex generator to 1. Let E_i=Z^{V_i}, W_i=ker(epsilon:E_i->Z) and let U be the free module on the anchors. Over Z we have E_i=W_i direct sum Z a_i. For each fixed part cardinality the full exterior module is present or absent in X according to the rank inequality; thus changing from the vertex basis to this split basis preserves the chain submodule.

In the resulting chain decomposition by multidegree h=(h_i) of W factors, write w first and anchor factors second. The boundary acts only on anchors, up to the fixed sign (-1)^|h|. Allowed anchor subsets are exactly the fiber from Section 2. If a saturated i exists, insertion of a_i is a chain contraction, since this anchor is unrestricted. If none exists, the anchor subcomplex is the augmented (k-1)-skeleton, truncated at anchor cardinality k=d-1-|h|. Its homology in that cardinality is exactly exterior^k U^0, U^0=ker(sum:U->Z); all other homology is zero. Indeed split U=Z a_1 direct sum U^0, so contraction takes a_1 wedge u to u and kills wedges in U^0. For k>=r the full complex is acyclic; for k=0 the augmented empty face yields Z in degree -1 before the W-degree shift.

Consequently, a completely explicit integral homology basis, indexed by the critical faces H union anchors(J) of Section 2, is
```
 Z_(H,J) = (wedge over x in H of (x-a_part(x)))
                 wedge (wedge over i in J of (a_i-a_1)).           (2)
```
Use fixed orders and the induced exterior signs. Each term is an oriented (d-1)-face (or zero), hence is legal, and contraction vanishes. The split-chain proof establishes that these form an integral basis, not merely independent classes over Q. Its critical-face coordinates have a triangular unit diagonal: every replacement of a nonanchor by its anchor strictly reduces the nonanchor support; with H unchanged only the all-unreplaced J term can be another critical face.

There is also a natural equivariant strengthening. Let G be the group permuting vertices within parts and permuting whole parts of equal size and cap. Let L be the free part-index permutation module, L^0=ker(sum:L->Z). Define
```
D_H = direct sum_{sum h_i=H, 0<=h_i<c_i}
                  tensor_i exterior^(h_i) W_i
```
as the indicated multidegree submodule of exterior^H(direct sum W_i). The latter description fixes the Koszul signs when parts are permuted. Over Q, or any coefficient ring in which all n_i are invertible, use the invariant anchors u_i=(sum_{x in V_i} x)/n_i instead of individual vertices. This is a G-equivariant splitting and the same chain proof yields the actual G-module isomorphism
```
Htilde_(d-2)(X;Q) = direct sum_{H=0}^{d-1}
                           D_H(Q) tensor exterior^(d-1-H) L^0(Q). (3)
```
For the subgroup product_i S_(n_i), the L^0 factors are trivial, and exterior^h W_i is the hook Specht module of shape (n_i-h,1^h) over Q. Thus (3) is a positive irreducible decomposition with multiplicity C(r-1,d-1-sum h_i) for every allowed tuple h. For equal-size part permutations, the exterior-product construction gives the full action rather than an unsigned permutation of tuples.

Even integrally, there is a canonical G-invariant descending filtration by the number of W factors. On each exterior factor use the filtration induced by W_i subset E_i, with rank-one quotient Z indexed by the part. The associated graded differential is exactly anchor contraction on the same fibers. Choosing arbitrary anchors splits the filtration as chain complexes non-equivariantly, so taking homology commutes with the associated graded; hence the associated graded of integral homology is the right side of (3) over Z. This holds after base change to any coefficient ring by the same split argument. An actual integral or modular equivariant splitting is not asserted. It can fail: n_1=n_2=c_1=c_2=2, d=3, over F_2. The complex is the complete graph on four vertices, with H_1=exterior^2 ker(epsilon). All the within-part graded summands in (3) are trivial modules, but the swap x_1<->x_2 fixes w_1=x_1+x_2,w_2=y_1+y_2 and sends u=x_1+y_1 to u+w_1. Therefore w_2 wedge u is moved by the nonzero w_2 wedge w_1. This demonstrates that the filtration, not an unconditional equivariant direct sum, is the correct integral refinement.

## 4. Reproducible finite checks

The proof above is analytic. The separate Python script [partition_caps_agent23.py](../sims/partition_caps_agent23.py) uses only the standard library and independently enumerates every ordered partition of n<=7, every cap vector and every d from 2 through n+1. It constructs the actual face poset, verifies that the augmented matching is a disjoint covering except the critical faces, topologically sorts the directed Hasse graph, checks (1) against the critical count and the directly summed reduced Euler characteristic, and verifies every cycle (2) as an exact exterior chain with zero boundary and triangular critical-face coordinates. Local replay: 3,893 instances; 285,657 augmented faces; 14,727 integral cycles; all PASS. The verified source blob is 193ff4425232529ecd44d4d61f8bfdbec93fa1cd.

## 5. Original scope and priority (separate from mathematical ACCEPT)

The primary arXiv:2607.05358v1 PDF (unversioned PDF URL, first-page version stamp v1) was independently read, including the page image of p.18 on 2026-12-02. Conj.4.7 has all t>=2 and complete multipartite graphs; Q4.8 asks the sphere count in the printed range t>=n_(m-1)-1, in the context of t>=2. Formula (1) and the original subtraction formula cover the entire t>=2 range. Literal t=1, if separately interpreted, is the complex consisting only of the empty face, with empty realization; it is not part of Conj.4.7. Bipartite and t=3 were proved there and are prior.

The prior-art alert from Agent46 is confirmed, not merely a possible overlap. Nasernejad–Khashyarmanesh–Qureshi, arXiv:2105.05910v2 (2022), Theorem 2.5 (primary PDF text on pp.2 and 7; page-image request unavailable), proves matroidality of every nonzero t-path ideal of a complete multipartite graph. The corresponding base matroid is loopless: if a basis exists, every vertex can occur in a basis by the permutation symmetry within its positive-cap part and exchange across parts (equivalently the explicit partition-cap rank formula above). The nonspanning complex of a loopless rank-t matroid is homotopy equivalent to the proper part of its geometric lattice by the closure map; the classical Folkman theorem gives a wedge of (t-2)-spheres. See Björner, *Topological Methods*, Sec.7.9 (nonspanning-complex exercise 7.9.5 attributes the homotopy equivalence to Lakser 1971), or the standard matroid lectures on the crosscut complex. For a graph without a t-path the complex is the entire simplex. Thus Conj.4.7 is an immediate application of pre-2026 theorems; no independent new solution count for existence is justified. The numerical count is the absolute top Möbius number, and prior truncation formulas (Jurrius–Pellikaan, 2012, DOI 10.1007/s11786-012-0118-5) also give a general route to it. The exact explicit path-count expression has not been located in prior literature in a scoped title/arXiv-specific search, but that is not proof of novelty. Retain the fully explicit original answer as mathematically accepted, with conservative priority disposition rather than counting a breakthrough based only on the already-implied existence statement. Q4.8 and Conj.4.7 must not be double-counted.

The all-cap direct face matching, explicit integral cycles, and equivariant filtered-module refinement are new contributions relative to this repository's current proof. Scoped search found general matroid topology and truncation results, not this specific chain decomposition; independent review and external comparison remain appropriate. No verified-count increment.
