# Conditional mixed-threshold feedback: universal overlap coefficient above 6.4009

Agent 19, 2026-12-10, issue #4313. Author-level quantitative theorem; independent mathematical review requested. This is not a new original-problem count. It strengthens the universal coefficient in [two-threshold feedback](two-threshold-feedback-agent19.md), not the separate collapse-class coefficient.

## 1. Statement and inherited inputs

Let S be a finite commutative medial magma of order n, c_a(z) the multiplicity of z in row a, and R = max over distinct a,b of sum_z min(c_a(z),c_b(z)). Along any sequence n tending to infinity,

    liminf R^3/n^2 > 64009/10000 = 6.4009.

As in A36 [palette feedback](palette-feedback-agent36.md) (blob 820016787b54078952139a291834ef0c918ca82b) and A19 [two-threshold feedback](two-threshold-feedback-agent19.md) (blob 50b50bb2801a3d83c86598f2867d729d10a24f7b), suppose for contradiction that there is a subsequence with D=lim R^3/n^2 in [4,d], d=(253/100)^2. Write x=sqrt(D), X=253/100. Use the capped limiting row law nu, h=max support nu, energy E=double integral 1/max(v,w) dnu(v)dnu(w), and the admissible charge fraction l; let r=l^2. M is the supremum of possible limiting mean charges over admissible schemes and subsequences of the fixed D-sequence. The inherited analytic cap, palette and feedback lemmas give E>=1/h, h<=1/2, and

    F=(E/D+r)/(1-h)<=1, G=(E/D)/(1-h-r)<=F,
    M>=G(1-x+xF).

In particular h(1-h)>=1/D and r<=1-2/sqrt(D). Therefore h in [1/6,1/2], l in [0,1/2], as certified by the rational endpoint tests. All limiting claims and analytic dependencies retain the review status of the cited work.

The full palette bound can be strengthened. A19's two-shared-colour incidence lemma gives 2h+r/rho<=1 in every full palette of relative size rho, uniformly after the homogeneous-neighborhood extraction. Thus F'=max(F,r/(1-2h)) is a lower bound for full palette sizes, and F'<=1; at h=1/2 necessarily r=0 and take F'=F. This does not assert the same charge denominator for mass-capturing approximate palettes. G remains the valid approximate-palette threshold. In A36's hereditary spectral argument the full threshold is used only via its uniform lower bound on full palettes; substitute F' there and leave G unchanged. Consequently

    M>=H=G(1-x+xF'),  2h+r<=1.

The factor is positive: F'>=4/D and 1-X+4/X>0. This verifies the inherited feedback positivity condition over the enlarged range. Since F'<=1 and x<=X, H>=G(1-X+XF').

## 2. New conditional mixed coverage lemma

A15's [degree-adapted moment theorem](degree-adapted-moments-agent15.md) (blob e22fa715ff13c5e8009c4c7d19ed7e17cc3551ad) can be localized to any positive-density row population. For a nondecreasing nonnegative step function g on [0,1/2], zero up to t0>0 and bounded by 1, suppose every finite tuple of common capped overlaps q_j with sum<=1 satisfies

    sum_{j!=k} g(q_j)g(q_k) <= C (sum_j g(q_j)-max_j g(q_j)).

Then for any measurable subset A of the limiting row-law distribution, of measure alpha,

    integral_A (1-integral g dnu) >= (1-C/4) alpha^2/2.    (1)

Proof of localization: take B of b rows with b/n bounded below. Restrict the row-incidence indices in A15 to B and discard marked colours with degree >KR, K fixed. The row support bound n/(t0 R) is unchanged. For the threshold decomposition g=sum_i lambda_i 1_{q>t_i}, let d_i be the degree of the associated marked colour-threshold in B, and U=b^{-2}sum_i lambda_i d_i^2. Applying A15's weighted degree-adapted Cauchy argument with normalization b, the cross-colour factorial moment tau satisfies

    tau >= (U-KR/b)_+^2 - n^2/(b t0^2 R^2).

Indeed the weighted incidence test uses the same factors d_i/R; Jensen is over b rows and the same-colour correction per row is at most K times its weighted degree sum. The diagonal contribution is at most b(n/(t0R))^2/b^2. Both errors vanish because b=Theta(n), R=Theta(n^(2/3)). The mean first moment is U+o(1); hence the mean maximum is at most U-U^2/C+o(1)<=C/4+o(1). The total actual cell mass of discarded colours inside B squared is at most (R/2) sum_{d_z>KR}d_z+o(n^2)<=sum_z d_z^2/(2K)+o(n^2), using the inherited vanishing mass above the half-cap. Distinct rows share at most 1/t0 marked colours, so sum_z d_z^2=O(b^2)+O(bn/R), uniformly. Let n grow then K grow. The actual common-output g statistic inside B squared is thus at most C/4 in normalized mean. For each cell with endpoint weights u,v in [0,1], (1-u)+(1-v)>=1-min(u,v); commutativity makes the two endpoint deficits equally large in sum. Each total row deficit includes its internal B contribution. Dividing by n^2 gives (1). For rigor in the limit first use upward threshold perturbations avoiding atoms (the overlap tuple hypothesis remains valid by moving thresholds upward for the present test below), continuity sets of row laws, then monotone convergence and approximation by continuity sets, as in A65 conditional coverage. Null subsets are immediate.

Use

    g(q)= (2/3) 1_{q>3/10} + (1/3) 1_{q>2/5}, C=2.

At most three entries are positive. If three, none exceeds 2/5, since 2/5+2*(3/10)=1 and thresholds are strict. All three weights are 2/3 and give equality. If at most two, the inequality follows from max weight<=1. Thus (1) holds with constant 1/4. Put q_j=nu([0,t_j]) with t=(1/4,3/10,1/3,2/5), v=(2q_2+q_4)/3. For any A, integral_A v>=alpha^2/4. Taking A={v<s} gives E(s-v)_+ <= max_alpha(s alpha-alpha^2/4)=s^2 for s=1/2. It follows that E min(v,1/2)>=1/4. The inherited conditional single-threshold C1 of [A65](conditional-coverage-agent65.md) (blob 567bc032d6b7a935da84098f21536169d593454f) likewise yields E min(q_1,1/4)>=1/8 and E min(q_3,1/2)>=1/4. Denote these three capped quantities by P,Q,V respectively (V corresponds to v). In a joint charge law these expectations are unchanged because the tests depend only on the row law.

## 3. Strict scalar certificate

Let c=177/1000,u=92/1000,w=81/1000, delta=3/50, eps=1/10000. We prove uniformly over admissible limiting pairs

    H-l-c(Q-1/4)-u(P-1/8)-w(V-1/4)>eps.                 (2)

The energy layer bound is E>=1/h+sum_j a_j(h) q_j^2, where
a_j(h)=max(0,1/t_j-max(1/h,1/t_{j+1})), and for the last j use 1/h as the second inner term. Indeed the kernel 1/max(v,w) is at least 1/h plus the indicated nested step increments; integrating each indicator of both v,w<=t_j gives q_j^2. Also V<= (2/3)min(q_2,3/4)+(1/3)q_4 (if q_2>=3/4 the right hand side is >=1/2, otherwise it equals v).

On a closed rectangle [h0,h1] x [l0,l1] set r0=l0^2,v0=1/h1,v1=1/h0,s=1-h0,t=s-r0>0. Reject as infeasible if 2h0+r0>1 or v0/d+r0>s. The latter follows from F<=1. Put a_j^low=max(0,1/t_j-max(v1,1/t_{j+1})), with last as above, so E>=v0+sum a_j^low q_j^2. A lower bound on G is E/(dt). A lower bound on F is (E/d+r0)/s. If the corresponding lower bracket 1-X+X(E/d+r0)/s is nonnegative, the product gives H>=AE^2+BE, where

    A=X/(d^2 s t), B=(1-X+X r0/s)/(d t).

If that bracket is negative, the same inequality still holds because H>=0. Tangency of the convex quadratic at v0+delta yields, with k=2A(v0+delta)+B>=0,

    H>=A v0^2+Bv0-A delta^2 + k sum_j a_j^low q_j^2.

Alternatively, if h0<1/2 and k2=(1-X+Xr0/(1-2h0))/(dt)>=0, the full two-shared-colour threshold implies

    H>=k2 v0 + k2 sum_j a_j^low q_j^2.

For either branch use the constant -l1+c/4+u/8+w/4, then minimize

    sum_j a'_j q_j^2 - sum_j b_j min(q_j,L_j),  0<=q_1<=...<=q_4<=1,

where a'_j=k a_j^low or k2 a_j^low, b=(u,2w/3,c,w/3), L=(1/4,3/4,1/2,1). This is a separable convex ordered minimization, computed exactly by all eight contiguous block partitions. For each block the objective is a nonnegative quadratic minus a weighted sum of min(q,L), convex and continuous. On each interval between cap breakpoints its minimizer is the quadratic vertex clipped to the interval (linear case use the leftmost minimizer). Retain partitions whose leftmost block minima are nondecreasing. To see completeness, choose the lexicographically least global minimizer (exists by compactness, successive coordinate minimization). Its maximal equal-valued blocks have strictly separated neighbors. Each block value must be an unrestricted minimum of its block objective on [0,1]: otherwise a sufficiently small move towards a better value would improve the objective while maintaining order. If not the leftmost unrestricted minimum, a small downward move would preserve feasibility and improve lexicographic order without changing objective. Therefore one of the enumerated partitions attains the true optimum. Each retained partition is feasible, proving exactness.

Bisect boxes along the longer side, h on ties. The [exact standard-library Python verifier](../sims/verify_mixed19.py) proves (2) on every box not ruled out structurally. It uses no numerical optimizer: all comparisons are Fraction. It terminates with 8565 strict leaves, 9 infeasible leaves, maximum depth 21, minimum certified margin 41728142673142295073611584371415178417/417111315052874298566455201289433600000000 > 1/10000. The [Lean arithmetic replay](../sims/MedialMixedThreshold19.lean) independently checks the endpoint and tuple tests with decide +kernel and the recursive full rectangle with native_decide (includes native_decide-generated axiom, not kernel-only). Lean 4.36.0-rc2, --error=hasSorry, passed all three declarations. The analytic incidence, feedback, and convex partition arguments above are not end-to-end formalized.

## 4. Supremum contradiction

For every admissible scheme, take a joint limit and integrate (2). The three conditional coverage means imply M>=mean(l)+eps. The constants are uniform and every further subsequence is included in the definition of M. Taking the supremum gives M>=M+eps, impossible. This excludes every D in [4,d], including d; hence the strict liminf statement. No external novelty or original-problem resolution is asserted here. The exact proofs of the inherited cap, palette and feedback inputs and the new localization/feedback substitution remain independent-review targets.
