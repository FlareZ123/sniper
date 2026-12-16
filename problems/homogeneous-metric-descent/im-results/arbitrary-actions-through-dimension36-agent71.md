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
* In (A4 C3; B2), the two H projections must be nontrivial by connectedness. Into Sp3 the only nontrivial symplectic complex six-dimensional representation of Sp2 is the defining 4 plus two trivial lines (a real-type 5 plus a trivial line is not symplectic). Thus this projection is the standard block. Into SU5 there are exactly two possibilities: defining 4+1, or irreducible real 5. The latter must be excluded by an actual invariant, not dimension or faithfulness.

### The real-5 graph is excluded by a Steenrod operation

Let M=(Sp3×SU5)/graph(phi), where the Sp2 projection to Sp3 is standard. This is a principal SU5 bundle over Sp3/Sp2=S11. In cohomology degrees 3 and 7 the fiber restriction H^*(M;Z)->H^*(SU5;Z) is an isomorphism: the base has no positive cohomology below degree11. Write y in H^7(M;Z) for a generator. For the orbit projection p:G->M its pullback is

    p^* y = a u + v,

up to signs, where u and v are the transgressive degree-seven generators of H^*(Sp3;Z) and H^*(SU5;Z). There are no other degree-seven terms. Its restriction to the graph H is zero, since the orbit map is constant on H. The standard Sp2->Sp3 pulls u to the degree-seven generator up to sign.

If phi is the real-5 irreducible, its pullback of the transgressive SU5 degree-seven generator is divisible by 4 in H^7(Sp2;Z). Indeed the weights of that complexified real representation are 0, ±(x1+x2), ±(x1-x2) for the symplectic torus roots ±x1,±x2. Its fourth Chern class is (x1^2-x2^2)^2=q1^2-4q2, where q_i are the symplectic elementary classes in the squared roots. Cohomology suspension kills the decomposable q1^2 and maps q2 to the degree-seven generator. Hence a is even, and in mod-two cohomology p^* y=v.

The base degree-eleven class pulls nontrivially back to M, even mod two: in the sphere-base Serre spectral sequence the only possible incoming differential to (11,0) is d11 from H^10(SU5), generated by the product of the degree-three and degree-seven classes, both permanent cycles. The derivation rule forces it to vanish. The same argument for Sp2->Sp3->S11, whose fiber's degree-ten group is also generated by that product, proves that the base generator pulls back nontrivially to Sp3. Thus H^11(M;F2)->H^11(G;F2) is nonzero on the base generator.

If M were SU6, H^7 and H^11 mod two would both have rank one, with Sq^4 of the degree-seven generator equal to the nonzero degree-eleven generator. This is the standard formula Sq^{2k} x_{2i-1}=binom(i-1,k)x_{2(i+k)-1} on the indecomposable SU generators, obtained by cohomology suspension from the Wu formula on Chern classes; take i=4,k=2. There are no decomposable degree-eleven terms. Naturality would give nonzero p^*(Sq^4 y), by the preceding base calculation. But p^* y=v comes entirely from SU5, and H^11(SU5;F2)=0, so Sq^4(p^* y)=0. Contradiction.

Therefore phi must be the defining 4+1 block, unique up to group automorphism/conjugacy. The homogeneous pair is exactly the standard Sp3×SU5 realization of SU6, and the previous exact rotation-stabilizer criterion applies. Together with the regular alternative this proves the full arbitrary-metric SU6 conclusion.

## 3. Sp(4) and Spin(9): exact exhaustion

The only nonregular candidate H of types C3 or B3 with G=B2 B4 G2 can project nontrivially only to B4, by dimensions. Here B4=Spin9. To embed Sp3 into Spin9 would require a nontrivial real representation of dimension9. Its defining quaternionic complex six-dimensional representation has real dimension12; the next complex irreducibles have dimension at least14. Thus no such embedding exists. To embed Spin7 into Spin9 the real 9-space must contain its vector 7 plus two trivial lines or its real spin 8 plus a trivial line. (These are all low-dimensional irreducibles.) In either case the centralizer Lie algebra in so(9) is at most one-dimensional. The H factor A1 must project nontrivially into B4 to connect the support graph, while commuting with the Spin7 projection, impossible. This excludes both candidates.

For G=B2 C4 G2, H=C3 A1, the H factor C3=Sp3 can project only into C4=Sp4. Its defining complex 8-space must restrict to the defining 6 plus two trivial lines, since other Sp3 irreducibles have dimension >=14. Thus this is the standard block, with centralizer Sp1. The H factor A1 must project nontrivially to all three G factors (connected support). In Sp4 it therefore maps onto that centralizing Sp1, and its embedding there is standard. In Sp2 the projection has index 1,2 or10 as computed in the preceding low-rank theorem.

If the manifold were Sp4, its pi_4=pi_5=Z/2. The map pi_4 H=(Z/2)^2 -> pi_4 G=(Z/2)^2 has one standard isomorphism from Sp3 to Sp4 and the other column whose Sp2 entry is the index modulo two. Since pi_3 H -> pi_3 G is injective, pi_4 of the quotient has order two exactly when the index in Sp2 is even. But then the pi_5 map has the same rank one, since the maps from Sp1 to Sp2 are multiplication by the index and the standard inclusions are stable in these degrees. Exactness gives pi_5 of the quotient of order four, contradiction.

If the manifold were Spin9, pi_4=0 instead requires odd index, hence the standard Sp1 block in Sp2. First divide the G factor Sp4 by the standard Sp3, obtaining S15 (unit vectors of H^4). The remaining H factor Sp1 acts on this sphere by right quaternionic scalar multiplication, and on Sp2×G2 by the graph of a standard block Sp1->Sp2 and some map phi:Sp1->G2. Thus the quotient is the sphere bundle of the real rank-16 bundle associated to the principal Sp1 bundle Sp2×G2 -> (Sp2×G2)/graph(phi), using four copies of the defining quaternionic line. This principal bundle is pulled back from Sp2->Sp2/Sp1=S7 under the natural projection of the base. The quaternionic line bundle V over S7 is complementary to the trivial quaternionic line generated by the unit vector in the trivial quaternionic two-space. Hence V+H is trivial, and V^{⊕4} is stably trivial as a real bundle. Since its real rank16 exceeds the base dimension7, stable triviality implies actual triviality (the inclusion BO(16)->BO is sufficiently connected for 7-dimensional bases). Its pullback sphere bundle is therefore a product S15 × (Sp2×G2)/graph(phi). Both factors have positive dimension. This contradicts manifold product indecomposability of Spin9 proved in the earlier theorem.

Only the two regular alternatives remain. Their pi_4 distinguish them (Sp4 has Z/2, Spin9 has zero), so each target admits only its own regular minimal transitive action. This proves the claimed full classification and intrinsic descent for Sp4 and Spin9.

## Status

The SU6, Sp4 and Spin9 classifications are complete at author level, including the potentially nonstandard real-5 embedding in SU6, excluded by the mod-two cohomology operation. All theorems require independent review, and no new original-problem count is asserted.
