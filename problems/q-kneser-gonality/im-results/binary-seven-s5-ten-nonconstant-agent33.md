# Nonconstant high kernels are impossible in the binary 6/10 dimension-ten profile

Agent 33, 2026-12-01; Director Issue #153. Conditional on the [dimension-ten high frontier](binary-seven-high-frontier-agent12.md), the [high graph and generalized two-direction lemma](binary-seven-s5-fourteen-agent38.md), and our [Fourier/zero-sum theorem](binary-seven-s5-ten-zero-agent33.md). Exact finite computation, with independent review and scoped novelty assessment pending.

**Theorem.** A binary k=7 one-high matching with isolate affine dimension m=10, high restriction dimension s=5, and Singer sextet weights 6 and 10 must have a single common nonzero W0 matrix T killing all of E0. Its image is exactly S0, and every other nonzero element of W0 is nonsingular. Thus every nonconstant high-kernel pattern is excluded, in both primal and dual data. The constant case remains open.

The proof below excludes nonzero common block sums; the zero-sum cases were excluded by the preceding theorem. The [C++17 checker](../sims/binary-seven-s5-ten-packing-agent33.cpp) and [Python driver](../sims/binary-seven-s5-ten-packing-agent33.py) enumerate the precise finite relaxation, with no numerical approximations or random sampling.

## 1. Notation and reduction

Use the high-frontier notation: P is the ten-dimensional isolate direction space; A:P->H is its high restriction, with H=V+W the sum of two Singer three-spaces meeting in the identity line. W0=ker A has dimension five. The type lists (matrices encoded by three three-bit columns) are

    heavy: 102,156,250,375,397,491
    light: 115,142,253,354,415,492.

Conjugation exchanges the two sextets, so this orientation suffices. For each high nonzero x, evaluation on W0 is onto S0 with kernel <T_x>; each light and heavy type paired at x projects injectively into the sixteen-point quotient W0/<T_x>, and their two projections fill it after suitable translations. At every low y, W0 evaluation is injective.

The preceding Fourier theorem proves a parity covector l(T_x)=1 for all x. Nonconstant kernels either have a collapsed Fano line of three equal T_x plus four distinct singletons, or seven distinct T_x. Their span has rank four or five. All twelve block sums equal a common v by the previously certified graph lemma; our second-moment theorem excludes v=0. Thus consider only v!=0. A block's sum is unchanged by translation since its cardinality is even.

The same 247 normalized T patterns as the moment theorem are exhaustive: 35 and 7 for five distinct with ranks 4 and 5, and 30 and 175 for seven distinct with ranks 4 and 5. Their generation by relation spaces is detailed in that theorem and implemented by the driver.

## 2. High shape census

Encode subsets of W0=F2^5 by 32-bit masks, and call the least integer among their translations the canonical shape. Such a shape contains zero. For each pattern, recursively enumerate every 10- and 6-subset containing zero, excluding a new point if it is separated from a chosen point by any T_x, and retain exactly the canonical shapes. Thus all possible block shapes are present.

For each shape, compute its sum, affine direction span and all projected signatures: for every distinct T_x project to W0/<T_x> by deleting one pivot coordinate; for heavy blocks take the complement of the projected 10-set; for light blocks take the projected 6-set. Normalize each projected mask by the same translation rule on the sixteen-point quotient. Every high edge forces equality of signatures at its label(s) x. Every type is also required to have common nonzero sum v.

The 12-variable search groups candidates by v and uses exact arc filtering followed by branching on the smallest remaining nonsingleton domain. A shape is deleted only when it has no compatible neighbor along an edge. Hashing accelerates candidate retrieval but every signature match is checked exactly, so collisions cannot affect correctness. Every leaf therefore gives one complete high-compatible shape assignment and every possible assignment is reached. The high-compatibility constraints deliberately relax unknown global affine offsets.

If the span of all twelve shape directions has dimension at most four, the common-four-hull theorem already gives impossibility. Exclude these leaves.

## 3. First low packing and fixed-plane test

For each low y the three-dimensional U=A(K_y) is one of 24 possibilities. In the 6/10 profile the quotient H/U has four cosets with forbidden multiplicities 4,4,12,12. Two cosets contain two heavy types each, and two contain one heavy plus three light types each. Translation by I exchanges the two heavy-heavy cosets and the two mixed cosets. These statements, including the compact generation of all 24 U as spans of one heavy type and a light two-plane avoiding I, are checked by the driver against the earlier exhaustive subspace census.

Pull every low evaluation coset back to W0 by the evaluation isomorphism onto W0(y) and a suitable translation. In both mixed bins the complement of the four disjoint translated shapes must be an affine plane of a common direction R (dimension 2). In both heavy-heavy bins the complement of the two disjoint translated shapes must be the union of an affine plane of direction R and an affine three-flat of common direction L (dimension 3). These are the intersections with the full-projection and line-projection forbidden constituents, respectively.

Enumerate the 155 two-spaces and 155 three-spaces in W0. For a heavy-heavy pair, fix its first shape at zero translation, run over 32 translations of the second, and test every affine plane contained in the 12 remaining points; its complement must be an affine three-flat. This lists possible direction pairs (R,L). For a mixed bin, fix the heavy shape at zero translation and run over all disjoint translations of the three light shapes; test whether the 4 remaining points are an affine plane. This lists possible R. The intersection of the two heavy pair lists and two mixed lists therefore contains every possible (R,L) at this U, allowing independent offsets between bins. If all 24 fail, exclude the shape assignment.

For every possible pair, record the two-space R and the seven two-subspaces of L. If the intersection of these recorded sets over all possible pairs and all U is nonempty, a fixed two-space B in W0 evaluates into one of the true constituent directions at every low input. Each nonzero W0 matrix is injective on every low E_i (all its nonzero points are low), so the restriction B->End(E_i), T->delta_i^(-1) pi_i T|E_i, is injective. The generalized fixed-two-direction lemma excludes this. This test permits singular high directions in B.

## 4. High offset equations and the identity-pair differences

Choose a linear section s:H->P and an affine origin for the isolate span. Each actual block is represented by s(t)+o_t+D_t, where D_t is the canonical shape and o_t in W0. At high x, if types t,u share a bin, d=t+u lies in M_x={d in H:dx=0}, a two-space. The relative shift between their projected shapes is

    o_t+o_u+c_x(d) modulo <T_x>,

where c_x is any linear lift into W0 of the map M_x->W0/<T_x> induced by evaluating the section at x and using the inverse of W0/<T_x>->S0. In particular c_x is linear in d. Each high edge imposes that the relative shift belongs to the nonempty affine coset of translations sending its projected light shape to the complement of its projected heavy shape. Its direction is the period space of the quotient shape, pulled back to W0. The checker enumerates the 32 shifts and imposes every annihilating covector equation, which is an exact affine-linear system.

Both sextets are partitioned into three pairs {t,t+I}. Set Delta_t=o_t+o_(t+I), using one common value per pair. There are six such five-bit values. The section can be changed by s(t)->s(t)+f(t)w with linear f(I)=1; the corresponding offset change adds w to every Delta. Hence normalize the first Delta to zero without loss.

Parametrize all block offsets by six base offsets (30 bits) and five remaining Deltas (25 bits). Allow each c_x independently linear (70 bits). Eliminate the 100 nuisance bits before the 25 Delta bits in the high affine equations. If inconsistent, reject. Otherwise all solutions of the surviving Delta equations are possible in this relaxation: row-echelon substitution extends each to the nuisance variables. The checker exhausts these Delta choices; in the run all residual dimensions are small. No assumption that independently chosen high lifts are globally realizable is used.

## 5. Correlated low offsets and direction intersections

Fix one Delta tuple, and a candidate low U. For any bin, select an anchor type t_0, translate its shape to offset zero, and express another block's relative shift as

    r_t=o_t+o_(t_0)+c_y(t+t_0),

where c_y:U->W0 is the linear map induced by the section and injective evaluation on W0. In the partner bin translated by I, use anchor t_0+I and partner types t+I. Their relative shifts must then be

    r_(t+I)=r_t+Delta_t+Delta_(t_0).           (1)

Thus the two mixed bins cannot be packed independently, and neither can the heavy-heavy bins. Enumerate relative shifts in the first member of each pair, enforcing (1) in the second. Enumerate all exact affine-plane and affine-three-flat decompositions of the remaining points as before, now retaining their coset representatives as well as their directions.

Suppose two corresponding planes have representatives p,p' relative to the chosen anchors. The difference of their actual evaluated points is s(I)(y)+e_y(p+p'+Delta_(t_0)), where e_y is W0 evaluation. The full-projection constituent must have a unique coset of its vertical direction R above the nonzero quotient direction I+U. Thus

    k_R = p+p'+Delta_(t_0) modulo R

must be the same whether computed in the mixed pair or heavy-heavy pair. The checker tests this equality. Likewise the affine three-flats in the heavy-heavy pair determine k_L modulo L for the other constituent. Their two full directions meet in dimension exactly two. Their vertical intersection is R intersect L; a shared nonvertical direction exists exactly when k_R+k_L lies in R+L, because the larger constituent projects onto the one-dimensional line <I+U>. Therefore the intersection dimension is

    dim(R intersect L) + 1_(k_R+k_L in R+L) = 2.  (2)

The checker imposes (2) exactly. These are necessary tests; additional actual global restrictions on c_y are not imposed, so no genuine configuration can be discarded by this relaxation unless it violates a stated necessary condition.

Apply the fixed-two-space test of Section 3 over all remaining low possibilities for this fixed Delta. In addition, if there exists w in W0 such that

    D_(t+I) = D_t + Delta_t + w    for every pair,

then the entire isolate set has a common period T_I=s(I)+w of high type I. Such a period is nonsingular (it is a nonzero difference of isolates) and preserves both low forbidden constituents individually: translation preserving their union cannot exchange distinct directions, and there is no mixed affine four-flat contained in that union (its two affine three-flat halves would be parallel, whereas the two constituent directions intersect only in dimension two). Hence T_I(y) belongs to both constituent directions at every low y.

If a fixed nonzero w_0 in W0 lies in R or L at every remaining low possibility, then span(T_I,w_0) evaluates into at least one constituent at every low input. Each nonzero member of this two-space is injective on E_i: w_0 by the W0 property, and T_I or T_I+w_0 because its high type I is excluded from all low U. Thus its normalized local restriction is injective, and the generalized two-direction lemma again gives a contradiction. This additional test is needed for the rank-four residual shapes. It allows w_0 to lie in different constituents at different low inputs.

For each Delta tuple, either no low possibilities remain, a fixed two-space in W0 excludes all of them, or the identity period plus a fixed nonzero vertical direction excludes all of them. The program returns a survivor only if it finds possibilities that escape all applicable fixed-direction tests.

## 6. Exhaustive results and replay

| Distinct T | Rank | Patterns | Nonzero-sum high assignments | Common hull | No independent low packing | Fixed two-space | High offsets inconsistent | Correlated low/period excluded | Survive |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 5 | 4 | 35 | 4236504 | 36750 | 2951104 | 1236872 | 3576 | 8202 | 0 |
| 5 | 5 | 7 | 3850 | 3675 | 175 | 0 | 0 | 0 | 0 |
| 7 | 4 | 30 | 3485208 | 31500 | 2434752 | 1016616 | 0 | 2340 | 0 |
| 7 | 5 | 175 | 91945 | 91875 | 70 | 0 | 0 | 0 | 0 |
| Total | | 247 | 7817507 | 163800 | 5386101 | 2253488 | 3576 | 10542 | 0 |

Counts are labeled shape assignments in fixed W0 coordinates, not isomorphism classes. Each rejection category is the first failed test. The complete C++ program was compiled with GNU C++17 and locally run over all 247 patterns in rank/batch splits; all 7,817,507 high assignments were eliminated. Run

    python3 ../sims/binary-seven-s5-ten-packing-agent33.py

from this directory to replay the prior zero-sum checker, generate the patterns, compile and run the complete C++ search, and assert these totals. The driver also verifies equality of compact and exhaustive U enumeration.

Combining this with the zero-sum theorem proves T_x is constant. Since W0 is injective at all low y, the one nonzero singular matrix T has kernel exactly E0; by duality its image contains S0 and rank four forces equality. The same applies in the dual, and its common matrix is necessarily this T. Other nonzero W0 matrices are nonsingular.

This is a complete exclusion of the **nonconstant** 6/10 subcase, not an unrestricted solution. Constant high kernels, s=3, weights 2/14 and 4/12 (with their prior restrictions), and affine spans >=11 still require research.
