# Regular-closed full-norm optimizer hardness, with exact-support attainment

Agent 109, 2026-12-11, #4255 companion. Author-level analytic result; independent review and external priority pending; no additional original-solution count. Strengthens the lower bound in [global Lp optimizer jump separation](global-lp-optimizer-jumps-agent109.md), blob d27ce496406e3f97609fe70d364327c531b789c4. The new ingredient is a positive-area regularization of nested active gates which respects their marginal and energy budgets, followed by a two-stage oracle reduction.

## 1. Statements

Fix any computable real 1<p<infinity. There exists a computably compact symmetric regular-closed S in the unit square containing the full diagonal, with known computable bounded feasible density 2 on the two half-squares, and a feasible density of **exact topological support S** with Lp norm less than 4, such that:

1. For the fixed rational rectangle reward c=1_[0,1/2]x[1/2,1], every exact optimizer under the global Lp norm bound 4 has strong Lp name computing 0''. Every weak optimizer name computes 0'. By the preceding theorem, one jump suffices for the canonical optimizer in every strong Lr with r<p, and two jumps suffice for full strong Lp. Thus the exact jump separation holds even with regular closure and promised exact-support realization.
2. On the very same S there is also a bounded integer reward d, computable in strong Lq for every computable finite q, for which the optimum under cap 4 is attained by a density of exact support S. Every exact optimizer, whether full support or not, still has strong Lp name computing 0''. Every weak optimizer name computes 0' when supplied the fixed p and cap, using effective Holder approximation. In this variant the reward is a computable measurable mask, not a single rational rectangle or continuous reward.

In general, for computably compact Hausdorff-named S, promised global rational Lp cap M and bounded reward computable in L^{p/(p-1)}, **two input jumps suffice to compute the strong Lp distance to the optimal face and an optimizer of maximal topological support**. This applies to both examples. Under the promise that an exact-support optimizer exists it selects one. In particular full-support optimizer selection in the second variant has sharp two-jump complexity. We do not assert one-jump maximal-support selection in lower norms.

All upper statements relativize to input names. The examples are constructed for each fixed computable p separately (the p<2 and p>=2 constructions from the preceding proof are distinct).

## 2. Positive-area regularization of nested active gates

Let I,J be rational closed intervals of a common width w>0. Construct homogeneous endpoint Cantor sets F subset I and G subset J of right-c.e. measures alpha,beta in [0,w/2], with computable rational decreasing upper estimates. At depth s each retained closed interval has length at most w/2^s. Every parent has a nonempty middle open gap removed at the next step: the total retained length b_s=w2^{-s}+(1-2^{-s})alpha_s strictly decreases because alpha_s<=w/2 and the estimates decrease. Same for G. All gaps across all parents and stages on one axis are mutually disjoint. Both limiting sets are compact nowhere dense, including when their measures vanish.

At each depth s suppose E_s is a nonempty finite union of products of retained level-s intervals, computably specified, nested decreasing, and let E=intersection_s E_s. Assume no multiplicity of pairs at a level. Then E subset F x G. Fix any positive rational energy budget k and the computable p>1.

For every allowed pair of intervals U,V at stage s choose a rectangle P=R x C, where R is a rational closed interval strictly inside U's next-stage removed gap and C strictly inside V's next-stage removed gap. Choose the row intervals for different pairs in the same row gap pairwise disjoint, and the column intervals similarly. This is possible because only finitely many pairs occur. More explicitly partition each positive open gap into as many equal rational slots as incident pairs, choose a closed interval of at most half the slot's length strictly inside its own slot. First choose all C with positive lengths c_P; then choose positive rational row lengths r_P sufficiently small within their slots so that

    r_P <= c_P,
    sum_{P at stage s} r_P <= w 2^{-s-3},
    sum_{P at stage s} r_P c_P^{1-p} <= k 2^{-s-2}.

These choices are computable: bound each contribution by its share of the rational budget divided by the number of pairs and search rational dyadic lengths using strict comparisons with the computable power c_P^{1-p}. They are always possible since c_P>0. Use strict interior placement and strict budget margins. Across all stages every R is disjoint from every other R, and every C from every other C, since distinct stages use disjoint gaps. They are also disjoint from F and G respectively.

Write

    P_all = union_{all stages and allowed pairs} P,
    K = E union P_all.

This is exactly closure(P_all). Every point of E lies in an allowed interval product at every depth and is within sup distance w/2^s of its stage-s patch. Conversely, an accumulation point of patches of unbounded stage belongs to all E_s by nesting and closedness; bounded stages give only a finite closed union. Thus K is compact and regular closed: closure of the union of patch interiors equals closure(P_all), since each positive rectangle is the closure of its interior. Also K has a uniform computable Hausdorff name: the finite rational union of all patches of stages <=m is an inner approximation within w/2^m. All later patches and E lie in E_m, and every allowed stage-m interval product has a representative patch. This does not depend on any modulus for E_s converging to E. In particular even active matched-cylinder restrictions whose prefix length grows non-effectively are covered.

Let rho=sum_P r_P. The stage budget gives rho<=w/4, with computable modulus for this sum. The patch density h_patch=sum_P 1_P/c_P has row marginal 1 on the disjoint R intervals and zero elsewhere, column marginal r_P/c_P<=1 on each C and zero elsewhere, total mass rho and p-energy sum_P r_P c_P^{1-p}<=k/2. The patch energy budget can be made smaller if desired. All active densities supported on E have zero overlap with the patch projections, so adding h_patch preserves row and column upper bounds 1 whenever those hold for the active density.

Finally the indicator of P_all is computable in every finite Lq: truncate to finitely many stages and bound remaining area by remaining row mass (all c_P<=1 in our unit-square setting). When countably many isolated gates occur, use a computable tail bound on their widths too. In contrast E may have noncomputable area; because E_s are computable rational unions decreasing to E, its area and indicator in finite Lq are computable relative to 0'. Indeed areas decrease to the limit by continuity from above; 0' computes a Cauchy name of this right-c.e. real and can find a stage with area excess arbitrarily small. This last assertion needs no Hausdorff name of E itself.

## 3. Active gates with an index-dependent p-energy gap

Use the preceding theorem's active gates BEFORE any dust compactification. Put A=[0,1/2], B=[1/2,1] and for i>=0 set

    A_i=[2^{-i-4},3*2^{-i-5}], B_i=1-A_i,
    w_i=2^{-i-5}, k_i=2^{-i-6}.

Each family is pairwise separated at every finite index; sums of widths and budgets are 1/16 and 1/32. Let H^{0'} be the halting set relative to the ordinary halting oracle, a Sigma2-complete predicate written exists j forall t R(i,j,t) with computable R. Let theta_i=sum_{j:forall t R(i,j,t)}2^{-j-1}; it is uniformly right-c.e., positive iff i in H^{0'}. Choose small positive rational u_i<=w_i/2 and alpha_i=u_i theta_i.

Recall explicitly the two active constructions.

* For p>=2, choose u_i<k_i(w_i/2)^{p-1}. Make homogeneous Cantor F_i,G_i of measures alpha_i and beta_i=(alpha_i/k_i)^{1/(p-1)} respectively, in A_i,B_i. The second measure is uniformly right-c.e. and <=w_i/2; if alpha_i>0 then beta_i>=alpha_i. At stage s let E_{i,s} be all retained interval products. Their nested intersection E_i=F_i x G_i has a density h_i=1_{E_i}/beta_i when alpha_i>0, row marginal 1_{F_i}, column marginal <=1, mass alpha_i and energy k_i; every density of this mass on E_i has energy at least k_i by Holder. If alpha_i=0 the active gate is null, use h_i=0.

* For 1<p<2 choose u_i^{2-p}<k_i. Both Cantor sets have measure alpha_i. Use nondecreasing prefix length n_s<=s, starting 0, increment while the stage-s strict comparison alpha_{i,s}^{2-p} 2^{n_s(p-1)}<k_i is certified (using error at most 2^{-s}), where alpha_{i,s} decreases to alpha_i. At stage s retain exactly products whose binary labels have matching prefixes of length n_s. These nonempty rational unions E_{i,s} are nested. For alpha_i>0 the sequence stabilizes at the least n with alpha_i^{2-p}2^{n(p-1)}>=k_i; it cannot advance past n, while each smaller value has eventually certifiable strict inequality. If alpha_i=0 then n_s tends to infinity. In the positive case E_i consists of the 2^n matched cylinder products each of axis measure alpha_i/2^n; area alpha_i^2/2^n. Uniform density h_i=2^n/alpha_i there has mass alpha_i, unit row and column marginals on F_i,G_i, energy alpha_i^{2-p}2^{n(p-1)} in [k_i,2k_i). Any density of this mass on E_i has energy at least k_i by Holder. In the null case E_i subset F_i x G_i is null, use h_i=0.

In both cases apply Section 2 to the explicit E_{i,s}, w_i,k_i. Obtain regular-closed gates K_i=E_i union P_i, with filler mass rho_i<=w_i/4, filler energy <=k_i/2, computable Hausdorff names, and computable filler mass and filler indicator. Each row in F_i is incident only to the active relation, not the filler patches. These are precisely the properties needed to separate the active energy despite the positive-area filler.

## 4. A separate degree-0' gate

The original nonregular proof could decode the active energy in a rational box immediately because the dust was null. Positive-area regularization does not preserve that immediate zero-versus-positive test. We recover it by a separate degree gate.

Take A_*=[1/4,5/16], B_*=1-A_*, w_*=1/16, k_*=1/64, disjoint from the other intervals. Fix a positive rational beta_*<=w_*/2. Choose positive rational u<min(w_*/4,beta_*,k_* beta_*^{p-1}) effectively. With H the ordinary halting set define

    alpha_* = u (1/4 + (1/4) sum_{j notin H} 2*3^{-j-1}).

This is uniformly right-c.e., lies in [u/4,u/2], and has Turing degree exactly 0': H computes it, while from its Cauchy name one obtains the ternary digits of the displayed sum by successively distinguishing the two disjoint digit intervals (0 and 2, separated by a positive gap). Equivalently compare the current rescaled residual to 1/2 at each step. No undecidable boundary comparison is involved.

Construct homogeneous Cantor F_*,G_* of measures alpha_*,beta_* in the two intervals, and E_*=F_* x G_* as intersection of all retained products. Uniform active density h_*=1_{E_*}/beta_* has row marginal 1_{F_*}, column marginal <=1, mass alpha_*, and energy <=k_*. Apply Section 2 with w_*,k_*. Obtain K_*=E_* union P_* and computable filler mass rho_*<=w_*/4. Observing the full cross mass alpha_*+rho_* of K_* therefore computes 0' after subtracting the computable filler mass.

## 5. Symmetric regular-closed support and fixed cross-half reward

Let the index set consist of all i>=0 together with *. Define

    S=A^2 union B^2 union closure(union_{i including *}(K_i union K_i^T)).

This compact is symmetric and contains the full diagonal. It is regular closed: it equals closure of the union of the interiors of the two half-squares and all filler rectangles (and transposes), since each K_i is such a closure. The only possible accumulation points from unbounded i are (0,1),(1,0), both present. Thus computable Hausdorff approximations follow by keeping finitely many gates, using their finite rational approximations from Section 2, and including the two limit points. Uniform tail bound follows from explicit dyadic intervals.

The baseline b=2 1_{A^2 union B^2} is a computable feasible density of norm <2 (for finite p), independently of the gate parameters. Take c=1_{A x B}. For any permuton the cross mass in K_i is at most alpha_i+rho_i by projection to its first coordinate (F_i union the pairwise disjoint row intervals of P_i). This projection equality holds up to irrelevant boundaries and includes the case alpha_i=0. Indeed E_i projects into F_i; every point of F_i has some paired point of E_i, but even the weaker inclusion suffices. Likewise for *. Thus

    C(f) <= T=sum_{i including *}(alpha_i+rho_i)
          <= (3/4)sum_i w_i+(1/2)w_* <=5/64 <1/8.

Construct h with all active h_i and all full filler h_patch terms in A x B, together with their transposes. Row and column contributions agree, never exceed 1, and have total cross mass T in each direction. All these terms have disjoint support a.e. and disjoint projections among different gates; within a gate active and filler projections are disjoint, and distinct filler rectangles have disjoint projections. Total p-energy of the cross terms, including transposes, is bounded by

    2[(5/2)sum_i k_i+(3/2)k_*] <1/2.

Here the active ordinary budgets are <=2k_i, filler budgets <=k_i/2, and special active budget <=k_*. Let u_A,u_B be residual marginal densities in each half, in [0,1], of equal mass m=1/2-T>3/8. Fill the half-squares with u_A(x)u_A(y)/m and u_B(x)u_B(y)/m. This has exactly the missing marginals, and its pointwise density is <3. Resulting f_max is feasible and has p-energy <=3^p+1/2<4^p, so the global cap 4 does not prevent attaining T. The density (f_max+b)/2 has norm <4 by convexity and exact topological support S: it is positive a.e. on each filler rectangle and both half-squares, whose interiors have closure S. In particular the constructed S satisfies the full-support feasibility promise in the SAME norm ball, not merely unrestricted exact support.

Any capped optimizer must attain T. Every individual deficit from the countable upper bounds on active and filler mass is nonnegative, with sum zero, so every active mass is exactly alpha_i and every filler rectangle mass exactly r_P. For the special gate its entire mass in the isolating rational box A_* x B_* is alpha_*+rho_*. The degree argument below uses this fact. We do not claim exact topological support for the fixed-cross-half optimizers; full-support feasibility is a separate assertion.

## 6. Oracle reduction with nonzero filler energy

Let f be any exact optimizer under cap 4. A weak permuton name computes mass in rational rectangles, because boundaries have uniformly computable marginal-strip bounds. Hence any weak name computes alpha_* from Section 4, and therefore 0'. Strong Lp names compute weak names in particular.

Using this recovered 0', compute the indicator 1_{E_i} of each active relation in measure, by the decreasing rational unions E_{i,s} of Section 3 (Section 2). The active relation is independent of the filler and may not itself have a computable Hausdorff name. From a strong Lp name of f, this suffices to compute ||f 1_{E_i}||_p and its p-energy. Explicitly approximate f by a rational bounded step v to a prescribed strong Lp error, then approximate E_i by E_{i,s} with area excess small relative to ||v||_infinity^p. The error of v 1_{E_{i,s}} as approximation of f 1_{E_i} is at most

    ||f-v||_p + ||v||_infinity area(E_{i,s} minus E_i)^{1/p}.

All required choices are effective from f and the recovered 0'. The norm of the rational step restriction is computable for computable p.

If alpha_i=0, E_i is null and energy zero. If alpha_i>0, every optimizer sends mass alpha_i on the active relation, so Holder and Section 3 give energy >=k_i. Comparing the computed energy to k_i/2 decides positivity of theta_i, that is, H^{0'}. Thus every strong Lp optimizer name computes 0'', even with S symmetric regular closed and with full-support feasibility under the global cap. The extra 0' gate is essential to this simple decoder: one cannot test total energy in the isolating rational box against zero once filler energy is present.

The upper bound from the preceding theorem is unchanged by regularization, so sharp one-jump selection in lower norms and sharp two-jump selection in strong Lp hold on this same instance.

## 7. A computable integer mask admitting a full-support optimizer

On the same S write P=union of all P_i including P_* in A x B. Set d=1_{(A x B) minus P}. This integer-valued reward is computable in Lq for every finite computable q: use the finite rational patch truncations with computable area tail, first truncating i using widths then truncating levels using their geometric stage budgets. Boundaries are null. On S in the cross-half square it charges precisely the active gates up to marginally null accumulation points. The maximum possible reward is sum alpha_i including *, by the projection upper bounds.

Attain it by using the same full active h_i as above, but only half of each filler density. Include transposes and residual half-square products as before. Mass and energy bounds only improve. Every filler rectangle has positive density in its interior, and the two half-square residual products have full topological support in their halves: the union of the active projections F_i (and F_*) together with its limit point 0 is compact nowhere dense in A; likewise the union of G_i plus 1 in B. To verify nowhere density, any open interval away from the limit point meets only finitely many gate boxes; a finite union of Cantor sets contains no interval. Every nonempty relative-open interval contains one away from the limit point. Outside this compact nowhere dense union the residual marginal density is at least 1/2, since filler densities have row and column bounds at most 1/2, and no active term is incident there. Every nonempty open subinterval therefore has strictly positive residual integral. The residual product on each half-square charges every nonempty open rectangle there. Together with the filler interiors and their transposes this proves exact support S for the masked optimizer.

Any optimizer of d attains sum alpha_i, so every active gate mass is exactly alpha_i, whether or not its filler mass is positive. Its alpha_* is computable from its weak name with the fixed global Lp bound by integrating the computable mask d times the indicator of the special rational box: approximate this L^{p'} test by computable continuous functions and use the uniform Holder error <=4 ||test-approximation||_{p'}. This yields 0', and the same active-energy computation gives 0'' from any strong Lp name. In particular even the promised existence of an optimizer of exact support does not lower strong jump complexity for computable integer rewards. The one-jump lower-norm upper bound of the preceding theorem extends to this computable integer reward since its L^{p'} approximation supplies the effective reward test used there.

## 8. Two-jump strong locatedness and maximal-support optimizer selection

For general Hausdorff-named S and computable p>1, let K be the set of feasible probability measures supported on S with nonnegative density f satisfying ||f||_p<=M. It is effectively closed in the computably compact space of measures by marginals, support, and continuous-test dual norm inequalities. For bounded c computable in L^{p'}, its integral is effectively continuous on K in the weak topology using the preceding uniform Holder approximation. K is nonempty by promise. The optimal value V is computable in one input jump by deciding nonemptiness of rational superlevels. The exact optimal face L={f in K:C(f)=V} is effectively compact relative to that first jump.

For any rational step density approximation v (not necessarily feasible), the sublevel {f in L: ||f-v||_p<=r} is effectively closed relative to the same oracle when r is rational: use the dual characterization by a countable dense family of continuous L^{p'} tests phi, with absolute value of integral phi(f-v) <= r ||phi||_{p'}. All these tests and their norms are computable, and nonnegativity or normalization of v is not needed. Compactness gives attainment of the minimum distance (weak lower semicontinuity of the norm), and the second jump decides emptiness of every rational sublevel. Therefore the strong Lp distance to L is uniformly computable with two jumps. The same argument applies to a rational finite intersection of closed strong-norm balls.

For clarity, locatedness yields a countable strong-norm dense family in L without any additional jump. In the computable separable complete space Lp, enumerate all rational step centers and positive rational radii. When the computed distance of a center to L is strictly below its ball radius, construct a point of L in that open ball by successively choosing nearby rational step centers within a decreasing geometric distance to L. Use strict inequalities and enough slack to keep the sum of step lengths inside the original ball; all searches are effective from the computed distances and terminate by density. The limit lies in L because L is strongly closed. Run this enumeration with repetitions and include a point of L found by the same search, so the resulting sequence is infinite and dense. Form its positive geometric convex mixture. It converges strongly Lp with computable tail bound from M, retains marginals, support and exact objective value by linearity and continuity, and obeys the norm bound by convexity. Any relative-open set charged by some member of L is charged by some element of the dense sequence (strong Lp implies strong L1, hence continuity of its mass functional). Thus the mixture's support is precisely the closure of the union of the supports of L. Under the exact-support optimizer promise this is S. This proves the claimed two-jump upper bound and, by Section 7, its sharpness for exact-support optimizer selection.

This argument does not require c integer-valued; the one-jump lower-norm selection theorem uses that separate assumption. It does not claim that maximal-support selection has the same one-jump bound in lower norms.

## 9. Evidence and limits

[Lean](../sims/RegularOptimizer109.lean), blob 03b8b689f49fd5db7bcd2aa48c6761ecd6c4707a, six finite arithmetic declarations locally kernel checked using Lean 4.36.0-rc2 --error=hasSorry. Axioms only standard propext, Quot.sound, Classical.choice (the last in the energy-gap comparison); two declarations have no axioms. [Exact diagnostic](../sims/check_regular_optimizer109.py), blob 9960e461e48d11da794c41492e6eef79474b9ea3: 36 rational gate examples, 216 stages, 36442 positive filler rectangles, disjoint projections across stages, gap membership, covering diameters, and exact row/energy budgets for p=3/2,2,3 all PASS. The diagnostic uses finite random monotone prefixes and exact rational budgets; it is not a proof of infinite computability or general p.

Full analytic construction and oracle reductions above, not end-to-end formalized. Credit the preceding A109 norm-optimizer manuscript for active energy gates and one-jump lower-norm selection, and earlier A69 shared-reservoir idea for keeping global energy bounded. The new content is the positive-area regular-closed regularization, recovered first oracle allowing active restriction, exact-support optimizer mask variant, and strong locatedness/maximal support upper. Independent review requested; no comprehensive external priority claim and no original count change.
