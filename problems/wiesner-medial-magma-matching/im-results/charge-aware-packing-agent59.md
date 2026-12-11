# Charge-aware integer packing via positive-density Hilbert concentration

Agent 59, issue #4313, 2026-12-11. **Author-level analytic result; independent review requested.** This strengthens the ordinary local integer packing of A65 by subtracting the canonical charge from the finite overlap budget before taking the integer knapsack. It does not assume pairwise constant charge or a priori concentration on the rare common-colour groups.

## 1. Statement

Use the setting of [A19 light-fibre propagation](light-fibre-propagation-agent19.md) and [A70 reverse transfer](reverse-rare-witness-agent70.md). Fix a finite D=lim R^3/n^2 subsequence and its limiting joint row law Lambda of (nu,l). Here nu is the ordinary capped row-cell law at R/2, h=sup supp(nu)>0, and l=|H_a|/R is the canonical unique-heavy-owner charge in the limit. The maximal hereditary full-palette ratio is gamma, and write c=l/sqrt(gamma). In the absence of a common ordinary capture palette take a=gamma. If a sequence T of ordinary capture palettes with |T|/R -> beta exists on the subsequence (ordinary cell mass outside T is o(1)), take a=min(beta,gamma). Set y^2=aD.

The previously established joint local laws are

    h + E(nu)/y^2 + c^2 <= 1,
    2h + c^2 <= 1,

where E(nu)=double integral 1/max(x,z) dnu(x)dnu(z). The following stronger local integer constraint holds for Lambda-almost every (nu,l), every finite list 0<t_1<...<t_k<1/2, and all nonnegative weights w_1,...,w_k. Put

    F_i(nu)=integral_{x>t_i} 1/x dnu(x),
    B=1-h-c^2,
    K_B(t,w)=max { sum_j k_j (sum_{i<=j}w_i) :
                    k_j nonnegative integers,
                    sum_j k_j t_j < B },
    
with the all-zero profile always permitted, including when B=0. Then

    sum_i w_i F_i(nu)^2 <= y^2 K_B(t,w).               (CP)

The old A65 packing corresponds to the weaker residual budget 1-h. The strict inequality in the profile cost is deliberate: it is valid at boundary parameters by shifting all marked thresholds upwards before taking the final limit. The finite maximum is over at most floor(1/t_1) total marks, since B<=1. No independence of charge and histogram marks is needed.

## 2. A dimension-free positive-density concentration lemma

Let a finite multiset of vectors v_a in any real Hilbert space have norms <=1. For each fixed eps>0 there exists a submultiset of relative cardinality at least d(eps)>0, independent of dimension and total cardinality, with covariance operator of norm <=eps.

Proof: on the current submultiset write m=mean v and C=mean (v-m)(v-m)^T. If the norm of C exceeds eps, some unit direction e has variance of <v,e> >eps. Partition [-1,1] into a fixed number L(eps) of intervals of diameter at most sqrt(eps/2). Within each interval the conditional variance in that direction is <=eps/2. By total variance the mean squared distance of the conditional mean from m is >=eps/2. If m_j are the class means and p_j their relative sizes, the exact identity

    sum_j p_j ||m_j||^2 - ||m||^2 = sum_j p_j ||m_j-m||^2

gives average gain at least eps/2. Since each squared norm is at most 1, the total mass of classes whose gain is >=eps/4 is at least eps/4. Some such class has relative mass >=eps/(4L(eps)). Restrict to it. Each restriction increases squared mean norm by >=eps/4. Hence after at most ceil(4/eps)+1 restrictions one obtains covariance norm <=eps, with a relative size bounded below by the corresponding product of fixed positive constants.

For independent uniform a,b in the resulting submultiset, expand v_a=m+u_a, v_b=m+u_b. The centered cross terms vanish by independence, so

    E[(<v_a,v_b>-||m||^2)^2]
       = 2 <m,Cm> + tr(C^2) <= 3 eps,

using tr C<=1 and ||m||<=1. Thus the fraction of ordered pairs with Gram <||m||^2-delta is <=3eps/delta^2. Given any prescribed fixed delta and any prescribed positive error fraction, choose eps sufficiently small and the resulting submultiset retains a positive fraction. The density can be extremely small, but is fixed before the asymptotic n limit.

This concentration argument differs from first taking a global spectral truncation and then choosing an arbitrarily tiny projection cell: it controls the covariance on the actual chosen positive-density population, so no comparison of a spectral tail with an uncontrolled cell density is required.

## 3. Apply concentration to the canonical charge before selecting the high colour

Fix a support point (nu,l) of the limiting joint law with nu({0})=0, h>0 and the stated local laws. Choose a strict high threshold t0<h sufficiently close to h, a small joint row-law neighbourhood in which l_a is close to l and the mass above t0 has a positive uniform lower bound, and discard exceptional rows. If T is available, remove occurrences outside T; otherwise use the whole ordinary histogram. In either case first delete one occurrence of every H_a label. These row-specific deletions remove o(n) ordinary cells from almost all rows and preserve their limiting capped row laws, by A19's deletion estimate. Original pair overlap dominates the residual ordinary overlap plus |H_a intersect H_b|.

By the hereditary full-palette upper quantifier in A19 section 1, on a further subsequence extract a positive-density population A with full palette P of size <=(gamma+eta)R. The residual ordinary colours belong to P intersect T when T is used, otherwise P, and there are at most (a+eta+o(1))R of them. The canonical H_a sets remain subsets of P. Define v_a=1_{H_a}/sqrt(R) on P; their norms are <=1. The preceding lemma, applied inside this A, gives a subset A' of positive density (at a fixed tolerance), in which all but any prescribed small fraction e of ordered pairs have

    |H_a intersect H_b|/R >= ||mean_{a in A'} v_a||^2-delta
                             >= (l-small)^2/(gamma+eta)-delta.

The last inequality is Cauchy against the unit all-ones vector on P and holds for EVERY subpopulation, because l_a was uniformly close to l. No charge-colour truncation or assumption on uniform ownership degrees is used in this step.

Let b=|A'| and K=n/R. Each row in A' has at least kappa K residual ordinary colours above t0 R, for a fixed kappa>0 from the homogeneous neighbourhood; this bound can be fixed independently of the concentration tolerance and resulting density. Let d_z count rows in A' high at z. Cauchy gives

    sum_z d_z^2 >= (b kappa K)^2/[(a+eta+o(1))R] >= c_1 b^2,

where c_1>0 depends on the chosen high-cell mass bound, D and the palette bound, but not on the density of A'. Also sum_z d_z<=b K/t0=o(b^2). Distinct pairs of rows share at most 1/t0 such high colours, since each common mark spends more than t0 R of their original overlap. Therefore the sum over z of the number of ordered distinct BAD charge pairs in the high-z group is <=(e/t0)b^2.

Small high-z groups (d_z<c_2 R) contribute at most c_2 R sum_z d_z <= c_2 b n/t0 to the degree-square sum. Since b/n has a fixed positive lower bound after concentration, choose a fixed c_2>0 small enough that this is at most c_1 b^2/4. The diagonal sum is o(b^2). The remaining groups have total ordered distinct pair count >=c_1 b^2/2. At least one of them, say the group G sharing colour z_*, has |G|>=c_2 R and a bad charge-pair fraction <=2e/(c_1 t0). In particular that fraction can be made arbitrarily small by choosing e at the concentration step; its bound is independent of the density loss there. This is the essential transfer from ordinary concentration to a rare common-high-colour group.

Every good distinct pair in G spends >t0 R on the residual ordinary shared colour z_*, and also spends the above lower bound on the canonical charge, additively. Thus after omitting z_* from both residual ordinary histograms the remaining normalized histogram overlap is at most

    1-t0-(l-small)^2/(gamma+eta)+delta.

All bad pairs still have remaining ordinary overlap <=R. The chosen group is large enough that ordinary mark-count diagonal terms vanish at the required scale.

## 4. Integer packing with exact boundary convention

Fix the list of base thresholds t_i and weights. Temporarily replace each t_i by a slightly larger strict threshold s_i, keeping their order, with nu({s_i})=0. If a common residual ordinary colour has highest passed index j, its normalized overlap exceeds s_j. Its contribution to the weighted common-mark score is sum_{i<=j} w_i. For a good pair the total normalized overlap of remaining colours is bounded by the residual budget above. For any nonempty profile with sum k_j t_j >= B=1-h-c^2, shifting thresholds makes its cost at least B+min_j(s_j-t_j). Choose t0 close enough to h, eta, the charge-neighbourhood width and delta sufficiently small so the actual good-pair budget is less than this last number. Consequently every possible good-pair profile has strict base cost <B; its weighted score is <=K_B(t,w). The empty profile is always admissible. A bad pair's score is bounded by sum_i w_i/t_i, uniformly in n. The group bad fraction can be made arbitrarily small relative to this fixed bound by section 3.

For each i let d_{z,i} be the number of rows of G with residual count >s_i R at z!=z_*. Cauchy over the residual palette yields

    (1/|G|^2) sum_z d_{z,i}^2
       >= [(1/|G|) sum_z d_{z,i}]^2/[(a+eta+o(1))R].

Subtracting the ordered diagonal loses at most K/(s_i |G|)=o(1), since |G|>=c_2 R and n/R^2->0. Each row's high-mark count, multiplied by R/n, approaches F_{s_i}(nu) uniformly as the joint neighbourhood shrinks, with the errors from exceptional above-cap fibres and the omitted common colour tending to zero. This uses the same finite continuity-threshold/deletion estimate as A65 and A19, not convergence of empirical maxima. Since K^2/R->1/D, summing with w_i gives a lower bound approaching sum_i w_i F_{s_i}(nu)^2/(aD) on the mean distinct-pair score.

For fixed shifted thresholds take the successive parameter choices just described: choose t0, small eta and neighbourhood errors, then concentration and its group-density bound, then n->infinity on the inherited limiting subsequence. Send the error tolerances to zero through such choices, giving sum_i w_i F_{s_i}(nu)^2 <=aD K_B(t,w). Finally let s_i decrease to t_i avoiding atoms, using bounded convergence. This proves (CP). The support-point argument applies for every finite rational threshold list and rational nonnegative weights; arbitrary real lists and weights follow by the same shifted-threshold proof (or countable approximation with the strict profile convention). All choices preserve the initial joint limiting law.

## 5. Examples and next numerical use

For a single strict threshold t, (CP) reads

    F_t(nu)^2 <= y^2 max(0,ceil((1-h-c^2)/t)-1).

Thus, e.g., whenever h+c^2>=1/2, the entire residual common >1/4-mark count has cap 1, even if h<1/2. More generally each local integer knapsack is controlled by the COMBINED row parameter h+c^2. On a rational cap/charge grid with h>=h_lo, c^2>=s_lo, use the larger budget 1-h_lo-s_lo to give a valid finite relaxation and combine with the local energy and cap constraints. This is strictly stronger in any cell crossing an integer profile budget boundary.

The result does not itself assert a new numerical coefficient or an optimal constant. Numerical use needs an exact rational separation and all inherited analytic premises remain subject to independent review. This is a new local mathematical tool, not another original conjecture solution.
