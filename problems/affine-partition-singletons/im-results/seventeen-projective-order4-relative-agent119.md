# Relative order-four projective action: complete exclusion at sizes 275–277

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

The final size277 count case j=7, f=17, n=260 is excluded in the next section. The size276 cases are all excluded below, as is size275 j=5; all size275 cases are also excluded below. These restrictions are not an unrestricted solution.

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

**Conclusion.** No maximal partial spread of size 277 in PG(3,17) is invariant under the split relative scalar C4 action: all j=4,5,6,7 cases are now excluded. The next section also excludes size276 j=5. This is not an exclusion of other order-four projectivities or an unrestricted singleton lower-bound improvement.

Reproduce the two new finite steps together with `g++ -O3 -std=c++17 Order4SevenLabelsAgent119.cpp -o check && ./check` (do not define NDEBUG). Expected final lines: `survivors 5`, `canonical orbit size 272; normalized representatives 5`, `quartic polynomials 83521; P1-compatible 1764; P3-compatible 0`. All arithmetic is exact mod 17; no solver, random sampling, or timeout cutoff.

## j=5, f=8 (size276): both Hankel-rank cases excluded

There are eight light (used) U rows, each with one residual quarter-ray label, and ten heavy rows with five. Each used W column has one residual label, and each unused column five. No heavy row contains a full radial line. Write H4=(h0,…,h4), with h_j the coefficient of the degree-four Veronese tensor in the normalized monomial coordinates (thus evaluation by a linear functional uses binomial coefficients). The 2×4 Hankel matrix M=(h_(i+j))_(i=0,1;j=0,…,3) has nonzero rank one at all eight light rows. Every maximal minor is a homogeneous polynomial of degree eight vanishing at these eight directions, hence a constant multiple of their degree-eight product g.

**Generic rank one.** If the minors vanish identically, the pure moment argument of [split half-scalar rigidity](split-half-scalar-deficiency-agent119.md) applies: the rational pure direction map has degree at most one by the subline degree bound; it is nonconstant because one W column contains at most five residual labels, whereas there are eight light rows. Consequently H4=cR4(Lu), L invertible and c a nonzero fourth power (check a light row). Changing W coordinates, absorb a fourth root of c into L and obtain H4=R4(u) globally, with the same normalized representatives in U and W. The eighth-moment defect tensor Q=H8−H4^2 (where the square means square of the evaluation polynomial in a W functional, converted back to tensor coordinates) has degree eight in U and vanishes at every light row. Therefore Q(u)=g(u)Q0 for one fixed tensor Q0.

Classify a heavy row with target direction t and fourth moment R4(v_t). A subset of at most three distinct labels on any single ray sums to zero only when it is an opposite pair. Independence of at most five distinct R4 rays implies that a five-label row with at most four distinct directions consists either of the target singleton label 1 and two opposite pairs on distinct nontarget rays, or of the three target labels μ4 minus {-1} and one opposite pair on another ray. In both cases Q is a nonzero sum of two distinct R8 rays with coefficients ±2 (the target triple contributes -2 after subtracting the pure square). A five-distinct-ray row containing its target is impossible by the same independence. The sole other type consists of five distinct nontarget rays whose labels c_i∈μ4 give H4=R4(v_t); Q is supported on those five and the target, with nonzero coefficients c_i² and -1.

Two-ray and six-ray defects cannot have equal projective class: their union has at most eight directions, and up to nine distinct R8 rays are independent. If the common defect is two-ray, its two directions are uniquely determined, again by this independence. At least eight of the ten heavy rows have targets outside these two fixed directions; each such row must contain an opposite pair at each fixed direction. This violates even the heavy-column capacity of five. Thus all heavy rows must have six-ray defects.

For the six-ray type we exhaust the 6-subsets S of the 18 projective directions and the six choices of target t in each S. The unique relation among their R4 tensors is given by barycentric weights. With all six directions finite, w_a=1/∏_(b∈S,b≠a)(a-b), which annihilates monomials of degree ≤4 by the leading coefficient in Lagrange interpolation. With infinity in S, use the same formula on the five finite directions and w_∞=-1, cancelling the degree-four leading term. Scale so the target has weight -1, i.e. c_a=-w_a/w_t. Retain the profile iff all five c_a lie in μ4; compute and projectively normalize Q=Σc_a²R8(v_a)−R8(v_t). The [exact Python census](../sims/Order4PureFiveAgent119.py) yields 1,224 admissible profiles and 612 projective Q classes, each occurring at exactly two different target directions. This cannot cover the ten distinct heavy-row targets. Generic rank one is excluded.

**Generic rank two.** Some maximal minor is nonzero, and all are multiples of g. Hence the Plücker point of the row span of M is constant, a fixed two-dimensional subspace E of F17^4. At any light row the pure direction v contributes R3(v) to E (the specialized rows are contained in E). At least two W directions occur, because eight light labels cannot all lie in one column of capacity five. At most two occur because any three distinct R3 rays are independent. Change W coordinates to put those two directions at 0 and infinity. The Hankel row span is now the span of R3(0),R3(∞), so h1=h2=h3=0 identically. Thus H4=A R4(0)+B R4(∞), with A,B nonzero quartic forms. Every light row zeros exactly one of A,B. Each nonzero quartic has at most four projective roots, so there are exactly four light rows of each type, and A and B have no common roots and are nonzero at every heavy row. The two W columns 0 and infinity must be unused, since they have four light labels each; their total capacity is five each. At least eight of the ten heavy rows therefore have no residual labels at either endpoint.

For each W functional, H8−H4^2 vanishes on the eight light rows. Since AB is a nonzero degree-eight form with those eight roots, this tensor is AB times a fixed degree-eight W tensor Q0. On a heavy row avoiding both endpoints, take its five distinct labels from the 64 labels of finite rays t∈F17*, with no complete radial line. Let h4_j=Σc t^j, h8_j=Σc² t^j. The requirements are h4_1=h4_2=h4_3=0, A=h4_0≠0, B=h4_4≠0. The tensor Q0 has coordinates

    Q_j=(h8_j−A²[ j=0 ]−AB[ j=4 ]−B²[ j=8 ])/(AB).

Here the middle coefficient is AB, not 2AB, because binomial(8,4)=70=2 mod17 and the evaluation polynomial has cross coefficient 2AB. The [exact C++ census](../sims/Order4TwoRayFiveAgent119.cpp) exhausts all 7,623,552 radial-line-free five-label profiles on these 64 labels, retains 896 matching the fourth-moment constraints, and obtains 224 Q tensors. Every Q occurs at four profiles, four (A,B) pairs, and only one ratio A/B. Hence the fixed Q0 forces A(u)/B(u)=r at at least eight different heavy rows. The quartic A−rB must vanish identically, contradicting the disjoint four-root sets. Generic rank two is excluded.

Thus size276 with j=5,n268,f8 is impossible. The next section also excludes size276 j=6; j=7 remains at size276, and j=5,6,7 at size275. The six-ray and ratio censuses are small, exact and cutoff-free; they do not require enumeration of graph lines or join permutations.

## j=6, f=12 (size276): constant third-Newton-defect classification and interpolation

There are twelve light U rows (two residual quarter-labels each) and six heavy U rows (six labels each); likewise on W. For a W functional, let E3 be the third elementary symmetric polynomial of the residual projected fourth powers. Newton gives 6E3=2P3−3P1P2+P1³, so E3 is a degree-twelve homogeneous polynomial in U, valued in degree-twelve forms in the W functional. It vanishes on all twelve light rows. With g the degree-twelve product of their linear factors, E3=gC for a constant W form C. The C=0 case was already excluded by the [six-orbit census and rank-jump argument](seventeen-projective-order8-axisfour-agent119.md), §2 (which explicitly covers f=12 when E3=0).

For C≠0, each heavy row has a nonzero E3, with the same projective form class. There are two useful analytic shortcuts.

* If H4 is identically zero, a heavy profile on at most five different rays has each ray's sum zero by Veronese independence, hence three opposite pairs (E3=0, impossible). Otherwise six distinct rays occur. Their H8 weights c² are all nonzero, and its 5×5 Hankel matrix has rank at least 4: factor as a 5×6 Vandermonde matrix, invertible diagonal, and transpose, giving rank ≥5+5−6=4. Each light row, having H4=0, is an opposite pair on one ray and has Hankel rank one for H8. A nonzero 4×4 H8 minor would have degree 32 and vanish to order at least 3 at each of twelve light directions (subtract multiples of a nonzero specialized row in the local ring). This exceeds its degree. Thus H4 cannot vanish identically.
* If all profiles in the fixed nonzero projective E3 class have their H4 in one fixed vector line (zero allowed), the polynomial H4 is globally in that line, since it is in it at six distinct heavy points and its degree is four. At least eight of the twelve light points then have nonzero H4. A nonzero two-label moment determines its ray support uniquely by independence of any four R4 rays. A fixed nonzero projective H4 class therefore uses the same one or two rays at all those light points, exceeding column capacity six. This eliminates every E3 class with at most one nonzero projective H4 value.

For the other classes the following exact enumeration gives a complete obstruction, without requiring graph-line construction, selected-join permutation, or even the column-capacity test at the final interpolation stage.

### Complete finite reduction

The [standalone C++17 certificate](../sims/Order4SixDefectAgent119.cpp) uses labels 4t+i, t=0,…,17 and c=4^i mod17; 17 is infinity. It visits all 156,238,908 six-subsets by splitting each sorted set uniquely into its first and last three labels. Reject any full radial line. Quotient by simultaneous scaling of labels by μ4, which multiplies E3 by d³ and H4 by d, preserving their projective keys. Specifically use the lexicographically least sequence of 18 four-bit directional masks among all four rotations; the comparison retains exactly the rotations tied on the previous masks. For E3≠0 the scalar action is free since d³=1 in μ4 only for d=1. The zero class has 3,264 canonical profiles, all checked to be three opposite pairs, representing 6,528 actual profiles. This agrees with the prior direct zero census.

Store projectively normalized E3 by its evaluations on the 13 distinct projective functional directions x and y−ax (a=0,…,11). These evaluations determine a degree-twelve binary form, since a nonzero such form has at most twelve roots. The base-17 integer key is exact (17^13 fits uint64), normalized by the first nonzero entry. Likewise use five normalized H4 monomial coordinates for its projective key. Precompute E1,E2,E3 on triples and use E3(A∪B)=E3(A)+E2(A)E1(B)+E1(A)E2(B)+E3(B) to compute the defect quickly. Sorting records by E3 key and H4 key partitions all nonzero classes exactly:

    all six-subsets                 156238908
    canonical radial-line-free       39051108
    canonical E3=0                       3264
    canonical E3≠0                   39047844
    distinct nonzero E3 classes      38323746
    at most one nonzero H4 class     37895040
    multiple nonzero H4 classes        428706

The one-line shortcut excludes the 37,895,040 classes. On the other 428,706 classes use projective W changes: enumerate all 4,896 invertible 2×2 matrices modulo overall scalar, with first nonzero entry one, act on the labels using the actual representative normalization (multiply c by the fourth power of the resulting vector scale), and mark every E3 key in the orbit. This yields exactly 120 W class representatives, covering all 428,706. Independently enumerate the six-element heavy U masks under the same projective group (acting on directions), yielding exactly ten representatives. These changes are valid independent U and W coordinate changes commuting with the relative scalar action.

For a fixed W class key C0 normalized as above, and one heavy U mask, write E3(u)=c g(u) C0. There are only four choices of c modulo μ4, represented by 1,2,3,6 (global W scalar changes multiply c by d³ for d∈μ4). The certificate evaluates g as product of normalized light-root factors, including the factor x if infinity is light. For each of six heavy rows u, each canonical profile of the given class has raw first nonzero E3 evaluation r. Its four label scalings have raw scalar r d³; choose the unique d if r d³=cg(u), otherwise discard that profile for this row. Thus every actual six-label profile is covered, including its nonprojective H4 and H8 values.

For the six heavy positions there is precisely one linear relation among evaluations of a degree-four form, with all weights nonzero. Use the same barycentric weights as the pure five-label argument (on six finite points use inverse products, or with infinity use five finite inverse products and infinity weight -1). Enforce this vector relation on the six H4 values by a 3+3 exact meet-in-the-middle search on the five base-17 coordinates, retaining all matching triples, not merely one representative. Reject all-zero H4 by the analytic shortcut above. Interpolate H4 from five heavy anchors using exact Gaussian elimination over F17 and test each light row against the full raw H4 table of all 2-subsets of the 72 labels. For each feasible system, choose three light anchors with smallest profile domains, enumerate every profile triple, interpolate the degree-eight H8 tensor from the six heavy and three light anchors, and require every remaining light row to have a profile with both the prescribed H4 and H8. This is a relaxation of the full spread problem, so zero survivors is decisive.

Completed local run (g++ -O3 -std=c++17, no cutoff, about 635 MB maximum resident set):

    W orbit representatives                        120
    U mask representatives                         10
    W-class / mask / scalar-coset cases           4800
    nonempty six-row domains                       461
    heavy H4 relation matches                     7173
    all light H4 feasible                           12
    H8 anchor tuples tested                         12
    all light H8 feasible                            0

Consequently size276 j=6,n264,f12 is impossible even without the extra order-eight symmetry. This extends the earlier zero-defect proof to every nonzero class. This leaves the j=7,n260,f16 size276 branch addressed below; size275 still has j=5,6,7. No unrestricted bound or original-count change.


## Size 276, j=7, n=260, f=16: two heavy rows and columns

This completes the relative C4 exclusion at size 276. Normalize the two unused directions on each axis to 0 and infinity, and use the representatives v_t=(1,t) and v_infinity=(0,1). The two heavy rows have seven labels, the sixteen light rows three; the column counts are the same. Write A,B for the heavy row profiles at 0,infinity. For each profile R, let E4(R)(ell) be the fourth elementary symmetric polynomial of the projected labels c ell(v_t)^4.

The degree-sixteen Newton expression D from the size277 section has projective sum zero. At each used row its contribution is 4 if ell does not annihilate the joined W direction and 0 otherwise; at a heavy row it is -4 E4. Since the used columns are all directions other than 0 and infinity, in F17 the heavy pair must satisfy the polynomial identity

    E4(A)(ell)+E4(B)(ell) = -ell(v_0)^16-ell(v_infinity)^16.

In particular the right side is -1 at the two endpoint-annihilating forms x,y and -2 at all other projective forms. Both heavy profiles are radial-line-free: four labels in one heavy-row cell would require an unused W direction (used W columns have capacity three), and then the missing join line would be entirely holes, contradicting maximality. Transposition gives the same identity for the two heavy column profiles, with labels inverted when comparing the original and transposed cells.

### Exact complementary-profile census

There are 72 labels, indexed 4t+i with infinity t=17 and c in the order (1,4,16,13). Every seven-subset has a label at some finite nonzero direction because each endpoint can hold at most three. The stabilizer of {0,infinity} on W consists of the 32 maps t -> a t or a/t, a nonzero, together with the four independent global fourth-power scalings of labels. On normalized representatives a matrix changes c to c times the fourth power of the coordinate normalization factor. Normalize A to contain (1,1) and choose the lexicographically smallest sorted ID list among all such representatives. To check canonicality, it suffices to try the two projective maps taking each occupied finite nonzero label to the anchor, with the unique global label scaling making its label 1. This covers all 128 transformations that can take a profile to one with the anchor. The common E4 identity is preserved (including the endpoint swap and the global scaling because d^4=1). Independently quotient B by global label scaling, also preserving E4; restore its relative scale later. Its scalar orbit is free because its cardinality is odd. Order its directional four-bit masks lexicographically; the first occupied mask is one of 1,3,5,7 and only mask 5 has a nonidentity stabilizer, rotation by two, resolved by comparing subsequent masks.

The exact enumerator **Order4SevenPairEnumAgent119.cpp** visits all 143,218,999 = binom(71,6) anchor-containing A candidates and retains 11,506,487 canonical radial-line-free profiles. For each it stores the complement key for B, evaluated at the 17 distinct projective forms x and y-a x, a=0,...,15. These 17 values uniquely determine a homogeneous binary form of degree 16; the exact key consists of two base-17 digits in uint16 and fifteen in uint64 (17^15 fits). No floating-point or probabilistic equality is used. Values are computed with precomputed triple/quadruple elementary symmetric sums via the disjoint-union identity for E4. Every B canonical profile is looked up against all matching A records; a prefix bitset and collision-resolving hash table are only accelerators and the full key is checked. The exact B query count is

    (binom(72,7)-18 binom(68,3))/4 = 368051904.

There are exactly 2,509 normalized complementary ordered pairs. The local run used disjoint ranges of the first nonanchor ID for A, and the first occupied direction, first mask, and first tail ID for B. These ranges summed to the stated binomial counts; there were no time/node cutoffs in the completed ranges.

### Heavy row/column crossings and scalar moment filters

Let C,D be the heavy column profiles at W directions 0,infinity expressed in the transposed convention. The four intersection cells must agree as subsets of the four labels, with inversion c -> c^-1 after transposition. In addition, the combined number of labels from the two heavy rows in each light column must be at most three, and likewise for the two heavy columns in each light row.

For every normalized complementary pair, restore the second profile's four relative scalings. For the transposed pair also apply all 128 coordinate transformations above to both members. Deduplicate the resulting domains by the four crossing masks and the ordered two vectors of label counts at the sixteen light U directions (each count 0..3, packed in two bits). Keep only pairs satisfying the light capacity constraints. This is a relaxation: each stored count domain represents at least one actual pair and no feasible pair is lost. For the original rows keep A normalized and restore B's four scalings, test crossing masks against the transposed domains, then impose scalar moment constraints for ell=x and ell=y.

For fixed heavy row profiles and a compatible heavy column count vector, set n(t)=3 minus the number of labels in the annihilated heavy column at row t=1,...,16. There are exactly n(t) nonzero projected labels, each in mu4. For k=1,2,3 the scalar P_k has degree 4k in U. Its values at 0 and infinity are fixed by A,B. Enumerate all 17^3 quartics P1(t)=a+b t+c t^2+d t^3+e t^4 with the given a,e. For each t, the table of sums of n(t) (possibly repeated) members of mu4 specifies allowed P1(t); for n=0,1,2,3 every allowed first sum has a unique cube sum. This is checked by exhaustive four-way recurrence in the program, and the square sum has one or two possibilities. Necessarily, for any degree-d polynomial P with known P(0) and leading coefficient P(infinity),

    sum_{t in F17} t^r P(t) = 0 for 0 <= r < 16-d,
    sum_{t in F17} t^(16-d) P(t) = -P(infinity).

Conversely these independent linear relations characterize degree <=d with the given leading coefficient: the degree <=16 interpolant of the finite values has its high coefficients fixed successively by the power-sum relations. Apply the five relations for d=12 to the forced cube sums, first for both x,y. Then apply the nine relations for d=8 to every possible square-sum assignment; the at most sixteen binary square choices are tested by an exact two-way subset-sum search over nine base-17 coordinates, preserving every possible match when reconstructing scalar solutions. Cache keys encode complete count vectors and endpoint moment data, not hashes alone.

### Actual profile recovery and full fourth tensor

The two scalar tests alone do not ensure that a single profile realizes both projections. Recover all actual C,D by rerunning the transposed transformations and requiring exact crossing masks and count vectors from the surviving scalar cases. For every recovered configuration, reconstruct every P1,P2,P3 scalar solution for x and y (including every square-sum match). For each t, enumerate all 59,640 three-subsets of the 72 labels as possible light rows, keyed by their exact two crossing masks and six scalar moment values. The mask at each heavy column must be the inverted label set of that column at t. Discard empty light domains. A necessary full tensor is H4(t)=sum c R4(v_s) over the three labels in that row. The values H4(0),H4(infinity) are already fixed. Choose three light anchors with smallest domains, enumerate every profile triple, interpolate the degree-four binary tensor in U by exact Gaussian elimination, and test that each other light row has a profile in its domain with the required H4. (The checker also has H8/H12 follow-on stages, but no H4-compatible case is reached.) This is again a relaxation, so zero feasible interpolants proves impossibility.

Completed run of **Order4SevenPairCheckAgent119.cpp**:

    normalized complementary pairs                     2509
    transposed transformed members with cap          1076736
    distinct crossing/count domains                  560016
    nonempty crossing mask keys                         8073
    original row pairs after capacity                   8412
    original row pairs with a crossing domain           8280
    row-pair/count-domain combinations              28940568
    first ell P1/P3 feasible                           368272
    both ell P1/P3 feasible                             17696
    both ell P1/P2/P3 feasible                             32
    actual heavy row/column configurations                 32
    all scalar solution pairs                              32
    all light profile domains nonempty                     24
    full H4 anchor triples tested                      197472
    full H4 feasible                                        0

Reproduce in an empty scratch directory, with C++17 and about 0.6 GB RAM (intermediate A tables about 276 MB). Compile the two sources from sims with g++ -O3 -std=c++17, naming executables enum7 and check7. Then:

    ./enum7 A 0 1
    ./enum7 A 1 8
    ./enum7 A 8 20
    ./enum7 A 20 72
    ./enum7 B 0 18 0 0 72 A_*.bin
    ./check7 cross B_*.bin > cross.txt
    ./check7 square cross.txt > square.txt
    ./check7 configs square.txt B_*.bin > configs.txt
    ./check7 full configs.txt

The B command may instead be split by first-direction half-open range, first mask (0 for all masks), and first-tail half-open range; combine only disjoint ranges and check the total query count. Binary intermediates are local, architecture-native and need not be committed. The source blobs exactly match the locally compiled enumerator/checker.

Thus **no maximal strictly partial spread of size 276 or 277 in PG(3,17) is invariant under the split relative scalar C4 action**. The size275 j=5 case is excluded below, leaving j=6,7. This is not an exclusion of other projective order-four actions or an unrestricted lower-bound change. Independent review is pending.


## Size 275, j=5, n=268, f=7: line-valued defects

Seven light rows have one label each and eleven heavy rows five. Let g be the product of the seven light-root factors. The rank-one light rows imply that every 2x2 minor of the 2x4 Hankel M of H4 is divisible by g; the quotients are linear homogeneous forms. Also Q=H8-H4^2 is divisible by g, with linear tensor quotient F=Q/g.

**Generic Hankel rank one.** The same rational pure-map rigidity as for f=8 applies (at least two directions among seven light labels since a column has capacity at most five). After changing W coordinates H4=R4(u) everywhere. The five-label classification in the size276 section then gives only two-ray signed defects or six-ray defects, all nonzero. The set D of their projective classes is precisely the union of the 306 two-ray classes [R8(a)+R8(b)] and [R8(a)-R8(b)] for unordered distinct directions a,b, and the 612 six-ray classes from the exact barycentric census. The latter classes each occur at just two target directions and are disjoint from the two-ray classes. These 918 classes can meet any projective line in at most three points: the [exact line census](../sims/Order4FiveLinesAgent119.py) enumerates all binom(918,2) pairs, represents their line by the unique reduced row echelon 2x9 matrix over F17, and counts how many pairs give each key. The histogram is 399,483 lines with one pair, 7,140 with three pairs, no other nonzero counts. If a line contains k points of D it occurs exactly binom(k,2) times, proving the bound.

If F has two independent coefficient vectors, [F(u)] on P1 is injective and its image is a projective line. All eleven heavy positions require nonzero classes in D, contradicting the bound three. If F is a constant projective class (its coefficients dependent), the six-ray class cannot occur at eleven distinct targets. For a fixed two-ray class at least nine heavy targets lie outside its two support directions; each such row needs an opposite pair at each of those two rays, exceeding the column capacity five. Thus rank one is impossible.

**Generic Hankel rank two.** The Pluecker coordinates of the generic row plane are linear after dividing by g. If their coefficient vectors are dependent, the row plane is constant and contains the cubic Veronese rays of the light rows, hence exactly two distinct such rays (at least two by capacity; any three independent). Otherwise the image is a projective line in Gr(2,4): the decomposability equations hold identically, since the original coordinates are minors of a matrix of polynomials. Choose two different row planes on this line. Their decomposable exterior 2-vectors have wedge zero because their sum is decomposable (characteristic 17 is odd). Thus their intersection is a line and their sum is a fixed three-dimensional subspace E. Every generic row plane on the Pluecker line is contained in E (all its wedges lie in the exterior square of E). Polynomial specialization shows that both Hankel rows at every position are also in E.

Let ell=(ell_0,...,ell_3) annihilate E. At every light row with pure ray R4(v), its cubic Veronese R3(v) belongs to E, so the binary cubic ell(R3(v)) vanishes on that direction. There are at least two distinct rational roots. If the third root is distinct, all three are rational, say a,b,c; the two Hankel recurrence equations sum ell_j h_j=0 and sum ell_j h_(j+1)=0 cut out exactly the 3-space spanned by R4(a),R4(b),R4(c). Indeed the two shifted nonzero coefficient rows are independent, and these three independent rays satisfy both recurrences. Write H4=A R4(a)+B R4(b)+C R4(c) for quartic coefficient forms. Each light row zeros two of the three coefficients. If all three forms were nonzero they would have at most twelve distinct zeros counted across them, but seven light rows require fourteen. Hence a coefficient is identically zero. If the third root repeats, the corresponding 3-space instead has basis R4(a), tangent derivative of R4 at the repeated root a, and R4(b); the derivative satisfies both recurrences by differentiating the double-root identity and the three vectors are independent (after a basis change a=0,b=infinity, use the first, second, last coordinates). Its coefficient vanishes at all seven light rows, hence identically. Either way H4 belongs to a fixed two-ray span, whose generic rank-two Hankel plane is constant, contradicting a nonconstant Pluecker line. Therefore in every rank-two case H4=A R4(0)+B R4(infinity) after a W basis change, for two nonzero quartic forms A,B.

Light rows split into 3 and 4 labels on the two endpoint rays: each quartic has at most four roots and exactly one coefficient is zero at each light row. Both columns are unused (used capacity one), and their combined remaining capacity is 10-7=3. Thus at least eight of eleven heavy rows avoid both endpoint rays. The seven distinct light roots divide AB, so AB=g L for some nonzero linear scalar form L. Apart from at most one extra root of L, both A,B are nonzero. There are therefore at least seven heavy rows avoiding both endpoints with AB nonzero.

At such rows Q/(AB)=F/L belongs to the same exact affine defect set of 224 vectors from the size276 two-ray census, each vector specifying a unique ratio A/B. The strengthened [C++ affine-line census](../sims/Order4TwoRayLinesAgent119.cpp) independently enumerates all 7,623,552 radial-line-free five-subsets on the 64 nonendpoint labels, retains 896 with nonzero A,B and zero middle H4 coordinates, and confirms the 224-vector set and ratio property. Embed each vector k as (1,k); every pair gives the RREF of a 2x10 matrix with first row (1,k shifted along its line to zero at the second pivot) and second row (0,normalized direction). All 24,976=binom(224,2) pair keys are distinct. Consequently no affine line contains three of these vectors.

The map F/L, away from L=0, is either constant or injective into an affine line: choose a second independent linear form L' and write F=L U+L' V for constant tensors U,V, then F/L=U+(L'/L)V. If V is nonzero, seven distinct rows give seven different points of an affine line, impossible. Otherwise the vector is constant and forces the same A/B=r at seven rows; the quartic A-rB vanishes identically, impossible since the light rows have exactly one of A,B zero. This proves the size275 j=5 exclusion without assuming any additional symmetry.

The remaining cases at this point are size275 j=6,n264,f11 and j=7,n260,f15. The former is excluded below. Both new line censuses ran locally to completion and their sources are standalone; no original-count or unrestricted interval change.


## Size 275, j=6, n=264, f=11: two-trajectory scalar rigidity and bilinear defect

There are seven heavy rows of six labels and eleven light rows of two labels, and identically seven heavy and eleven light columns. Fix a light W direction and a nonzero linear functional L with that kernel. Each label (v,c) projects to c L(v)^4, either zero or an element of μ4. Since the fixed column contains exactly two residual labels, the total number of zero projections over all rows is two. The scalar moments P1,P2,P3 are homogeneous forms of degrees 4,8,12 in U, respectively, and their evaluations are the first three power sums of the nonzero projected labels (repetition allowed after projection).

**Exact scalar lemma.** For every seven-element heavy subset of PG(1,17), every such feasible triple of homogeneous forms is the triple of power sums of two fourth-power linear trajectories q1(u),q2(u), where each q is c times the fourth power of a nonzero linear functional, c in μ4. Here feasibility means that at each light row its three moments come from 0,1,2 nonzero elements of μ4, at a heavy row from 4,5,6 such elements, with the sum of deficits from 2 or 6 exactly two. This assertion makes no assumptions about graph-line permutations or the locations of the zeros.

The [exact scalar certificate](../sims/Order4SixScalarAgent119.cpp), using F17 arithmetic throughout, generates all 4,896 PGL(2,17) transformations by normalizing the first nonzero matrix entry to one and rejecting singular matrices. Orbit marking on the 7-subsets gives the ten mask representatives 127,191,223,319,351,375,381,575,635,815 (bit t denotes the direction (1,t), t=17 denotes infinity). Build a table for n=0..6 of attainable (p1,p2,p3) by adding one of the four elements, starting from the empty triple. For light rows with n<=2, p3 is determined by p1 alone; the program checks this directly for every table entry. The first-moment values in μ4 require exactly one nonzero entry on a light row, so more than two such rows is impossible. For each mask exhaust the 17^5 quartics P1. At nine light positions with smallest P2 domains enumerate all values; interpolate the unique degree-eight homogeneous form and test the other two light positions. The attainable costs (numbers of zero entries) are stored as four-bit or smaller sets, combined by sumset convolution truncated at total cost two. For P3 the eleven light values are already fixed. Select two heavy positions with smallest admissible cube-sum domains conditioned on P1 and P2; exhaust their possible values, interpolate degree twelve, test the other five heavy positions and require exactly total cost two. Every interpolation is exact by inversion of the evaluation matrix on distinct projective positions; the first two filters cannot discard a valid triple. Finally compare the full evaluation arrays of all surviving triples, not only their counts, with the arrays generated by all unordered pairs with repetition of the 72 possible trajectories. For each mask there are exactly 2,628 triples, and exact set equality holds. The range of light-compatible quartic counts is 22,641–23,085; the degree-eight candidate counts are 2,816–2,998. Both the classification and the equality checks replay in under a second locally.

Since each projected row has the same first three moments as the two trajectories, its projected third elementary symmetric sum is zero for this light W direction. Also, at every heavy row the projected multiset contains every member of μ4. Indeed let m_c be its nonzero multiplicities and r_c those of the two trajectory values (ignoring zeros). Their first three moments agree, so the four differences m_c-r_c lie modulo 17 in the kernel of the three-by-four matrix (c^k) for k=1,2,3. That matrix has rank three by Vandermonde and its kernel is the constant vectors (each sum of the four powers vanishes). The differences lie in [-2,6], so congruence implies integer equality. Their sum lies in [2,6] since the actual nonzero count is 4..6 and the trajectory count 0..2. The only possible multiple of four is four. Thus every m_c=r_c+1.

Now write E3(u,w) for the third elementary symmetric sum of the projected labels with functional L_w(x,y)=s y−t x for w=(s,t). By Newton, E3=(P1^3−3P1P2+2P3)/6 is bihomogeneous of bidegree (12,12). On each light U direction it vanishes identically since the row has two labels. The scalar lemma shows it vanishes identically in U on each light W direction. Evaluation at the 18 projective positions determines degree-twelve forms, so these are polynomial vanishing identities, not merely pointwise claims. Let g_U,g_W be the products of the eleven light-root factors. Divisibility in both variables gives

    E3(u,w)=g_U(u)g_W(w) B(u,w)

with B bilinear. The zero case is already excluded: the six-label E3=0 classification gives three opposite pairs at every heavy row and hence identically zero H4 (seven zeros of a quartic). Each light row must then be one opposite pair. The H8 rank-jump span proof in [the order-eight analysis](seventeen-projective-order8-agent119.md) applies with eleven light rows: 3x3 minors of the 3x7 Hankel matrix, degree 24, have double roots at all eleven light rows. The Pluecker map after cancellation has degree at most two, and its row bundle spans a fixed subspace of dimension at most five. It must contain all eighteen degree-six Veronese rays by positive column capacities, contradicting independence of any six.

We may also reject identically zero H4 when B is nonzero. There is a heavy row of nonzero E3, because a nonzero bilinear form cannot vanish on seven distinct U directions. If H4=0 in this row, any profile on at most five rays has coefficient sums zero separately by Vandermonde, giving only opposite pairs and E3=0. Thus the row has six different rays and the 5x5 Hankel matrix of H8 is a product of two rank-five rectangular Vandermonde matrices with a nonsingular diagonal between, so has rank at least four. Some 4x4 minor is nonzero. But each of the eleven light rows with H4=0 is an opposite pair, with H8 Hankel rank one; the minor vanishes there to order at least three. Its degree 32 is less than 33, a contradiction.

**Finite bilinear reduction.** Independently put U and W heavy sets in the ten mask orbits. Enumerate all 156,238,908 distinct six-subsets by splitting the sorted label list at its midpoint, reject full rays, quotient by the four simultaneous scalar rotations of the directional masks exactly as in the earlier six-label census. For each label, precompute the 18 projected values. For each triple, store a bit mask of the functional kernels where each given μ4 element occurs. The union of each color's mask over the two triples, intersected over the four colors, is exactly the set of good functional directions. Retain the profile for a W mask iff all eleven light kernels are good. The [exact bilinear certificate](../sims/Order4SixBilinearAgent119.cpp) obtains 39,051,108 canonical radial-line-free profiles, but only 231 profile/mask pairs meet this condition. Restore every distinct scalar rotation. The ten W masks have respectively 94,88,34,62,70,52,64,82,172,82 actual profiles. Each profile has E3 divisible by g_W and is indexed by the two coefficients of its linear quotient (computed from two heavy evaluations and checked at all remaining heavy evaluations).

For each pair of masks exhaust all 17^4−1 nonzero bilinear matrices. At every heavy U position the two coefficients of g_U(u)B(u,w) specify its complete profile domain. Reject empty domains. Choose the five smallest domains, enumerate every profile tuple, and interpolate the full homogeneous fourth moment tensor H4. Test the other two heavy evaluations against their domains, and all eleven light evaluations against the exact table of fourth tensors from every distinct two-subset of the 72 labels. Discarding all-zero H4 is justified above. This exhaustive relaxed problem has the following exact counts:

| Stage | Count |
|---|---:|
| Bilinear matrices across 100 mask pairs | 8,352,000 |
| All seven heavy domains nonempty | 1,952 |
| Five-anchor profiles tested | 24,410,572 |
| Both remaining heavy H4 evaluations feasible | 1,536 |
| All eleven light H4 evaluations feasible | 0 |

No graph-line search is needed. This excludes size275 j=6/f11/n264. The last split relative C4 count case, size275 j=7/f15/n260, is treated in the next section. The scalar lemma is a new reusable exact rigidity certificate, and the same projection method is a promising route to the last branch.

Reproduction: compile both new standalone C++17 files with `g++ -O3 -std=c++17` and run each without arguments. The scalar checker asserts exact set equality for all ten masks, and the bilinear checker asserts the counts and zero final survivors. Local replay verified both; independent mathematical review is pending. No unrestricted lower-bound change is claimed.


## Size 275, j=7, n=260, f=15: three-trajectory rigidity and all heavy triples

This closes the final branch of the relative scalar C4 theorem. There are exactly three heavy and fifteen light directions on each axis. By independent PGL(2,17) transformations normalize both heavy sets to the ordered positions 0,1,infinity; triply transitive action guarantees a unique unordered mask orbit. The residual row sizes are seven and three, respectively.

Fix any light W column and a functional killing it. The total number of zero projected residual labels is exactly three. The first three scalar moments have homogeneous degrees 4,8,12. At a light U row their values come from 0..3 nonzero μ4 elements; at a heavy row from 4..7, and the sum of the deficits from 3 and 7 over the 18 rows is exactly three.

**Three-trajectory scalar lemma.** Every such feasible triple of homogeneous forms consists of the first three power sums of three fourth-power linear trajectories. The proof is an exact enumeration, following the two-trajectory method but using all fifteen light positions. Build the moment table for n=0..7 by adding any element of μ4. At light rows, the first two moments determine both the third moment and the number of nonzero labels uniquely across all n=0..3; the code asserts this for every table entry. Exhaust all 17^5 quartics P1. Reject if the sum of minimum costs over light rows exceeds three. At the nine light anchors with smallest square-sum domains, enumerate every P2 value choice respecting the budget (also using the minimum costs of the unanchored positions). Interpolate degree eight, test all six remaining light evaluations, and record the unique P3 values on all fifteen light rows. Interpolate degree twelve from thirteen of them and test the other two. Evaluate P2,P3 at the three heavy directions and check exact total cost three via the heavy moment-table cost sets. All interpolations invert homogeneous evaluation matrices over F17, so no valid triple is lost. The [standalone C++ scalar checker](../sims/Order4SevenScalarAgent119.cpp) gives

| Stage | Count |
|---|---:|
| P1 quartics | 1,419,857 |
| Light minimum-cost compatible | 1,398,016 |
| P2 anchor tuples | 37,191,256 |
| Light P2-compatible | 65,040 |
| All scalar feasible triples | 64,824 |

The complete set of 54-entry moment arrays is exactly the set from all unordered triples with repetition of the 72 possible fourth-power linear trajectories (binom(74,3)=64,824), checked by exact set equality. No intermediate files or floating-point computation are required.

As in the previous case, at each heavy row for every light W functional the four multiplicity differences between actual nonzero μ4 values and the three trajectories are equal integers by the first-three-moment Vandermonde kernel. Their sum lies in [1,7] since the actual count is 4..7 and the trajectory count 0..3. Thus that sum is four: each μ4 element occurs at least once. This holds separately at all fifteen light W directions.

**Heavy-profile census.** The [standalone C++ checker](../sims/Order4SevenTripleAgent119.cpp) exhausts all 1,473,109,704 seven-subsets, splitting each uniquely into its first three and last four IDs. For each of the four μ4 colors, bitsets encode the light kernels for which a label projects to that color. The union over a profile must be the full fifteen-bit set for each color. Exactly 150,804 seven-subsets pass; reject any containing four labels on a single ray by maximality as before, leaving just 456. No scalar-orbit normalization is required. The same profile table applies after transposition.

At each of the fifteen light W functionals the fourth elementary symmetric sum of any retained profile equals -1: the product generating its elementary symmetric sums factors as (1-z^4) times a polynomial of degree three (the remaining three projected labels). The global degree-sixteen Newton expression from the size276 and277 cases gives

    E4(A)(L)+E4(B)(L)+E4(C)(L)
      = -L(v_0)^16-L(v_1)^16-L(v_infinity)^16

for the three heavy U profiles A,B,C. It is automatically satisfied at the fifteen light W kernels (each summand -1); at the three heavy kernels the right side equals -2. Also, their combined counts on any W ray cannot exceed seven if heavy or three if light.

For all 64,824 scalar trajectory triples construct their complete arrays and index by the nine moment values at the heavy U positions (the three moments at 0,1,infinity). There are 18,424 distinct keys and the largest domain has 31 arrays. Exhaust every ordered triple of the 456 heavy profiles, including repetitions, skipping A,B if already incompatible with a column capacity. Test the three heavy E4 conditions, all column capacities, and membership of the heavy projected moment key in the scalar table at every light W kernel. This gives:

| Stage | Count |
|---|---:|
| Ordered triples tested after first-pair capacity | 87,004,800 |
| Three heavy E4 constraints | 682,944 |
| All column capacities | 637,056 |
| All light-functional trajectory-anchor keys | 2,784 |

Repeat the identical necessary conditions for the transposed heavy column triple. The nine heavy crossing cells must agree exactly, with c replaced by c^-1 after transposition (the fourth powers of reciprocal coordinate scales). Index each column triple by the 36-bit key of these nine inverted four-bit masks in row-major order. There are 2,568 distinct keys; maximum domain two. Join to the original row-triple crossing keys, giving exactly 720 row/column configurations.

For each such configuration and each light W kernel, take every scalar array in the domain indexed by the three heavy row values. For each light U position, form the set of allowable triples of scalar moments by taking the union over these arrays. This permits even independently chosen trajectory arrays at different positions, a relaxation of the actual requirement. For a light row, the transposed heavy columns fix its exact three endpoint label masks. Exhaust all binom(72,3)=59,640 distinct three-label profiles indexed by these masks. The row must have these masks and its three projected moments must belong to the allowable set for each of the fifteen light W kernels. **All 720 configurations have at least one empty light-row domain.** This is an exact contradiction before any tensor interpolation or graph-line construction.

Reproduction: compile the two new files with `g++ -O3 -std=c++17` and run each without arguments. Both assert the complete stated counts and final exact result; local replay of both together took about five seconds. The source blobs exactly match the locally compiled code.

## Conclusion

Combining all twelve count cases above (j=4,5,6,7 at each of sizes 275,276,277), **no maximal strictly partial spread of any of the three target sizes in PG(3,17) is invariant under the split relative scalar C4 action**. The two scalar trajectory lemmas also supply efficient new reusable necessary conditions, replacing huge profile searches by small exact domains. This excludes the entire relative scalar order-four action, not projectivities with nontrivial induced axis actions. In particular it excludes any symmetry group containing such a C4 subgroup. The unrestricted affine singleton interval is not changed. All results are author-level pending independent review; no original-problem solution count change.
