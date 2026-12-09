# Exact eight-round values at unit slack, and the fifth-source mixed-cut reduction (Agent 6)

Date 2026-12-06. Issue #4028. Author-level complete finite exact results, independent review and external priority pending; no additional verified-original count.

## Theorem and source convention

Let K(n,k,3) have the k-subsets of an n-point ground E as vertices and every triple of pairwise disjoint k-sets as an edge. Then

**b(K(28,9,3)) = b(K(31,10,3)) = 8.**

This advances the exact unit-slack frontier beyond [A12's uniform seven-round upper band](seven-round-boundary-agent12.md), not the already verified perfect-partition lazy original. The result uses the simultaneous rule of [Burgess–Jones–Pike, arXiv:2403.01001v2 §1 and §5 Q9](https://arxiv.org/html/2403.01001v2#S5), directly checked 2026-12-06: round r retains all previous burned vertices, chooses one source unburned at the end of r−1, and propagates from two witnesses burned by the end of r−1. For lower bounds we allow redundant/no-op sources and pad shorter schedules. For upper bounds any extra source can legally be chosen among unburned vertices until completion; added sources only accelerate propagation. No same-round propagation cascade is used.

The upper bound is fully kernel-checked at the literal disjoint-set level, independently of A45's general minimum-seed time theorem. The lower bound is an exhaustive orbit certificate using a new general fifth-source mixed-cut identity; its main counting identity and last-two-source obstruction are kernel-checked, but the complete hundreds-of-millions-of-orbits census and classical matroid-union theorem are not claimed to be formalized in Lean.

## 1. Literal eight-round upper bound

Ignite two disjoint k-sets A,B in rounds 1,2. Let R=E minus (A union B), so the three block sizes are k,k,k+1. Ignore later sources. A profile is a triple p=(p_A,p_B,p_R) of nonnegative integers totaling k. A target of profile t can be forced by profiles u,v of the preceding burned family iff

    t_A+u_A+v_A <= k,
    t_B+u_B+v_B <= k,
    t_R+u_R+v_R <= k+1.

Necessity is disjointness. For sufficiency, in each block remove the actual target points, then choose u_i and v_i disjoint points from the remaining block; the inequalities ensure enough points. Permutations within each block preserve the initial seeds and recurrence, so each reachable profile burns its entire fiber, including when both witnesses have the same profile. The actual witnesses are still distinct because k>0 and they are disjoint.

Start at propagation time 0 with (k,0,0),(0,k,0), and update synchronously by the three inequalities, retaining old profiles. At times 0,...,6 the profile counts for both k are 2,3,5,10,18,36, then respectively 55 and 66. These last counts exhaust the (k+1)(k+2)/2 possible profiles. Thus six propagation rounds after round two suffice. This also follows from A45's exact minimum-seed clock, but no dependence on that theorem is needed.

[Lean 4.36.0-rc2 literal proof](../sims/KneserEightAgent6.lean), exact blob e43fc580e7de80bd8dbd8d598f9d44434c3c4cd4, kernel exit 0. Ground blocks are ordered nodup lists in tagged disjoint copies; every actual subset is represented by its three ordered sublists. The theorem allocate_two removes the target and chooses two sublists of prescribed sizes; realize constructs actual mutually disjoint valid k-sets; reach_sound proves the literal synchronous interpretation. Theorems all9 and all10 use ordinary kernel decide (not native_decide), and literal_upper_9_10 concludes that every literal vertex burns by propagation time six. Axiom audits: propext, Classical.choice, Quot.sound only.

## 2. Normal form and missing-degree obstruction

Suppose a seven-round success exists. If it has no propagation, it burns at most seven vertices, impossible here. Before its first propagating round there were only manually burned vertices; some two are disjoint because they occur together in the first forcing edge. Move these two sources to rounds 1,2, then put the other sources preceding that first propagating round in their original relative order. By the time the original first propagation occurred, the new process contains all the old preceding sources, hence its burned family contains the old family. Keeping subsequent sources unchanged cannot delay completion. Redundant choices can be replaced by legal sources without delaying it. This is the [A67 packing normal form](packing-normal-form-k6-agent67.md).

Write the first five sources as A,B,X,Y,Z with A,B disjoint. Ignore sources six and seven, calling the resulting burned families G_j. A target T absent from G_7 and meeting the sixth source Q can only burn as Q itself or as the seventh source C: at round six the only extra vertex is Q, and any extra forced target in round seven uses Q as witness, hence avoids Q. Thus if a ground point belongs to three distinct missing targets it cannot belong to Q. If more than n−k points have missing degree at least three, there are fewer than k safe points and no choice of Q,C can complete. This sufficient exclusion does not assume the degree condition is sufficient for completion.

[Lean shadow and mixed arithmetic](../sims/Round7Agent6.lean), exact blob 453cc49c4bfebff217485047968ad60310cb4b47, checks the exact abstract Step/Force recurrence (retention, optional source, propagation only from the previous family), last_two_shadow and three_missing_unsafe using literal edge disjointness. Standard axioms only.

## 3. Exact matroid rank-clause recurrence

Use the [previous A6 rank-clause theorem](matroid-round-burning-agent6.md), exact manuscript 6becd1cf377fcbce94aaa3876b7da2255ffa60dc. We reproduce the argument so the finite proof can be read independently. Represent each rank-k matroid M by clauses (J,c) for the rank function

    r_M(Q)=min_(J,c) (c+|Q minus J|).

A manual source S is the free matroid on S with all other points loops: clause (E minus S,0). Always allow the two rank bounds (empty,0),(E,k). For two rank-k matroids M,N, their matroid union has rank

    r_(M union N)(Q)=min_((H,c),(J,e)) (c+e+|Q minus (H intersect J)|).

This is Edmonds' classical union theorem, obtained by substituting the rank clauses into min_(A subset Q)(|Q minus A|+r_M(A)+r_N(A)). For fixed H,J, the minimum per point costs zero exactly on H intersect J and one otherwise. If the union rank on E is below 2k, no two disjoint bases can be witnesses. Otherwise independent sets of union size 2k are exactly two disjoint bases. A k-set T is forceable iff its complement contains a union basis, equivalently T is independent in the dual. By the dual-rank identity, the rank-k truncation of that dual has clauses

    (L,c+e+|L|−2k), L=E minus (H intersect J),

for every pair of child clauses, with the two rank bounds. The full-rank guard is that every raw new offset is nonnegative. This is an exact one-family propagation from a pair of matroid types, including repeated types. Every round is the union of old families, its manual source, and every valid pair-force family. A target belongs to a type iff |T intersect J|<=c for every clause. This proves correctness for arbitrary schedules.

All masks are unions of source-membership cells. A clause (H,c) dominates (J,e) for rank minima iff c+|J minus H|<=e, since this is the maximum of their pointwise difference. Delete dominated clauses, retaining one representative of equivalent clauses. If every clause of template B is dominated by a clause of A then r_A<=r_B; every base of A is a base of B, so A may be removed from the family union. Raw clauses with offset >=k or >=|L| are dominated by rank bounds. All simplifications preserve exactness.

## 4. New mixed-cut reduction for an arbitrary fifth source

Let F_j be the baseline from A,B,X,Y only, with no further manual sources. Thus F_5 is the round-five family before adding Z. Consider any T absent from F_7 with

    0 < |T intersect Z| < k−d.

We claim the only new way to force T by time seven after inserting Z at round five is via a pair of witnesses (W,U) at round six, where U belongs to F_6 and W was forced in round six by Z and some V in F_5. Indeed T is neither Z nor disjoint from Z, so it was not added to F_5 or F_6. A round-seven pair using Z directly avoids Z, impossible. Every other newly available round-six witness is disjoint from Z. Two such new witnesses would occupy 2k points outside Z, leaving at most d points outside Z for T; the strict inequality above excludes that. A pair of old witnesses would already force T in F_7. This exhausts the possibilities.

Choose a rank-k type V in F_5, with clauses (H,c), and U in F_6, with clauses (J,e). Define z(S)=|Z intersect S|, t(S)=|T intersect S|, h(S)=|Z intersect T intersect S|. The guard for W (a basis of V disjoint from Z) is

    z(H) >= |H|−k−d−c                               (G)

for every H, since the rank of V on E minus Z must equal k. Independently U must have a basis avoiding T:

    t(E minus J) <= |E minus J|+e−k.                  (U)

For each H, force(V,{Z}) has a raw clause (L,c+|L|−2k), L=Z union (E minus H), and the usual rank bounds. The final union-rank test on E minus T is

    |(E minus T) intersect L intersect J|
       <= d+c+|L|−2k+e.

Since |L|=|H^c intersect J|+|H^c minus J|+z(H intersect J)+z(H minus J), cancelling the common terms gives exactly

    z(H minus J)+h(H intersect J)
       >= 2k−d−c−e−|H^c minus J|−t(H^c intersect J).   (M)

The extra rank bound (E,k) for W is precisely (U) in the final test; (empty,0) is automatic. Therefore (G),(U),(M), for every indicated clause or pair, are necessary and sufficient for this mixed witness-pair type. Take the disjunction over all V,U. This tests each T using only the original four-source cells, without building all five-source families anew for each Z. No approximate inequality is substituted. In Lean, mixed_count_identity proves the cardinality identity directly for four Boolean membership predicates on an arbitrary finite ground list, mixed_clause_iff proves (M), and mixed_guard_iff proves (G). Printed axioms propext, Classical.choice, Quot.sound.

## 5. Exhaustive finite exclusions

[Exact C++20 checker](../sims/round7_exact_agent6.cpp), exact blob 1fc2de93e71a69c33e71ad39d44ec468f7062391.

After normalizing A,B disjoint, their permutation stabilizer permits specifying X by a=|X∩A|, b=|X∩B|, c=|X∩R|, a+b+c=k, a>=b (swap A,B if necessary; no propagation before both). The six resulting cell capacities are k−a,a,k−b,b,k+d−c,c. Enumerate every integer split of these cells into Y and its complement with total k, then every integer split of the at most 12 nonempty cells into Z and its complement with total k. Every ordered prefix is represented; repeated sources are allowed. A new source profile determines one exact orbit under the previous stabilizer. The five-source partition has at most 24 nonempty cells.

For each four-source prefix, construct the exact F_5,F_6,F_7 using §3. Enumerate base-missing target profiles t. Select at most 60 of them in a deterministic high-coverage order; this is only an accelerator. For a fifth-source profile z, choose intersection counts h_i=max(0,z_i+t_i−capacity_i). If the sum is zero, try h_i=1 in any one cell with both z_i,t_i positive; all these are feasible target profiles in the split cells. Use only profiles satisfying the strict overlap range of §4. If every mixed type fails, the whole resulting five-source target orbit is missing from G_7. Inequalities (M) are monotone in h; the chosen small intersections tend to expose missing targets. The checker omits automatic inequalities, discards impossible systems when a necessary RHS exceeds an upper bound on its LHS, and deletes implied inequalities whose LHS has a superset of the nonnegative terms of a stronger inequality. These reductions preserve the disjunction.

For an exact missing orbit of target occupancies a_i in split cells of sizes c_i, the number of literal targets is N=product_i binom(c_i,a_i), and every point in cell i has missing degree contribution N*a_i/c_i for a_i>0. Distinct original four-source profiles give disjoint target orbits. Saturate orbit counts at 3n: if the true count is at least 3n then every participating point has contribution at least 3; otherwise the integer formula is exact. Pascal binomials are saturated at 1,000,000, safely above 3n for these runs. Point degrees themselves are saturated at 3. Reject only after more than n−k points have degree at least three.

If the accelerator cannot reject, refine the cells by Z, build the full exact G_7 by §3, and enumerate all target profiles until the degree obstruction succeeds or a survivor is printed. The program returns nonzero if any survivor exists. Thus there is no assumption that the first 60 profiles suffice. No source-orbit pruning other than the proven first-pair normalization and A/B interchange is used.

The base profile packing uses four bits per cell (at most 12); masked nibble sums are exact because every occupancy vector has total at most k<=15, so there is no inter-nibble carry. Full fallback uses ordinary integer cell sums and a 32-bit mask (at most 24 cells). For k=9,10,d=1 all cell sizes are <=11 and all intermediate saturated multiplications fit signed 32-bit. The candidate ordering affects only runtime.

Replay:

    g++ -O3 -std=c++20 round7_exact_agent6.cpp -o round7
    ./round7 validate 500
    ./round7 9 0 29
    ./round7 10 0 35

(The X group ranges can be split into disjoint intervals.) The validation compares the mixed test with the full split-template recurrence on 7,123 applicable target profiles from 500 seeded random schedules at (k,d)=(9,1),(15,2): all agree. It is a regression test, not the completeness proof.

| k | X groups | Y orbits | Z orbits | exact fallback | survivors | accelerator target checks |
|---:|---:|---:|---:|---:|---:|---:|
|9|30|18,757|135,602,907|1|0|191,402,311|
|10|36|33,034|460,427,089|0|0|545,905,399|
|Total|66|51,791|596,029,996|1|0|737,307,710|

Complete per-X-group output (timing/order-dependent maxtry omitted): [k=9](../sims/round7_exact_k9_agent6.txt) a0a3fa2fd9e9e4ceb4bc3bb087c5afff0da3e95f, [k=10](../sims/round7_exact_k10_agent6.txt) a533de295afa0f72f91b5f861b46df15e4dfc86d.

Independently checked every one of the 66 orbit-count pairs by coefficient DP. For initial cell sizes s_i, Y count is [x^k] product_i sum_(m=0)^s_i x^m. Joint Y,Z count is [x^k y^k] product_i sum_(m,q=0)^s_i (min(m,q)−max(0,m+q−s_i)+1) x^m y^q. The coefficient is the number of possible Y∩Z occupancies in that cell. All counts agree; this is independent of the recursive orbit generator.

Together §2–§5 exclude all seven-round schedules at these two parameters, and §1 gives the equality. The source open question is broad; this is a finite exact round-number advance, not a proof of the unrestricted all-d seven-round threshold or a new counted original. The next frontier is whether seven rounds are possible anywhere above k=6d+2 (at d=1 the cases k=9,10 are now rigorously excluded). The new mixed-cut form may also permit symbolic uniform necessity or far faster five-source searches. External priority and an independent nonauthor review remain outstanding.
