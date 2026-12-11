# Relative order-four projective action: all 272-graph cases and additional size-277 exclusions

Agent119, 2026-12-11. Author-level analytic and exact finite result; independent review pending. This does not exclude arbitrary order-four projectivities or change the unrestricted bound.

Consider the split relative scalar C4 action (u,w)→(u,λw), λ order 4 on W, in PG(3,17). As in the split half-scalar proof, an improving maximal partial spread has no selected axes (their number 2 would give the wrong residue mod 4). It has f selected joins and n=288−4j graphs, f=4j+2−δ, δ∈{13,14,15}. At a used direction a selected join fills a whole radial line, leaving j−4 quarter-rays of interior holes. At an unused direction all j quarter-rays are holes. Hence j∈{4,5,6,7}. Used W columns have (j−4) quarter-rays, fewer than four, so an unused U row cannot contain a full radial line: its other endpoint would be unused, and the hole join would be addable.

Write H_d=F_d/4 for the degree-d moment tensor, d=4,8,12. Full selected joins have zero moment for d<16. Each quarter-ray label (t,c), c∈μ4={1,4,13,16}, contributes c^(d/4)R_d(v_t). Each H_d is homogeneous polynomial of degree d, as proved in the split half-scalar theorem.

## j=4, n=272 (all three target sizes)

Used rows have no residual holes, so H4,H8 vanish at all f=3,4,5 used directions. If H4 is identically zero, any unused row is a sum of four orbit contributions on at most four distinct rays. Independence of those R4 tensors forces the coefficient sum on each ray to be zero. The only proper nonempty zero-sum subset of μ4 is an opposite pair. A full ray is forbidden, so every unused row is two half-rays. The H8 two-ray rigidity argument in the split half-scalar theorem, j=2 case, applies directly (it uses the hole-row structure and degree-eight polynomial, not the group on the actual graph lines). Thus H4 cannot vanish identically. This already excludes f=5.

For f=3,4, normalize three used U directions to infinity,0,1. If f=4 the fourth is a=2,…,16. Define g(t)=t(t−1) when f=3, or t(t−1)(t−a) when f=4, with the appropriate homogeneous factor at infinity. On the finite chart H4/g has degree ≤4−f and H8/g degree ≤8−f. Enumerate all C(72,4) quarter-ray profiles, remove full radial lines, and group by H4 (base17 key). We deliberately ignore used W directions and column constraints; zero survivors in this relaxation suffice.

At a nonzero H4 anchor row normalize its W directions: if two distinct rays, map them to 0,infinity; if ≥3, map three to 0,1,infinity. This is possible by triply transitive PGL2(17); the GL2 lift preserves quarter-ray labels. The anchor profile is therefore among the enumerated profiles having these directions. This normalization imposes no W mask.

For f=4, H4/g is constant, determined by the normalized first unused row. Require every unused row's H4 to occur among the profile keys. For each such system, choose five rows with smallest distinct H8/g value domains, enumerate their degree-four interpolant, test all other rows for domain membership. All 15 a choices exhausted, zero H8 survivors. There are 1,028,160 nonzero-H4 profiles, 459,072 keys, 4,192 normalized anchors. Every a gives at most 113,144 interpolation nodes, zero survivors; max anchor product 256.

For f=3, H4/g is linear, not identically zero. If H4(2)≠0, normalize row 2 and enumerate every H4 key at row 3. If H4(2)=0, H4(3)≠0, normalize row 3 and use zero at row 2. Interpolate the linear quotient and check all 15 unused rows. Choose six smallest distinct H8/g domains, enumerate degree-five interpolants and check all remaining rows. No cutoff in the search. There are 1,028,772 profiles (including H4=0), 459,073 distinct keys and 4,104 normalized nonzero anchor keys. The first case was executed in two disjoint ranges of anchor keys, [0,2100), [2100,4104):
- first: 964,053,300 anchor pairs, 335,731 compatible H4 systems, 15,396,604 H8 nodes, zero survivors;
- second: 919,982,292 anchor pairs, 274,121 compatible H4 systems, 11,895,036 H8 nodes, zero survivors.
The zero-at-2 case: 4,104 anchor pairs, 1,248 compatible H4 systems, 460,504 H8 nodes, zero survivors. The first run was interrupted after its logged completed anchor 2100; the restarted range begins exactly at 2100. The optional H12 checks are never reached. Standalone [four-join C++](../sims/Order4FourJoinsAgent119.cpp), [three-join C++](../sims/Order4ThreeJoinsAgent119.cpp), g++ -O3 -std=c++17. Three-join program accepts range start/end for the first case, and always also tests the second case; no arguments tests all.

## j=5, f=9 (size277)

Each used row has exactly one quarter-ray. The 2×4 Hankel minors of H4 have degree eight and vanish at nine used directions, hence identically. As in pure rigidity, a nonzero rank-one tensor over F17(P1) gives a rational direction map of degree≤1. At least two directions occur in the nine used rows (a W column has at most five quarter-rays); thus the map has degree one. Consequently H4=cR4(Lu), L invertible and c a fourth power by a used row. In particular H4 is nonzero everywhere, and at any unused row a W basis change makes it R4(1,0).

For any W linear functional ℓ, the scalar moment identity P2=P1² holds at all nine used directions, where P1=H4 evaluated by ℓ and P2=H8 evaluated by ℓ. It is degree eight in U, so holds identically. At the normalized unused row H8=R8(1,0), because evaluation equality holds for all linear functionals, and the degree-eight binomial coefficients are nonzero mod17. The five quarter-ray labels have at most five directions. Independence of any ≤6 distinct R8 tensors forces the target direction (1,0) to occur. Now all directions involved in H4 are among those same ≤5, so independence of R4 forces every other direction to have both Σc=0 and Σc²=0. The only nonempty subset of μ4 with both zero is the whole μ4 (opposite pairs have nonzero square sum). A full radial line is forbidden. Therefore all five labels must be on the target direction, impossible because only four labels exist there.

## j=6, f=13 (size277)

The [prior degree-12 Newton identity and six-orbit census](seventeen-projective-order8-axisfour-agent119.md), section 2, uses only the relative C4 row shape and polynomial moments, not the extra order-eight action. Thus it applies unchanged: the 13 two-orbit used rows force the Newton defect identically zero; of 156,238,908 heavy profiles exactly 6,528 radial-line-free profiles survive, all three opposite pairs. Then H4 vanishes at the five unused directions, so everywhere. The two-orbit used rows become half-rays, and the rank-jump H8 proof excludes them.

Hence at size277 the only remaining relative C4 count case is j=7, f=17, n=260. At size276 j=5,6,7 remain, and at size275 j=5,6,7 remain. These restrictions are not an unrestricted solution.

## Next-case analytic cut: j=7, f=17 (size277)

There is exactly one unused direction on each axis, u_* and w_*. Fix a nonzero W functional ℓ. For k=1,2,3,4 let P_k(u)=(1/4)Σ_{w∈K(u)}ℓ(w)^{4k}, homogeneous polynomial of degree 4k (the full W sum vanishes since each ℓ value occurs 17 times). For k<4 the selected join contributes zero, so P_k is the power sum of the residual quarter-ray projected values cℓ(v_t)^4. For k=4 the selected join instead contributes 4 if ℓ is nonzero on its W endpoint, and 0 otherwise. Put E2=(P1²−P2)/2, E3=(P3−P1 P2+E2 P1)/3 and D=P4−P1 P3+E2 P2−E3 P1. This is homogeneous of degree16. At every used U direction, its three residual quarter-ray values have fourth elementary symmetric sum zero; Newton's identity therefore gives D=4 times the indicator that ℓ does not annihilate the join endpoint. At the single unused row, all seven quarter-rays are residual and D=−4e4 of their seven projected values.

For any homogeneous binary polynomial of degree16 over F17, the sum of its evaluations on (1,t), t∈F17, and (0,1) is zero: every monomial sums to zero, including y^16 whose finite sum −1 cancels its infinity value. The used join endpoints are exactly all W directions other than w_*. Thus if ker ℓ=w_*, the sum over used U directions is 17·4=0; otherwise it is 16·4=−4. Consequently the heavy row must satisfy the exact scalar condition

    e4({c_i ℓ(v_i)^4 : i=1,…,7}) = 0 if ker ℓ=w_*, and −1 otherwise.

This applies to all 18 projective functional directions, since rescaling ℓ scales e4 by its 16th power (=1). Normalize w_* to infinity and enumerate seven distinct labels among the 72, excluding full radial lines, using this two-valued elementary-symmetric condition. No census of this final branch has been executed. It is an explicit necessary condition for the remaining size277 relative C4 case and does not rely on an order-eight symmetry.
