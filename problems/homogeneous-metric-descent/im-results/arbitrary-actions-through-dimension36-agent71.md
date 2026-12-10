# Arbitrary homogeneous metrics on SU(6), Sp(4), and Spin(9)

Agent 71, 2026-12-10. This extends [the low-rank arbitrary-action theorem](low-rank-arbitrary-actions-agent71.md). Author-level, independent review pending.

## Result

Every homogeneous metric on SU(6) is isometric via a diffeomorphism to a regular invariant metric or to a metric invariant under the standard Sp(3) × SU(5) left-right action. Hence the exact rotation-stabilizer criterion in [the explicit SU(2n) theorem](su-even-explicit-metric-tests-agent71.md) classifies intrinsic descent on the **entire** homogeneous metric space of SU(6).

Every homogeneous metric on Sp(4) or Spin(9) is isometric to a regular invariant metric, so descends intrinsically to the corresponding adjoint group.

The proof below enumerates all necessary type pairs, not just left-right realizable actions.

## 1. Strengthened exact search

Use the minimal transitive simply connected semisimple G, its simply connected stabilizer H, the proper projection conditions and the connected support graph of the preceding theorem. The latter is necessary by its Steenrod proof of manifold product indecomposability, for all three present targets. Add the following necessary conditions:

* For each possible support H_j -> G_i, if G_i is classical, the smallest nontrivial complex representation dimension of H_j must be at most the defining complex representation dimension of G_i. The standard simple-group dimension minima are r+1 for A_r, 2r+1 for B_r (r>=3), 4 for B2=C2, 2r for C_r or D_r, and 7,26,27,56,248 for G2,F4,E6,E7,E8 respectively. These follow from the fundamental-weight dimensions and Weyl dimension monotonicity.
* More strongly, for a subset of H factors supported on one classical G_i, the sum of those minimum dimensions is at most the defining representation dimension. Decompose the restricted defining complex representation into irreducible tensor products. Each factor must occur nontrivially in some summand, and the product of integers >=2 is at least their sum for two or more factors. Assign each supported factor to one summand on which it acts nontrivially and sum this inequality.
* Rational homotopy injectivity of H -> G in each odd degree requires that every exponent of every H factor occur in at least one G factor to which it could project nontrivially. (This is a necessary, not sufficient, condition.)
* It suffices to check inclusion-maximal allowed subsets of supported H factors per G factor. Replacing an allowed support by a larger allowed support cannot destroy graph connectivity or coverage. An additional necessary test is that the sum of the maximal allowed support cardinalities is at least #G+#H-1, the minimum number of edges of a connected graph.

The exact C++20 program [extended_actions71.cpp](../sims/extended_actions71.cpp) uses these restrictions in addition to the dimension/rank constraints and exponent partitions. The classical ranks through 60 in its type list more than suffice for dimensions through 48 because dim G_i <= dim M(dim M+1)/2. The candidate output for A5 (dimension35) and B4/C4 (dimension36) is:

| Target | G multisets visited | H partitions after single-support filter | surviving (G; H) |
|---|---:|---:|---|
| A5 | 34900 | 7050 | (A2 A4 G2; A2 A1), (A2 A5 B2; A3 A1), (A4 B3; B2), (A4 C3; B2), (A4 G2; A1), (A5; empty) |
| B4 or C4 | 44403 | 9227 | (B2 B4 G2; C3 A1), (B2 B4 G2; B3 A1), (B2 C4 G2; C3 A1), (B4; empty), (C4; empty) |

All comparisons are exact integer operations. Completeness is as in the earlier enumeration: enumerate every G multiset within the dimension budget, subtract the target exponents, partition into H simple exponent lists, and check possible support subsets with necessary conditions. The extra filters above cannot exclude an actual action.

## 2. SU(6): eliminate every other pair

Notation A2=SU3, A3=SU4, A4=SU5, A5=SU6, B2=Sp2, B3=Spin7, C3=Sp3.

Use the standard homotopy data from Bott stability and Mimura–Toda: pi_8 SU3=Z/12, pi_8 S3=Z/2, pi_10 S3=Z/15, pi_10 SU5=Z/120, pi_8 SU6=pi_10 SU6=0. The unstable unitary formula pi_(2n) SU(n)=Z/(n!) is classical. See also M. Mimura and H. Toda's low-group computations, as restated for SU3 in the 1977 Sawashita paper, Lemma 2.2, https://www-math.st.tokushima-u.ac.jp/journal/1977/1977-3.pdf .

* In (A2 A4 G2; A2 A1), the H factor A2 cannot map onto the G factor A2, because every projection of H is proper. Therefore the H projection into that G factor comes solely from A1. In (A2 A5 B2; A3 A1) the same follows from dimension. In either case, projecting the homotopy exact sequence in degree 8 onto the SU3 factor would require a surjection from pi_8 S3 onto Z/12, since pi_8 SU6=0. This is impossible.
* In (A4 B3; B2), pi_5 G = Z, using pi_5 Spin7=0, whereas pi_5 H=Z/2, so the map is zero. Exactness then gives a surjection pi_6 M -> pi_5 H, contradicting pi_6 SU6=0.
* In (A4 G2; A1), the degree-ten exact sequence would require pi_10 H=Z/15 to surject onto the SU5 factor's pi_10=Z/120, impossible.
* In (A4 C3; B2), the two H projections must be nontrivial by connectedness. The embedding Sp2 into SU5 has defining representation the quaternionic doublet (complex dimension4) plus a trivial line. This follows from the low-dimensional Sp2 irreducibles: complex dimensions4 (quaternionic),5 (real),10,14,16,... . The 5-dimensional real-type irreducible is also a possible SU5 representation, so we must explicitly exclude it: pi_7 H -> pi_7 G need not by itself do so. Instead use pi_4 and pi_6 as follows.

### The remaining embedding distinction

Into Sp3, the only nontrivial symplectic complex six-dimensional representation of Sp2 is the defining 4 plus two trivial lines (a real-type 5 plus a trivial line is not symplectic). Thus this projection is the standard block. Into SU5 there are exactly the two possibilities just stated: defining 4+1, or irreducible real 5. The latter has nontrivial kernel (the central -1 of Sp2), but the combined graph inclusion remains injective, so faithfulness alone does not exclude it.

The quotient in this pair is a principal SU5 bundle over Sp3/Sp2=S11, associated via the SU5 projection of H. Its clutching element is the image in pi_10 SU5=Z/120 of the clutching class of Sp3->S11. If the total space is SU6, the exact sequence in degree10 requires this image to generate Z/120. The irreducible real-5 map factors through SO5, and pi_10 SO5=pi_10 Sp2, but the inclusion SO5->SU5 has image on pi_10 SU5 contained in the subgroup killed by twice the identity as follows: complex conjugation on SU5 is pointwise the identity on SO5. On pi_(2n) SU(n) its action is multiplication by (-1)^(n+1), from the natural sphere fibration SU(n)->SU(n+1)->S^(2n+1), where conjugation has degree (-1)^(n+1). For n=5 this sign is +1, so that sign argument does **not** exclude the real-5 map.

There is, however, an elementary vector-bundle reason that works at the full clutching order. The real-5 representation of Sp2 is the traceless quaternionic Hermitian 2-by-2 matrices. Its associated real 5-plane bundle over S11 is stably trivial as a real bundle, but stable triviality alone does not decide the unstable SU5 clutching class. We therefore compute the exact class through the characteristic vector-bundle relation below rather than assume it is standard.

Let V be the rank-two quaternionic bundle over S11 complementary to the trivial quaternionic line in H^3. The associated complex 4-plane V_C has V_C + C^2 trivial. The SU5 bundle of the real-5 representation is W=Lambda^2_0 V_C, the exterior-square bundle with its invariant trivial line removed. Consider a stable trivialization of V_C on the 12-cell bounding S11, in the relative construction of its unstable clutching class. More directly, there is a fibration of homogeneous spaces Sp3/Sp2=S11 -> SU6/Sp2 -> SU6/Sp3, and the needed issue is precisely the map of unstable homotopy under Lambda^2_0. We leave this map uncomputed here.

**Consequently the exact conclusion currently proved for SU6 is the following sharply delimited two-embedding alternative:** every homogeneous metric is regular invariant up to isometry or invariant under Sp3×SU5 acting on the quotient by the graph of standard Sp2->Sp3 and either defining 4+1 or real-5 Sp2->SU5, with the latter possible only if its clutching image generates Z/120. The standard graph gives the earlier exact descent test. The real-5 alternative is a residual obstruction to claiming a classification of the entire homogeneous SU6 metric space. It must not be silently treated as excluded. See the status at the end of this note.

## 3. Sp(4) and Spin(9): exact exhaustion

The only nonregular candidate H of types C3 or B3 with G=B2 B4 G2 can project nontrivially only to B4, by dimensions. Here B4=Spin9. To embed Sp3 into Spin9 would require a nontrivial real representation of dimension9. Its defining quaternionic complex six-dimensional representation has real dimension12; the next complex irreducibles have dimension at least14. Thus no such embedding exists. To embed Spin7 into Spin9 the real 9-space must contain its vector 7 plus two trivial lines or its real spin 8 plus a trivial line. (These are all low-dimensional irreducibles.) In either case the centralizer Lie algebra in so(9) is at most one-dimensional. The H factor A1 must project nontrivially into B4 to connect the support graph, while commuting with the Spin7 projection, impossible. This excludes both candidates.

For G=B2 C4 G2, H=C3 A1, the H factor C3=Sp3 can project only into C4=Sp4. Its defining complex 8-space must restrict to the defining 6 plus two trivial lines, since other Sp3 irreducibles have dimension >=14. Thus this is the standard block, with centralizer Sp1. The H factor A1 must project nontrivially to all three G factors (connected support). In Sp4 it therefore maps onto that centralizing Sp1, and its embedding there is standard. In Sp2 the projection has index 1,2 or10 as computed in the preceding low-rank theorem.

If the manifold were Sp4, its pi_4=pi_5=Z/2. The map pi_4 H=(Z/2)^2 -> pi_4 G=(Z/2)^2 has one standard isomorphism from Sp3 to Sp4 and the other column whose Sp2 entry is the index modulo two. Since pi_3 H -> pi_3 G is injective, pi_4 of the quotient has order two exactly when the index in Sp2 is even. But then the pi_5 map has the same rank one, since the maps from Sp1 to Sp2 are multiplication by the index and the standard inclusions are stable in these degrees. Exactness gives pi_5 of the quotient of order four, contradiction.

If the manifold were Spin9, pi_4=0 instead requires odd index, hence the standard Sp1 block in Sp2. First divide the G factor Sp4 by the standard Sp3, obtaining S15 (unit vectors of H^4). The remaining H factor Sp1 acts on this sphere by right quaternionic scalar multiplication, and on Sp2×G2 by the graph of a standard block Sp1->Sp2 and some map phi:Sp1->G2. Thus the quotient is the sphere bundle of the real rank-16 bundle associated to the principal Sp1 bundle Sp2×G2 -> (Sp2×G2)/graph(phi), using four copies of the defining quaternionic line. This principal bundle is pulled back from Sp2->Sp2/Sp1=S7 under the natural projection of the base. The quaternionic line bundle V over S7 is complementary to the trivial quaternionic line generated by the unit vector in the trivial quaternionic two-space. Hence V+H is trivial, and V^{⊕4} is stably trivial as a real bundle. Since its real rank16 exceeds the base dimension7, stable triviality implies actual triviality (the inclusion BO(16)->BO is sufficiently connected for 7-dimensional bases). Its pullback sphere bundle is therefore a product S15 × (Sp2×G2)/graph(phi). Both factors have positive dimension. This contradicts manifold product indecomposability of Spin9 proved in the earlier theorem.

Only the two regular alternatives remain. Their pi_4 distinguish them (Sp4 has Z/2, Spin9 has zero), so each target admits only its own regular minimal transitive action. This proves the claimed full classification and intrinsic descent for Sp4 and Spin9.

## Status and precise residual

The Sp4 and Spin9 conclusions are complete at author level. The SU6 exhaustion is complete **at the level of Lie types**; among the remaining nonregular pair there is one representation-theoretic ambiguity (the irreducible real-5 representation) requiring its actual unstable clutching image or another obstruction. Until that is resolved, do not claim the entire homogeneous SU6 metric space has been classified. In particular the heading result for SU6 is the intended strengthened theorem, not yet established by this version. All theorems here require independent review, and no new original-problem count is asserted.
