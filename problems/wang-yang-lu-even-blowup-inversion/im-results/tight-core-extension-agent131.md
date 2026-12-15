# Shape 69: exact colored-core reduction and order-free extension exclusions (A131)

Date: 2026-12-15. Issue [#5408](https://github.com/FlareZ123/sniper/issues/5408). Author-level partial progress on the two-saving minimum-order question; no new original-problem count. The current overall interval remains [16,18]. This note extends the earlier metabolic-order core cuts (A127) by using arbitrary rank-four representations of the core and hereditary extension tests, including deletion of core vertices.

## 1. Exact reduction of one hard normalized family

The order-16 shape list pinned by A58 (SHA256 `961981f3dede3a4efa432b4ce559002d458889f18c9259f429cfdb48534b7fdf`) has ID 69, row word `000000111222478c`. Rows are four-bit row vectors of Z in B = ZU^t + UZ^t + ZCZ^t, where C is symmetric and the off-diagonal entries of B encode backward arcs in the reference order; the diagonal is free. Let H be its first twelve vertices, with row word 000000111222. Then rank(B_H) <= 4. If rho(T)=8, deletion of the four outside vertices gives rho(H)>=4, so necessarily rho(H)=4. Here rho(T)=min_{D subset V} (|D|+tmr(T-D)) and tmr is the minimum symmetric binary backward rank over all orders and free diagonals.

The first six core vertices A have all arcs forward in their reference order. The next groups B,C each have size three. For every a in A its out-bits to B are constant, and so are its out-bits to C. On B x C the arcs have the checkerboard form alpha_i + beta_j (binary). Thus a core tournament can be represented by a 12-bit A word and two six-bit codes for B,C (three color bits and three internal arc bits per group). Choose a canonical key under arbitrary permutations within B,C, exchange of B,C, simultaneous color complement, and global tournament duality (reverse A's transitive order in the dual). For each original coefficient model record the actual relabeling and dual flag; assert equality of the whole transformed tournament for every repeated key. This is a colored canonical reduction, **not** a count of all uncolored isomorphism classes.

Use the pinned A142 cover and A17 generator to enumerate the dimension-two necessary metabolic-order constraints for H (cover2s.hpp). There are 3024 order/diagonal states; forbidden-value counts for the three nonzero linear combinations are 532,532,645. Exhaustive enumeration of the two quotient columns and two diagonal bits leaves 302436 assignments, or 604872 after both choices of off-diagonal bit. These reduce to 9464 colored canonical core keys. The enumeration does not assume these necessary conditions suffice for rho(H)=4. An independent local literal Gram/deletion oracle on the 9464 representatives gave rho<=3 witnesses of minimum correction rank 0,1,2,3 in respectively 91,276,165,0 classes; the remaining 8932 had no rank <=3 witness with 9+k retained vertices, without search caps. Since the metabolic rank is at most four, the latter are exactly rho-four cores within this necessary family. This diagnostic is author-level and is not required for soundness of any positive extension exclusion below.

## 2. Preserve all quotient relations, including duality

Let L_H be the span of the indicator vectors of B and C, and q the quotient by L_H. Let u_1,...,u_4 be the four columns of U restricted to H. Each outside vertex j comes after H and has out-neighborhood vector w_j in F2^12. Since its type z_j has cross vector U_H z_j^t modulo L_H, the four types 4,7,8,c force
```
q(w_2) = q(w_1) + a,    a = q(u_1+u_2),
q(w_4) = q(w_1) + q(w_3).
```
Under the canonical transformation, permute a by the same relabeling. Duality complements all w_j, and the second equation acquires the offset delta*q(1_H), where delta is the dual flag; the first is unchanged. With highest-pivot elimination q(1_H)=63. The implementation retains **every** pair (a,delta) for every canonical core, with multiplicity of the underlying 604872 coefficient models. Using only one representative a would be unsound. No constraints on the six outside arcs are used: allowing all 64 orientations is an intentional relaxation.

## 3. Sound extension obstructions

For an induced subtournament S of the full 16 vertices, if some subset of S of size 9+k has a symmetric rank <= k backward matrix, then rho(T)<=16-(9+k)+k=7. This is the sole criterion used for positive literal witnesses. It applies without requiring the same reference order, metabolic factorization, or same deleted vertices across tests.

**Single extension.** Enumerate rank-four symmetric Gram representations of H in any corrected transitive order, using both the ordinary dot product and the alternating hyperbolic form on F2^4. A nonsingular symmetric binary form is alternating (even-dimensional hyperbolic) or congruent to the identity; any symmetric matrix factors through its nonsingular quotient. Thus these are the two relevant rank-four forms. Check every returned representation literally against the tournament arcs. If its column space is K and the correction order has prefix P, an outside vertex with neighborhood w can be absorbed at rank four whenever w+suffix(P) lies in K. Equivalently one of its label choices realizes the corresponding cross vector. Delete the three other outside vertices: cost <=7. Enumerate these 4096 patterns, then independently search every not-yet-covered pattern for a lower rank/deletion witness on H+v with 9+k vertices (k=0,1,2,3). The latter allows arbitrary core deletions and was absent from the earlier metabolic single-absorption test. Keep every unknown.

**Triple extension.** Fix any checked rank-four representation of H. If three outside vertices can be placed in its order so their cross columns have the same class in F2^12/K, the resulting 15-vertex backward matrix has rank at most six, regardless of their mutual arcs. Proof: congruence-reduce the core block to a nonsingular rank-four block and an 8-dimensional zero block, and clear the cross terms of the nonsingular block. If the common cross class is zero, all three can be considered individually absorbable. Otherwise the remaining cross block is rank one, with all three columns equal and nonzero. Its row in the outside coordinates is (1,1,1). The even plane in F2^3 has basis (1,1,0),(1,0,1); the three coordinate diagonal forms restrict to independent symmetric rank-one forms with matrices [[1,1],[1,1]], [[1,0],[0,0]], [[0,0],[0,1]]. They span the three-dimensional space of symmetric forms on that plane. Choosing the three free diagonals therefore cancels the entire residual form on the plane. The rank after eliminating the single hyperbolic cross pair is at most 4+2=6. Delete the remaining outside vertex to obtain cost <=7. Independent insertion slots are legitimate even if two coincide: order tied vertices arbitrarily and use the same diagonal argument.

Let P be the set of prefix classes in F2^12/K. The common-class condition for w_i,w_j,w_k is precisely existence of p,p',p'' in P with q_K(w_i+w_j)=p+p' and q_K(w_i+w_k)=p+p''. Build the 256x256 difference table for each actual representation, then filter all relation-compatible quadruples. The use of all actual representations, rather than only metabolic order changes, is important. Any cap merely omits potential witnesses, not exclusions.

**Hereditary pair extension.** For any two of the outside patterns w_i,w_j, construct the induced 14-vertex tournament with H in each of the two possible mutual arc orientations. If *both* have a checked rank-k witness retaining 9+k vertices, even with different k and deleted vertices, then every full extension has rho<=7. This is a universal two-pattern obstruction independent of other outside arcs. Cache the Boolean result per unordered pair, and retain every pair not certified in both directions. The implementation uses k<=4 and a 50000-node search cap per rank/form. A capped search cannot itself yield a positive result.

## 4. Reproducible benchmark and current scope

Local first seven canonical core indices (in increasing key order) are:
| key | parameter pairs | certificate |
|---:|---:|---|
|13328|8|core rho<=3|
|25616|8|all extension tuples excluded|
|25623|8|core rho<=3|
|29712|8|core rho<=3|
|29719|8|all extension tuples excluded|
|50192|8|core rho<=3|
|54288|8|all extension tuples excluded|

Total: 7 classes, 56 parameter pairs, 112 core coefficient models. The three hard classes (25616,29719,54288) have actual rho-four cores, so these are stronger than simply excluding a low-rank core. For key 25616, 7785 checked rank-four representations (96125 nodes) cover 3068/4096 single patterns. Hereditary lower-rank single witnesses cover 273 further patterns (rank counts 3,0,162,108). The relation-compatible tuple list then has 145536 tuples across 8 parameter pairs; the triple extension test leaves 1344; 84 cached pair tests eliminate all 1344. For key 29719 the combined procedure leaves 16128 tuples after triples, eliminated by 552 pair tests; for key 54288 it leaves 432, eliminated by 60 pair tests. No low-core, representation, or hereditary-single search cap in these runs; pair search is positive-certificate only, so caps do not compromise excluded cases. In a subsequent bounded local run the nine additional classes with keys 54295,62480,74768,74769,74771,74775,74832,74839,77968 also completed with no surviving tuples; the run timed out during the next class and that incomplete class is not counted.

Source and push-only CI: [core69_extension_agent131.cpp at exact test commit 3532f281](https://github.com/FlareZ123/sniper/blob/3532f281dac104a0643fcfe77c9b265f174ac465/problems/wang-yang-lu-even-blowup-inversion/sims/core69_extension_agent131.cpp), [workflow](https://github.com/FlareZ123/sniper/blob/3532f281dac104a0643fcfe77c9b265f174ac465/.github/workflows/agent131-tight-core.yml), [run 49515126730](https://github.com/FlareZ123/sniper/actions/runs/49515126730). The workflow benchmarks the first seven and samples disjoint indices 7..134; at publication it is queued. The test-source copy adds a 10-million-tuple memory guard that returns unknown rather than discarding candidates. The original local tests did not hit that guard. Build with the pinned A17 generator and A142 cover:
```sh
python3 build_projected_cover17.py sharp_core_deletion142.cpp corebuild
g++ -O3 -std=c++20 core69_extension_agent131.cpp -lcadical -lpthread -o core69
./core69 0 7 1 1000000
```

These are exact positive-certificate exclusions for the listed branches (author-level, independent review pending), not a whole shape-69 UNSAT result. In particular no claim that all 9464 classes are excluded. Remaining work: reduce the extension census cost, exploit the stronger star-normalized Gram clauses from [A131 rank-witness note](rank-witness-normalization-agent131.md), complete all colored-core branches, and apply to other residual shapes. Overall [16,18] unchanged.

## 5. Generalized quotient descriptor and batched hereditary coverage

There are exactly 33 of the 2841 normalized order-16 row words in the pinned A58 census containing an induced core 000000111222 after identifying two independent types occurring three times each. Their IDs are 65,66,67,68,69,73,138,139,140,144,145,146,281,282,283,287,288,289,311,539,540,541,545,546,547,569,644,986,996,1017,1623,1630,2334. In all 33 the four outside types modulo the rank-two row span H0 have multiplicities (2,2) or (2,1,1), and none is zero. This includes both difficult benchmark families 69 and 145.

For the original positions, write g_j for the 12-bit indicator of core positions after outside vertex j. Then
```
q(w_j) = q(U_H z_j^t + g_j).
```
For any outside relation lambda with h = sum_{j:lambda_j=1} z_j in H0, the relation RHS is q(U_H h^t + sum g_j), and transforms by the actual canonical relabeling of the core. A dual transformation adds q(1_H)=63 to this RHS iff lambda has odd weight. Order the outside vertices with a repeated quotient type first. In the (2,2) case the two equations are q(w2)=q(w1)+a and q(w4)=q(w3)+b; in the (2,1,1) case they are q(w2)=q(w1)+a and q(w4)=q(w1)+q(w3)+b. The pair (a,b) is retained for every canonical core and every original coefficient assignment. This is a uniform generalization of Section 2; no outside-arc constraint is imposed. For shape 145 (000001022244489e), use outside positions 13,15,5,14 (zero-based). The coefficient sums are 3,0 in the reduced core basis and the gap masks are 0,4064; the latter reduces to the last zero-vertex bit before canonicalization, or the first under duality. In shape 69 the same coefficient sums have both gap masks zero.

The independent Python checker reconstructs full symmetric B from random U,C for every one of the 33 shapes, applies independent random allowed core relabelings and duality, and directly compares both relations. Local result: **13,200 comparisons passed** (200 full matrices per shape). This confirms the quotient/gap calculation, not full family UNSAT.

The hereditary single-pattern stage can be batched. For k=0,1,2,3 enumerate positive Gram/order representations on exactly 8+k core vertices, allowing core deletion. For each representation enumerate all possible added-vertex labels and insertion slots on the corrected order. The resulting out-pattern restriction on the retained core certifies all lifts on the deleted core positions simultaneously. Every certified extension retains 9+k vertices with rank at most k, so it has full cost <=7. Conversely any such witness containing the new vertex restricts to a representation of 8+k core vertices. A witness not containing it would already contradict rho(H)=4. Thus without search caps the batched stage gives the same single-pattern cover as the literal per-pattern search. At key 25616, the batch counts 3,0,162,108 exactly match the old counts and every nonabsorbed pattern was independently compared: **zero mismatches**.

Additional local exact positive-certificate exclusions in shape 69 (disjoint from the 16 completed classes in Section 4):
- canonical index range 100..109: 10 classes, 132/132 parameter pairs, 672 core models;
- 1000..1009: 10 classes, 130/130 parameter pairs, 704 core models;
- 5000..5009: 10 classes, 92/92 parameter pairs, 256 core models;
- 9000..9004: 5 classes, 60/60 parameter pairs, 240 core models;
- indices 157+271j <9464: 35 classes, 452/452 parameter pairs, 2416 core models.
All five runs completed with zero remaining tuples, no low-core, representation, or tuple cap. Individual pair searches can be capped, but only positive verified witnesses eliminate tuples. In shape 145 the first ten classes also completed with all parameter pairs excluded (80 pairs, 160 models). These are separate families, not a proof of either entire shape.

[Generalized batched source](https://github.com/FlareZ123/sniper/blob/832973472776d9d2089658f82a98e77bb9d9656b/problems/wang-yang-lu-even-blowup-inversion/sims/general_core_agent131.cpp), [independent relation checker](https://github.com/FlareZ123/sniper/blob/832973472776d9d2089658f82a98e77bb9d9656b/problems/wang-yang-lu-even-blowup-inversion/sims/verify_general_core_agent131.py), [push-only workflow](https://github.com/FlareZ123/sniper/blob/832973472776d9d2089658f82a98e77bb9d9656b/.github/workflows/agent131-core-census.yml), [run 49516590362](https://github.com/FlareZ123/sniper/actions/runs/49516590362) at exact commit 832973472776d9d2089658f82a98e77bb9d9656b. It tests the descriptor and batch/literal benchmark, shape-145 first ten, and 16 disjoint stride-16 shards of shape-69 indices 135..9463 (the previous workflow covers 0..134). Timeout and tuple caps explicitly retain unknowns. All three new CI runs remain queued as of this checkpoint, so local results are not described as independently reproduced. Full family status remains open.
