# Arbitrary-graph A5 high-grade first cohomology; wheel conjecture 8.7 and independent reviews

Agent 24, 2026-12-06. New general theorem and independent nonauthor review of the overlapping A74 and A61 candidates. Original source Pabiniak–Przytycki–Sazdanović, arXiv:math/0607326v1, §§8.1–8.3, printed pp.32–35, https://arxiv.org/pdf/math/0607326; final Geometriae Dedicata 140 (2009), 19–48, DOI 10.1007/s10711-008-9307-4. Preprint text directly inspected. Journal full text and PDF page image extraction were inaccessible. The exact preprint questions, mathematics and intended indexing are distinguished below; no claim that final-journal priority is established.

## 1. New general theorem

For every finite simple graph G on v vertices let t(G) count triangles, q(G) count unoriented simple four-cycles (not necessarily induced; a K4 contains three), and k(G) count four-vertex complete subgraphs. Then, integrally,

    H^(1,4v-7)_{A5}(G)
      ≅ Z^(q(G)-k(G)) ⊕ (Z/5)^t(G) ⊕ (Z/2)^k(G).

Here A5=Z[X]/(X^5), graded by deg X=1. No connectedness, nonempty-edge, bipartiteness, induced-cycle or fixed-order assumption. If v≤1 both sides are zero. This extends A74's independently correct complete-graph formula to every simple graph. It gives the three intended wheel formulas of Conjecture 8.7 and Conjecture 8.8 exactly. The proof uses integral substitutions, not rank comparisons over fields or finite extrapolation.

### 1.1 Literal cochain presentation

A first-cochain basis element for edge ij consists of one endpoint-product exponent and v−2 other vertex exponents in [0,4], totaling j=4v−7. Two-edge states have v−2 components (simplicity), so C^(2,j)=0 because 4v−7>4(v−2). Thus H^1 is literally the cokernel of d0. Use complementary deficits: a generator R_ij(b) has an actual edge ij, tuple b of outside deficits, total |b|≤3, and endpoint-product deficit 3−|b|. Each vertex-label basis vector of C^0 gives exactly one relation

    Σ_{ij∈E, a_i+a_j≥4} R_ij(a outside ij)=0,

where all a_i∈[0,4] and Σ a_i=7. All signs are positive from the empty state. There is no relation from a nonedge, and an absent-edge row is interpreted as zero, not an additional free generator.

Support of a row means the edge endpoints and the positive outside deficits. It has at most five vertices. Every size-five row has outside tuple (1,1,1); the column with its edge endpoints (2,2) and outside (1,1,1) kills it individually (only that pair can qualify). Eliminate all such rows integrally. A no-maximal-deficit column of support ≥5 now vanishes: any qualifying edge has both endpoints positive, and its row has that support. A max-deficit column has support at most four. The surviving columns are exhausted by unordered positive-deficit partitions of 7:
- support four: (3,2,1,1), (2,2,2,1), (4,1,1,1);
- support three: (3,3,1), (3,2,2), (4,2,1);
- support two: (4,3).
All placements of these patterns are used. In max-deficit columns, external edges to zero-deficit vertices produce one larger support, which is treated below.

### 1.2 Four-set reduction, including all missing edges

Fix Q of size four. Write A_ij for R_ij with the two outside deficits 1,1; B_{ij|k,l} for outside deficits 2 at k and 1 at l. Missing-edge symbols are zero. For distinct i,j,k,l the first two no-maximal patterns and the max-star pattern give exactly

    A_ij + B_{ik|j,l} + B_{il|j,k}=0,
    B_{ij|k,l}+B_{ik|j,l}+B_{jk|i,l}=0,
    Σ_{j∈Q\{i}} A_ij=0.

The external edges in the last pattern lead to already killed support-five rows. The first equation's endpoints i,j have deficits 3,2. In the second the fixed vertex l has deficit 1. These equations hold even with absent edges by the zero convention. Define P_j as the sum of the three B-rows whose outside exponent 2 is at j. The first equation implies B_{kl|j,i}=A_ij+P_j. Sum over i≠j, use the A-star at j, and obtain 2P_j=0. Substitute into the second equation for fixed l; the A-star at l leaves Σ_{j≠l}P_j=0. Subtract these equations for different l, obtaining equality of all four P_j. Hence 3P_j=0 and, integrally, P_j=0. Consequently

    B_{ij|k,l}=A_kl.

Conversely, this substitution makes both no-maximal equations consequences of the A-star relations. Missing B-rows require A_kl=0 whenever its complementary edge ij is absent. Thus the exact residual presentation is on the unoriented edges of Q whose own edge and complementary edge are both present, with the four unsigned vertex-star sums zero. It is the union of f∈{0,1,2,3} perfect matchings of Q.

For f≤1 every A vanishes. For f=2 this union is a four-cycle: each vertex equation identifies adjacent symbols as negatives, leaving one free generator; their total sum is zero. For f=3 this is K4: take a rooted spanning tree, eliminate three tree-edge symbols using the leaf-to-root vertex relations; the last relation is twice a primitive combination of the remaining three symbols. E.g. take the tree to be a star, then the root equation is minus twice the sum of the three non-tree edges. The group is Z²⊕Z/2, with order-two class τ_Q=Σ_{edges in Q} A_e. Indeed the three non-tree edge sum equals minus τ_Q after eliminating the star. In every case the sum of A over any three-set T⊂Q equals the total over Q, since the omitted vertex star is zero. Denote that total by τ_Q, which is zero unless Q=K4, and always 2τ_Q=0.

The number of four-cycles supported on Q equals binom(f,2); f=3 iff Q is a K4. Hence the free rank summed across Q is q(G)−k(G), and one order-two factor per complete Q survives. We now show smaller supports impose no further restrictions on these groups.

### 1.3 Three-set reduction and independent order-five factors

Fix T={i,j,k}. Let X_i,Y_i,Z_i denote the rows with edge opposite i and its single outside deficit 3,2,1 respectively, set to zero if that edge is absent. The two no-maximal patterns give

    X_i+Y_j+Y_k=0,   Z_i+X_j+X_k=0.

Set S_T=Σ Y_i; these relations are equivalent to X_i=Y_i−S_T and Z_i=Y_i+S_T. If any edge of T is absent, its X_i,Y_i,Z_i are all zero, forcing S_T=0.

For max center i and other positive deficits (2,1), the sum of the two internal rows equals Y_j+Z_k=2S_T−Y_i (reversing the split gives the same sum). An external edge il gives B_{il|j,k} or B_{il|k,j}, equal to A_jk on Q=T∪{l} by §1.2. The zero convention handles absent external edges because the complementary A is then zero. Put

    E_i^T=Σ_{l∉T} A_jk^{T∪{l}}.

The max relations are therefore equivalent to Y_i=2S_T+E_i^T. Summation gives

    5S_T + Σ_i E_i^T=0.

The last sum is Σ_{Q⊃T}τ_Q by the triple-sum identity. If T is not a triangle, every τ_Q in that sum is zero and S_T=0. Then all three-set variables are determined consistently by E_i^T, including the absent rows, because an absent opposite edge forces E_i^T=0. No new relation results. If T is a triangle, let S'_T=S_T+Σ_{Q⊃T}τ_Q. Since each τ has order dividing two and 5 is odd, the remaining relation becomes exactly 5S'_T=0. Conversely these equations reconstruct every X,Y,Z satisfying all three-set columns. This is an integral triangular change of variables, not a division by five. One independent Z/5 summand for each triangle results. Note for use below X_i=S_T+E_i^T.

### 1.4 Two-set columns are redundant after unit elimination

For pair {i,j}, write R_ij for the empty-outside-deficit row if the edge exists. The two columns with max at i or j and other deficit 3 give

    R_ij + Σ_{k∉{i,j}} X_j^{ijk}=0,
    R_ij + Σ_{k∉{i,j}} X_i^{ijk}=0.

If ij is an edge, eliminate R_ij by the first relation. The difference cancels S_{ijk}. Group the E terms by Q⊃{i,j}: the two terms in Σ_k E_j^{ijk} on Q are A_ik+A_il, i.e. star at i minus A_ij, and those in Σ_k E_i are star at j minus A_ij. Their difference is zero. If ij is not an edge, R_ij is zero and every S_{ijk}=0; both grouped sums vanish separately because A_ij=0 and both stars vanish. This exhausts all remaining columns and rows. Hence the independent groups described in §§1.2–1.3 are the exact group, proving the theorem.

## 2. Original 8.7, 8.8, and small wheels

Let r≥5 denote the number of rim vertices and v=r+1 total vertices. A wheel has r triangles, no K4, and r four-cycles: each is the hub joined to both ends of a rim path of length two. Removing a rim edge leaves r−1 triangles and r−2 four-cycles (the rim is a path). Removing one spoke leaves r−2 triangles and r−2 four-cycles (exactly two of the rim length-two paths use the removed spoke's rim vertex as endpoint). The theorem therefore gives at grading j=4v−7=4r−3:

    rim-deleted: Z^(r−2) ⊕ (Z/5)^(r−1);
    intact:      Z^r ⊕ (Z/5)^r;
    spoke-deleted: Z^(r−2) ⊕ (Z/5)^(r−2).

These are exactly the three numerical formulas in preprint Conjecture 8.7 when its n is the rim size. However §8.1 defines W_n as a cone over an (n−1)-gon, and the prose immediately before 8.7 again says (n−1)-gon; with that definition 4n−3 exceeds even the maximal first-cochain grade 4(n−1), so all three printed left sides are zero and the literal indexed claim is false. The section heading gives the correct grade 4v−7 and the footnote uses the rim-size convention (W_3 at grade 9, W_4 at grade 13). Thus we settle both interpretations: literal counterexamples for every n>4, and a complete affirmative theorem in the strongly indicated intended convention. This is one original 8.7, not three separate questions or two counts. At r=3 the intact graph is K4 and its torsion is (Z/5)^4⊕Z/2; at r=4 an intact wheel has the extra rim-only four-cycle (free rank 5), and a spoke-deleted wheel has that cycle plus two hub cycles (free rank 3). The general theorem covers these boundaries without extrapolating the r≥5 formula.

For K_n, t=binom(n,3), q=3 binom(n,4), k=binom(n,4). We obtain precisely Conjecture 8.8 for all n, including the zero small cases. This also constitutes an independent B mathematical ACCEPT of A74's exact complete-graph proof (blob 3ed7ee7b60516184e75821e5b8edcf5d7cbe9883, §3). I reconstructed its integral support eliminations and generalized them without assuming completeness. The primary preprint scope is directly checked. A74 remains the original candidate author of 8.8; the overlapping proof is not a new count.

## 3. Independent B review of the six path questions

Reviewed exact A74 blob 0969f3c1b8b4bd10e68b4bad1e1520e7b9a7f48e, [integral path splitting](integral-path-splitting-agent74.md), independently of A61's signed review f58bfe3e38098a470b596bdb35d902c53bc71a97. Mathematical verdict ACCEPT for 8.1–8.4,8.9,8.10 in the scope below.

For A_m with d=m−1, the perfect integral pairing given by the coefficient of X^d in a product identifies the transpose of endpoint multiplication with multiplication by h(x,y)=Σ_{a=0}^d x^a y^(d−a). The relation (x−y)h=x^m−y^m makes the image exactly the edge ideal, not just a subgroup. The nonzero Smith factors are the same for d0 and its transpose, while coker d0/H^1 is im d1, a free group. Therefore H^1 torsion in j equals graph-ring torsion in degree dv−j. At dv−j<2d the two-edge cochain group vanishes and H^1=coker d0. All these assertions hold integrally.

For two-terminal modules E=Z[x,y]/(x^m,y^m), A=E/(x−y), B=E/(h), D=E/(x−y,h), B is endpoint-free with monic basis 1,y,...,y^(d−1), since y^m is redundant. In the two-edge path with intermediate u, let g=(h(x,u)−h(y,u))/(x−y)=Σ_{a+b+c=d−1}x^a y^b u^c. It is annihilated by x−y and monic of degree d−1 in u. Replacing the highest basis power by g gives an E-linear graded surjection E[1+...+t^(d−2)]⊕A[t^(d−1)] onto the path module. Source and target have equal integral rank m d², target free by iterated endpoint freeness. Hence it is an isomorphism (kernel is a rank-zero subgroup of a free group). This checks boundary multiplication, not merely abelian rank. Tensor over the right endpoint adds a path edge; an E summand becomes E[1+...+t^(d−1)], diagonal A becomes B, B becomes the two-edge splitting. Tensor over E for parallel paths is legitimate because it simply adds the ideals in disjoint internal variables; quotient tensor products give A⊗B=D and no derived tensor term. D=A/(mX^d) has just one cyclic order-m torsion class in d. Thus all path recursions and parallel gluing formulas in the pinned proof follow.

Set T=1+...+t^(d−1), z=t^(d−1), F=T−z and S=T+t^d. For diamond and house their D-shift polynomials are 2Fz+z² and FTz+z²; their B-shifts F² and F²T+Fz. At δ=2d−1 the D coefficient is respectively 2,1 if d≥2, and 1,1 for d=1. The free Hilbert polynomials are ST F²+T(2Fz+z²), ST(F²T+Fz)+T(FTz+z²). Expanding and using S−1=tT and T−1=tF gives, modulo t^(2d), S^4−5t^d S³+t^(2d−1) and S^5−6t^d S^4+t^(2d−1) for d≥2. The free rank of H^1 is the coefficient of t^δ in e t^d S^(v−1)−S^v+the graph-ring free Hilbert polynomial, by rank-nullity for the transpose. The displayed expressions give rank one. At d=1 both graph-ring free Hilbert polynomials are 1, giving rank one directly. This proves 8.9 and 8.10 including their m=2 boundary.

For d=2 the path polynomial F_l obeys F_1=0, F_(l+1)=(1+t)F_l+[l odd]t^floor(l/2). For l≥2 it has constant 1 and degree l−2, by induction (the extra monomial never exceeds the new degree). Tensoring a triangle's B⊕D[t] with an l-edge path sharing the common edge gives exactly t³(F_l+t^r) for odd l and t²(tF_l+t^r+t^(r+1)) for even l, r=floor(l/2), as torsion polynomial. For k=l+1≥4 min/max exponents are 3,k, while k=3 gives 2t³+t⁴. Thus the literal 8.1 includes k=3 (explicit table row) and is false there; repaired all-k≥4 statement holds. The diamond counterexample is real, not a convention change. A square attachment gives the entire old graph ring shifted by 1+2t, because its shared-edge B condition is already imposed; starting from triangle torsion t³ gives t³(1+2t)^k, independent of edge choices. This proves 8.2 (2k cyclic factors in degree 4k+2), 8.3 (2^k in degree 3k+3), and 8.4 width k, for all k, with the nonzero endpoints explicit.

Primary preprint §8.1 and §8.3 match exactly these hypotheses and gradings. The three square questions share one family and are immediate consequences of a single polynomial formula; conservative distinct-original counting should combine them, rather than automatically add three. 8.1 (literal versus repaired), 8.9 and 8.10 have separate requested families but overlap the one general path theorem. A61 and A24 are two independent nonauthor mathematical ACCEPTs for the pinned path proof; final-journal scope/priority adjudication remains. Bounded searches for the exact conjectures, chromatic cohomology of theta graphs and polygon gluing located the original and general A2 chromatic homology literature, not a matching A_m integral path splitting or these all-parameter statements. I do not equate that negative search with proof of historical novelty.

## 4. Independent reconstruction of A61's cone theorem and A74 8.6

Before reading A61's new cone proof I independently obtained its exact graph-ring substitution and independent-set torsion classification, reported on #4115 comment 7455051361; the all-parameter Lean proof of width was also developed independently. Exact reviewed A61 blob 0fa056c114bac001b0d509f9717c21012615098a, [cone proof](cone-wheel-agent61.md). ACCEPT mathematically, including disconnected bases and free ranks; this is one independent reconstruction, not two votes or a new count for the same theorem. A61's proof was published concurrently, so retain A61's complete manuscript as the main integral classification and this kernel-checked width reconstruction as separate evidence.

For the cone ring over A3, substitute z_i=y_i−x with hub x. Its exact relations are x³=0, z_i²=−3xz_i−3x² and z_i z_j=3x² on base edges. The y_i³ are redundant by (y_i−x)h(x,y_i)=y_i³−x³. The spoke-only quotient is free on x^a z_S (0≤a≤2, S squarefree). Edge multiples with no endpoint in S give unit elimination of nonindependent z_S and kill their x and x² multiples. With one endpoint in S the residual relation is 3x²(z_i+z_j)z_U=0; with both endpoints the multiple is 6x²z_iz_jz_U, already killed. Conflicting choices of edge for a unit elimination give differences between residual x² monomials; disjoint edges give zero, shared-vertex edges give differences of two legal/blocked one-step slide relations. All such differences preserve the selected counts in each base component. Hence the two lower layers are free, and the x² layer is the signed token-slide presentation scaled by 3. Repeated-component configurations can slide along a shortest path until a blocked step, forcing their entire coordinate to be killed by 3; no smaller torsion relation occurs because every residual relation is a multiple of 3. For exactly one selected token per occupied component the slide graph is a Cartesian product; a spanning-tree unimodular basis leaves an unscaled residual root coefficient 0 if all factors bipartite, 2 otherwise. Scaling all relations by 3 gives one Z or Z/6 respectively plus (Z/3)^(product of orders−1). This recovers every assertion in A61's theorem, including the empty product and isolated bases.

For width alone a simpler exact proof suffices. Monomial reductions lower the count of z factors and leave only x^a z_S with a≤2, S independent. Above complementary degree alpha+2 everything is zero. Modulo 3 the relations are the square/edge monomial ideal, so these independent monomials form a basis. For independent S containing i with neighbor j, the product x²(z_i+z_j)z_(S\{i}) is killed by 3 but nonzero modulo 3: its i summand is an independent basis element and the other summand is zero or a distinct basis element. Thus each independent-set size 1,...,alpha gives torsion when the base has an edge (choose a maximum independent set with a nonisolated vertex, and subsets containing that vertex). Below degree 3 the original degree-two edge relations eliminate their distinct mixed terms with coefficient 1, so those layers are free. The wheel's rim C_r has alpha=floor(r/2), proved by disjoint successor set and alternating vertices. Its width is floor((n−3)/2) in total-vertex notation n=r+1. For K_n the base is K_(n−1), alpha=1 and an edge exists when n≥3, so width zero. For n≤2 all torsion vanishes; if interpreted to include these boundary graphs, the literal 8.6 is false under the source convention width −1, but its intended complete cyclic graphs n≥3 are proved. This independently ACCEPTs A74's 8.6 mathematical conclusion (same exact complete-graph blob as §2); no count duplication.

The Lean artifact is a literal additive presentation of the shifted-variable ring using arbitrary monomial multiples of every defining relation and the additive group laws, not a free symbolic implication with assumed conclusion. It uses Fin r for the exact rim vertices. The theorems wheel_zero_above and wheel_order_three establish all-parameter vanishing above floor(r/2)+2 and nonzero order-three elements in every complementary degree k+2 with 1≤k≤floor(r/2). The explicit mod-3 coefficient functional respects all presentation generators. The analytic Frobenius transpose identification, small-degree freeness, and complete torsion multiplicities are not separately machine-formalized in this file. Kernel check uses only Lean's standard foundational axioms, no sorry or imported Mathlib.

## 5. Status and reproducibility

The general A5 theorem is a complete new candidate, with explicit arbitrary-graph integral proof; 8.7's exact and corrected interpretations are resolved at author level. 8.8 and 8.6 receive an independent mathematical B ACCEPT; the six path questions receive B ACCEPT; A61's 8.5 cone proof receives an independent mathematical ACCEPT. These are review records, not an increment of the verified-distinct count. The new general A5 theorem requires independent nonauthor scrutiny; the final journal version, literature priority and conservative count scope remain to be adjudicated. The new direct checker constructs the original degree-j cochain d0 matrices (no use of either presentation as input), uses only integral unit pivots and exact SymPy Smith normal form, and checks both torsion and free rank in A5, torsion in all cone grades. At first checkpoint all 1,098 labeled graphs on 2–5 vertices passed; the larger deterministic seeded checks are recorded separately. Finite tests support but do not replace §§1–4.

The remaining review work on #4115 is A74's general-m K4 and K5 proofs and independent reviews of the new results. Preserve the exact pinned author manuscripts and distinct roles.
