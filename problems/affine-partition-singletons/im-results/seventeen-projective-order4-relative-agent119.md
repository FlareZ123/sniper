# Relative order-four projective action: complete size-277 exclusion and all 272-graph cases

Agent119, 2026-12-12 (consolidates 2026-12-11 results). Author-level analytic and exact finite result; independent review pending. This does not exclude arbitrary order-four projectivities or change the unrestricted bound.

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

The final size277 count case j=7, f=17, n=260 is excluded in the next section. At size276 j=5,6,7 remain, and at size275 j=5,6,7 remain. These restrictions are not an unrestricted solution.

## j=7, f=17 (size277): complete exclusion

There is exactly one unused direction on each axis, u_* and w_*. Fix a nonzero W functional ℓ. For k=1,2,3,4 let P_k(u)=(1/4)Σ_{w∈K(u)}ℓ(w)^{4k}, homogeneous polynomial of degree 4k (the full W sum vanishes since each ℓ value occurs 17 times). For k<4 the selected join contributes zero, so P_k is the power sum of the residual quarter-ray projected values cℓ(v_t)^4. For k=4 the selected join instead contributes 4 if ℓ is nonzero on its W endpoint, and 0 otherwise. Put E2=(P1²−P2)/2, E3=(P3−P1 P2+E2 P1)/3 and D=P4−P1 P3+E2 P2−E3 P1. This is homogeneous of degree16. At every used U direction, its three residual quarter-ray values have fourth elementary symmetric sum zero; Newton's identity therefore gives D=4 times the indicator that ℓ does not annihilate the join endpoint. At the single unused row, all seven quarter-rays are residual and D=−4e4 of their seven projected values.

For any homogeneous binary polynomial of degree16 over F17, the sum of its evaluations on (1,t), t∈F17, and (0,1) is zero: every monomial sums to zero, including y^16 whose finite sum −1 cancels its infinity value. The used join endpoints are exactly all W directions other than w_*. Thus if ker ℓ=w_*, the sum over used U directions is 17·4=0; otherwise it is 16·4=−4. Consequently the heavy row must satisfy the exact scalar condition

    e4({c_i ℓ(v_i)^4 : i=1,…,7}) = 0 if ker ℓ=w_*, and −1 otherwise.

This applies to all 18 projective functional directions, since rescaling ℓ scales e4 by its 16th power (=1). The following exact classification and transposed scalar moment obstruction use this necessary condition without an order-eight symmetry.

### Exact heavy-profile classification

Let the unique unused W direction be infinity, and take representatives v_t=(1,t) for t∈F17 and v_∞=(0,1). Since a full radial line is forbidden, at most three labels lie on a direction. A seven-label profile therefore occupies at least two finite directions. The stabilizer of infinity on W induces t↦at+b (a≠0). Its additional overall scalar multiplies every finite label by any d∈μ4 (the fourth powers in F17*); at infinity it multiplies labels by da^4. These coordinate changes preserve the displayed e4 condition: the kernel of the pulled-back functional changes by the coordinate transformation, and multiplying all four factors by d contributes d^4=1. Normalize two occupied finite directions to 0 and 1 and one of the labels at 0 to 1.

The exact [standalone C++ certificate](../sims/Order4SevenLabelsAgent119.cpp) enumerates every distinct normalized seven-label subset, with no full radial line. For each of the four possible least labels on direction 1 (ordered 1,4,13,16), fix that label and (0,1); choose the other five distinct labels in ascending index order, excluding earlier direction-1 labels, and cap each directional multiplicity at three. Each of the 43,408,512 profiles is thus visited exactly once in this normalization. Evaluate e4 by the elementary recurrence E_j←E_j+xE_(j−1), j=4,3,2,1, for each projected value x. Functionals x and y−ax (a∈F17) exhaust the 18 kernels; in the code ell_a(x,y)=y−ax, ell_17=x. Successive remaining counts, in kernel order ∞,0,1,…,16:

    1477688 596362 244056 120294 60256 30258 14996 6711 2457
    1042 395 135 65 20 12 8 5 5

The five survivors (t,c), with 17 denoting infinity, are:

    (0,1) (1,1) (4,1) (5,1) (11,4) (17,1) (17,4)
    (0,1) (1,1) (7,1) (9,4) (11,1) (17,4) (17,16)
    (0,1) (1,1) (7,4) (13,1) (14,1) (17,1) (17,4)
    (0,1) (1,4) (2,1) (5,1) (14,1) (17,1) (17,13)
    (0,1) (1,13) (4,13) (13,13) (16,13) (17,13) (17,16)

The same certificate enumerates the 1,088 coordinate changes (a,b,d), obtaining an orbit of size 272 for the canonical profile

    (0,4), (1,1), (4,1), (13,1), (16,1), (∞,1), (∞,13).

Its intersection with the normalization is exactly the five profiles above (both inclusions checked). Hence there is precisely one allowed heavy-profile orbit. In particular its five finite occupied directions form an affine translate/dilate of {0,1,4,13,16}, with one label on each, and two labels at infinity. This is a necessary local profile, not a spread construction.

### Transposed profile and scalar first/third-moment contradiction

Interchange U and W. The relative C4 action becomes projectively the same relative scalar action with inverse generator, and all hypotheses, including uniqueness of the unused directions, persist. Therefore the unique unused W column has the same heavy-profile classification in its U coordinates. Normalize the original heavy U row to the canonical profile above by a W coordinate change. Put its U direction at infinity. A U change fixing infinity with arbitrary affine action t↦at+b on finite directions can be chosen to fix the actual representative (0,1) of infinity (multiply its matrix by a^-1). It does not change the normalized heavy row. Use this freedom to make the five occupied finite directions of the heavy column exactly T={0,1,4,13,16}. No normalization of the column's labels is required.

Every finite U row has three residual quarter-ray labels (in addition to its full selected join). Its number of residual labels on finite W directions is exactly n(t)=2 for t∈T, and 3 otherwise: the heavy-column classification gives one label at each of those five finite U directions and none at the others. For the W functional x (annihilating the unused W direction), the polynomial moments P1 and P3 have degrees 4 and 12; the full selected join contributes zero in both. At finite U directions they are respectively the sums of c and c^3 of exactly n(t) elements of μ4, repetitions allowed because directions may differ. The canonical heavy row gives P1(∞)=4+4=8, P3(∞)=4+4^3=0. Thus on the finite chart P1(t)=8t^4+dt^3+ct^2+bt+a and P3(t) has degree at most 11.

For n=2 and n=3, the sum modulo 17 of n elements of μ4 uniquely determines their sum of cubes (when feasible). This is a finite elementary lemma: enumerate the 4^n ordered tuples and check that every common sum has the same cube sum; the certificate does so directly. For every choice of (a,b,c,d)∈F17^4, compute P1(t) at all 17 finite t, reject if a required n(t)-tuple does not exist, and obtain the uniquely forced P3 values y_t otherwise. Every polynomial of degree ≤11 satisfies

    Σ_(t∈F17) t^j y_t = 0  (j=0,1,2,3,4)

since all monomial degrees are ≤15 and each corresponding power sum is zero in F17 (including exponent zero). The exact certificate exhausts all 83,521 quartics; 1,764 pass the first-moment feasibility test, zero pass these five third-moment identities. This last result was also independently calculated during development by a Python combinations-with-replacement enumeration and direct power sums. Consequently the local heavy-profile orbit cannot extend to even the scalar moment requirements on the two axes.

**Conclusion.** No maximal partial spread of size 277 in PG(3,17) is invariant under the split relative scalar C4 action: all j=4,5,6,7 cases are now excluded. Sizes 275 and 276 still have j=5,6,7 branches; this is not an exclusion of other order-four projectivities or an unrestricted singleton lower-bound improvement.

Reproduce the two new finite steps together with `g++ -O3 -std=c++17 Order4SevenLabelsAgent119.cpp -o check && ./check` (do not define NDEBUG). Expected final lines: `survivors 5`, `canonical orbit size 272; normalized representatives 5`, `quartic polynomials 83521; P1-compatible 1764; P3-compatible 0`. All arithmetic is exact mod 17; no solver, random sampling, or timeout cutoff.
