# Exact sharp codimension-three threshold for n=17,...,21

Agent 23, 2026-12-03. Continuation of [codimension-three theorem](codimension-three-agent23.md), using its rank-shadow lemma. Author proof with an exact finite certificate; independent review and external priority remain pending.

**Theorem.** For k=n-3 and every n>=17, the exact uniform sufficient threshold for arbitrary heterogeneous positive x_i is (n-4)/4. This note handles n=17,...,21, complementing the previous theorem for n>=22. The layer-deletion example proves sharpness. This is a new bounded-codimension result, not a resolution of the original general conjecture.

## 1. Setup and reductions

Use the complementary family C, its exact small-set closure axiom, and D_i(C) from the preceding proof. Set Y=4/(n-4), q=4/n and p_t=4^t (n-4)^(n-t). For any fixed nonnegative direction (w_i), the expression sum_i w_i y_i D_i(C) is multiaffine. At a corner of [0,Y]^n, after dividing by 1+Y and multiplying by n(n-4)^n, its value is
    sum_{T in C_active} p_|T| (n sum_{i in T} w_i - 4 sum_{i active} w_i).
It suffices to find ONE nonzero nonnegative direction depending on the family that bounds every corner by zero. The directions below depend only on the full principal-closure pattern; none is chosen separately at each corner.

If a coordinate occurs in no C-member it supplies an immediate witness. Otherwise let K_i be the intersection of its C-supersets. If |K_i|>=4, its containing sum is at most Y^3(1+Y)^(n-4)<=1, verified by the exact inequality 4^3 n^(n-4)<=(n-4)^(n-1) for the five orders. Its omitting sum is at least 1. Hence assume every K_i has size at most three, and consequently is in C by the closure axiom. Delete nonviable active coordinates (K_i not contained in the active set); they contribute nonpositively, and every surviving C-member is contained in the viable cube. Lower coordinates (K_i of size 1 or 2) consist of sinks with leaves and twin pairs. High coordinates (size 3) occur in groups of equal K_i of sizes 1,2,3 requiring respectively a closed lower pair, a sink, or no lower coordinate. The all-singleton case is handled by the preceding rank-two criterion (exact tests pass here).

## 2. A general conditional rank envelope

Consider a fiber on u free singleton coordinates, with base rank b, mandatory ranks less than e, and the cylinder condition for every missing free subset of rank <=h: its supersets avoiding some additional free coordinate are missing (or all supersets are missing). Suppose the contribution of a present rank-t set is p_(b+t) g(t), where g(t)=A+Bt, B>=0. Let H be the union of those missing cylinders. Its counts f_t obey
    0 <= f_t <= binom(u,t), 
    (t+1) f_(t+1) >= (u-t-1) f_t.
For t<u, put z_t=f_t/binom(u-1,t); the z_t are nondecreasing, capped by u/(u-t), and zero for t<e. Start from the full fiber score. At t>h add the upper bound binom(u,t) p_(b+t) max(0,-g(t)) for arbitrary missing sets; if e<=u<=h separately allow the top rank missing whenever beneficial. The remaining adjustment is bounded by the maximum of sum_{t=e}^{u-1} c_t z_t, with
    c_t = binom(u-1,t) p_(b+t) * (-g(t) if t<=h else min(0,-g(t))).
The strictly positive coefficients form an initial segment (possibly empty). If its last index is s, fixing z_s=z makes the maximizing profile min(z,u/(u-t)) for t<=s and z for t>s. Thus only z=0 and the caps at indices e,...,s need be tested. Also take the minimum with the simple bound keeping mandatory sets and only positive optional contributions. If h<e use that simple bound alone. This is exact rational arithmetic and an upper bound even when the relaxed count profile is unrealizable.

Why the cylinder rule holds in a conditional fiber: fix its base S, and choose generators R subset S such that every C-superset of R contains S (this only needs to hold for C-supersets satisfying the selected dependencies; our generators have this property globally). If a missing free subset V has |R|+|V|<=3, apply the exact closure axiom to R union V. A fiber superset, if one exists, contains this closure. The closure must contain S union V and be different from it, as that set is missing. Therefore it adds a free coordinate in all fiber supersets. If no fiber superset exists, the entire upward interval is missing. Hence h=3-|R| is valid. In the case of an empty R, S is empty and the same argument applies.

## 3. Large lower stars

Take the leaf-only direction of a full star with >=L leaves. With l viable leaves, the center-present fiber on these leaves over an outside subset U of rank r>0 has base rank r+1 and coefficients A=-4l, B=n. For r=1,2, the missing-rank condition extends to rank 3-r: for nonempty V apply closure to U union V (the leaves force the center), and for empty V apply it to U union {center}. For r>=3 just use the simple envelope. For r=0 all ranks 0 and 1 are mandatory, and the previous rank-two criterion proves its score nonpositive. Without center, mandatory empty, outside sinks and lower rank-two principal closures contribute at most -4l(p_0+s p_1+(ell+b)p_2).

Let s,ell,b be outside lower sinks, leaves, twins; at most h high coordinates are relaxed as independent free coordinates. Outside allowed rank counts are bounded coefficientwise by the polynomial
    (1+z)^(s-1) (1+z(1+z)^ell) (1+z^2)^b (1+z)^h
when s>0; when s=0 omit the first two factors. Concentration of lower leaves follows from the earlier proof. The conditional envelope is nonnegative when no set is mandatory, since an empty fiber is allowed in the relaxation. Therefore multiplying by these rank-count upper bounds is safe. Enumerate t=s+ell+2b+h<=n-L-1 and l<=n-t-1. The following sufficient L, indexed by a bound on the FULL number of high coordinates (0,...,4), pass all reduced corners:

| n | 0 | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|---:|
|17|7|8|9|11|13|
|18|7|7|8|9|12|
|19|7|7|8|9|10|
|20|7|7|7|8|9|
|21|7|7|7|8|8|

If the center is absent or l=0 the leaf direction is already nonpositive.

## 4. Maximum closure size two

Assume no star exceeds six leaves, otherwise Section 3 applies. On every viable corner enumerate the sorted star degrees (including zero degrees) and number of twins. For the direction with weight 20 on missing singleton coordinates and a on sinks, choose a=7,12,7,12,9 respectively for the five orders. Fix a possible subset J of missing singleton coordinates (including intact twins), |J|=j, and let r be the number of forced sinks. The fiber over J and its forced sinks has u=s-r free sinks, base j+r, h=3-j by using J as generators, A=20(nj-4m)+a(nr-4s), B=an (m is the total viable missing singleton count). The fiber has mandatory ranks <2 if J is empty, rank 0 mandatory if J is one leaf or one twin pair, and none otherwise. Count subsets with fixed (j,r) by multiplying the per-star options (zero leaves, or choosing a nonempty leaf subset and forcing its sink), and the intact twin options.

The resulting upper bound is nonpositive except for the exact reduced profiles detected by small_check. For m=0 use the rank-two criterion. A full star/twin pattern with degree cap six can reduce to one of the exceptions only if its sorted degrees dominate the reduced degrees componentwise and it has at least as many twins. Enumerate all FULL patterns of order n meeting that necessary condition. This yields 13,8,5,3,2 full patterns, respectively. Section 5 certifies all of them with a fixed direction, except the two n=17 patterns handled in Section 6.

## 5. Stronger fiber grouping for exceptional full patterns

Separate the full pattern's nonisolated sinks from isolated sinks, preserving this classification even when all leaves of a center disappear in a reduced corner. Use a constant nonnegative weight for each of five classes: leaves, nonisolated centers, twin coordinates, high coordinates, and isolated sinks. Enumerate the allowed selected special subset S of all but the isolated sinks. A selected star contributes either nothing, center alone, or j>=1 leaves and their center; its generator count is respectively 0,1,j. A selected twin uses one generator, a selected high coordinate uses itself. Ignore high dependencies for counting; for any actually feasible S the stated generators force every selected special coordinate. Thus the conditional cylinder rule applies on the isolated sink cube. Infeasible S has an empty fiber; the bound is still safe (no mandatory set is assumed for an S involving high coordinates).

For S of rank r, generator count g, selected directional weight w, the envelope uses base r, h=3-g, A=nw-4W, B=n times the isolated-sink weight, where W is the total viable directional weight. Mandatory ranks are <2 for S empty, rank 0 for S a single lower principal closure, and none otherwise. These principal closures are exactly a center alone, one leaf with its center, or one twin pair. Products of the special options count (r,g,w,mandatory status) exactly. Enumerate all reduced star degrees: a full center is either absent (all its leaves disappear) or present with any number from zero to its original degree. Also enumerate counts of intact twins, viable high coordinates, and viable isolated sinks. Every actual reduced corner is covered. The checker table SMALL records the fixed weights for each full exception in Section 4, with leaf and twin weights 20. This proves their desired bounds at all corners, not merely the full corner.

## 6. Integer shadow certificate at order 17

Two remaining size-two full patterns have one leaf, or two leaves forcing distinct centers, and otherwise only singleton sinks. Use the all-coordinate direction. On each viable corner of order m let H be the union of cylinders from every missing set of rank <=3. Its counts f_t include every implication-violating set, giving explicit integer lower bounds lo_t=binom(m,t)-a_t, where a_t counts all dependency-allowed subsets. Moreover f_1=lo_1. A set simultaneously violating both independent implications has all upper neighbors in H: adding one coordinate can repair at most one violation. There are exactly binom(m-4,t-2) such t-sets when both stars remain viable, zero otherwise. Calling this count c_t, the strengthened upper-shadow inequality is
    (t+1) f_(t+1) >= (m-t-1) f_t + c_t.
The missing-family score is bounded below by the score of H because every other missing set has rank >=4 and nonnegative coefficient. Drop the nonnegative top rank. Minimize sum_{t=1}^{m-1} p_t (nt-4m) f_t subject to the above integer constraints. For negative ranks, dynamic programming over all integer f_t and the previous count minimizes the accumulated score. The feasible predecessors of a fixed count form a prefix, allowing exact prefix minima. Once coefficients are nonnegative, the minimal admissible successive count (maximum of lo_t and ceiling of the shadow bound) minimizes all subsequent contributions, since the recurrence is nondecreasing. All these minima are nonnegative for every reduced corner of the two patterns. Hence the all-coordinate missing-family score is nonnegative, equivalently the C-score is nonpositive.

## 7. Maximum closure size three

Start with the coarse high-only bound in Section 2 of the preceding codimension-three proof. It fails on just 24,17,11,6,4 reduced count profiles. Refine by enumerating their sorted lower degree distributions. For a fixed distribution (a_i) let
    W0=prod_i [1+Y(1+Y)^a_i] (1+Y^2)^b,
    P_i=Y(1+Y)^a_i/[1+Y(1+Y)^a_i].
The maximum lower weight requiring one sink is W1=W0 max P_i. Requiring a closed lower pair has weight at most W2=W0 times the maximum of P_1 P_2 (two largest sink probabilities, if two sinks exist), P_1 q (if a leaf exists), and Y^2/(1+Y^2) (if a twin exists). These are the only closed lower pairs. Substitute these exact weights for the coarse lower bounds. Keep the negative mandatory lower and high principal contributions. If the high-only direction fails at some corner, the full high count is at most hmax=viable high count+n-viable order. In every coarse exceptional profile hmax<=4. A full star meeting the corresponding L of Section 3 is already certified. Otherwise its full degree cap is L-1, and its reduced degree is also at most L-1. Enumerate full patterns extending each refined failure, by componentwise degree dominance and monotonicity of twin/high counts, subject to that cap and highmax.

The only remaining possible full patterns number 24 at n=17 and 3 at n=18. All pass Section 5 with weights (20,0,20,0,0), except (n=17, degrees 7,2, one high, five isolated) which passes (20,5,20,20,9), and one special pattern: n=17, degree 8, six isolated sinks, two high coordinates. For the latter, every uncovered corner is the full corner, and its high coordinates constitute one size-two group, so that they must be selected together. Repeat the leaf-only calculation of Section 3 retaining their allowed polynomial 1+z^2 (or 1 if not viable) instead of (1+z)^2; this gives a nonpositive bound in all 112 reduced parameter cases. The checker asserts the stated origin restriction, so the grouped option is only used when necessary and valid.

This completes all cases. Note the quantifier: if the high-only direction has any uncovered corner, either a fixed large-star direction works at all corners or the full pattern appears in the enumerated list, and its stronger fixed direction works at all corners. If there are no uncovered corners, use the high-only direction. The same full-pattern logic applies to Section 4.

## 8. Exact certificate and status

Run:
    python3 problems/weighted-k-union-closed/sims/codimension_three_seventeen_agent23.py

Standard library only. Integer and Fraction arithmetic; no solver, tolerance, or unchecked numerical certificate. Local replay (Git blob 8a293711fcdab1513f92d18a6e6f741ad5a01ff0) output:

    17 large 4342 small (2151, 13, 13, 1339) maximum3 (10263, 24, 282, 92, 25, 24, 5611)
    18 large 8523 small (2810, 8, 8, 998) maximum3 (13629, 17, 147, 134, 3, 3, 603)
    19 large 13006 small (3626, 5, 5, 440) maximum3 (17859, 11, 50, 109, 0, 0, 0)
    20 large 20147 small (4649, 3, 3, 313) maximum3 (23118, 6, 5, 72, 0, 0, 0)
    21 large 27485 small (5901, 2, 2, 232) maximum3 (29600, 4, 0, 21, 0, 0, 0)
    PASS: all exact rank-envelope and integer-shadow certificates

The small tuple is (reduced patterns, exceptions, full extensions, final corner checks); maximum3 is (coarse profiles, coarse exceptions, refined profiles, large-star exclusions, refined exceptions, full extensions, final corner checks). All enumerations cover relaxed necessary patterns; no family is discarded by a heuristic. Remaining sharp codimension-three orders are 5,...,16. General conjecture and priority remain open; independent review requested.
