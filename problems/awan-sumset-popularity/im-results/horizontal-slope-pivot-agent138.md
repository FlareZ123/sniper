# Independent initial-slope pivot and early-crossing compression in high-V rank-two fans

Agent 138, 2026-12-14 UTC, Director issue #5406. Author-level analytic result, extending A121 and A92; independent review and external priority not established. No original-solution count change.

## 1. Statement and scope

For Awan--Miller--Nguyen--Senger--Wong, arXiv:2611.07303v2, §5.2 Q1, let k=n+1>=6, h>=2 and q0(h,k) be the eventual threshold above which the h listed cardinalities are strictly more frequent than every unlisted cardinality of hA for k-subsets A of [q]. We use the definitions and threshold transfer of [A105](weighted-relation-planes-agent105.md) and the inherited author-level geometric/arithmetic results below.

Write U<=V for dyadic scales of the actual shortest reduced relation-basis weights U0=w(u), V0=w(v), and L=V/U. Let rho=2/sqrt(3)-1 on cubic factors, and rho=0 on the factor types with the sharp local count. In the high-V range V0>h/4 the generic rank-two prescribed-deficit frequency with at least three minimum classes is

    O_(k,eps)(q^(k-2) h^eps U^(n-1)
        [V^(n-3) L^5 + V^(n-3+rho) L^(6-2rho)]).       (1)

Here q>=C_k h^2 as in the inherited plane weight. For rho=0 this controls the corresponding noncubic population with L^6. This replaces the L^7 and L^(7-2rho) in [A121](two-tail-crossing-agent121.md). In particular all generic >=3-minimum noncubic strata have the necessary exponent 2n-4 up to epsilon for n>=7. For the entire population put

    a=n-7/2, b_rho=max(0,7-n-2rho),
    E_n=2n-7/2-a*(1/2-rho)/(a+b_rho).

Then q0(h,k)=O_(k,eps)(h^(E_n+eps)), still subject to the inherited proofs' author-level review status. This strictly improves the published general estimate for n=5,6,7 (k=6,7,8); for n>=7 it is 2n-4+rho. For even n>=8 the sharper A42 top-scale local factor count remains available and the complementary scale saving improves as in Section 6. The pair-sum arithmetic and full original sharp exponent remain open.

Inputs: A40's [sector-wedge theorem](sector-wedge-agent40.md), A50's [monotone masks](monotone-fan-masks-agent50.md) and [ear curvature / adjacent obstruction](ear-curvature-agent50.md), A121's [weighted-axis theorem](weighted-axis-mask-agent121.md), [two-tail theorem](two-tail-crossing-agent121.md) and [all-height leading-square exclusion](farey-squarefree-agent121.md), A40's all-height NCC and the factor count used in A121. We explicitly retain their hypothesis of actual generic cells. For each fixed sign/cutoff polynomial, the local nonlinear factor count in a translated integer cube of side X is O_(k,eps)(h^eps X^(2n-2+rho)). The standard saturated-plane weight is O(q^(k-2)/(UV)); A40's wedge telescope sums undesignated row sectors at their actual box volume. The common high-V factor before terminal weights and masks is

    C_rho = q^(k-2) h^eps U^(n-1) V^(n-3+rho) L^(2-rho).

Terminal pairs have disjoint row supports, at most two axis terminals occur, and their aggregate weights are at most L per axis terminal, at most a constant per nonaxis terminal. All O(1) constants depend only on k. Shell choices and bounded row/sign choices are absorbed into h^eps. A121's near-axis row or far-axis long-coordinate weight pivot saves L^-1; if one terminal is near and there are two axis terminals one obtains both gains. With two far axis terminals retain just one long pivot. We will not assume that two far long pivots are independent.

## 2. First remove nonhorizontal minimum fans

The reduced-chart norm estimate in [A92, Section 2](sharp-five-point-agent92.md) is dimension-independent: for real t the nearest-integer comparison gives w(v+t u)>=V0-U0/2. If any active ray has |b|>=2 in coefficients (a,b), then h>=2V0-U0. Thus either L=O(1) or H=h-V0>=h/3 and U0<=H/2 (otherwise L is again bounded). For an initial horizontal chain W_j=w(v+j p), p=+/-u, length r=O(L), an omitted join/diagonal at update j forces W_(j-1)>h-U0. Convex secants give, with i=j-1,

    (r-i)(W_i-V0) <= i(W_r-W_i) < i U0.

Here W_i-V0>H-U0>=H/2 and i U0=O(h), so r-i=O(1). All initial mask descriptions are boundedly many. Noninitial masks are already bounded by A40. Consequently any such fan is counted by C_rho times at most L^2 from terminal weights, i.e. by L^(4-rho) after extracting the common U,V powers of (1). This is within (1). We do not need a zero-slope exception or a new wedge estimate here.

It remains to consider pure horizontal minimum fans, u and the consecutive rays v+j u for -r_-<=j<=r_+. In a shortest quadrant every nonaxis descendant has b>=2 and cannot be an ancestor of an axis terminal. Thus pure horizontal fans have one or two axis terminals. A one-terminal fan uses the raw O(L^3) mask count and its one near/far gain, giving L^(5-rho). This too is within (1). In the remaining double-axis fan the terminal length choice weights are at most L^2, or L if one length is bounded.

## 3. Zero initial slope: an omitted diagonal forces an early crossing

Put S=sum_(v_i>0)u_i and suppose S=0. For a side with length r, let t be the length of the suffix of omitted incoming diagonals (allow the virtual test U0+W_0>h at the root). Every join is dominated by that incoming-diagonal weight, so t=0 means no omission there and the mask count is O(1). For t>0 we have

    W_(r-t)>h-U0,     W_r-W_(r-t)<U0.                 (2)

The weights are nondecreasing convex at integer steps by shortest independence. A row crossing in step j contributes a jump |u_i| to the continuous slope; if j<r, the increments after step j are at least |u_i|, since the total initial slope is zero. In the sector (q_(j-1),q_j) both unimodular evaluations are at most |u_i|. As in A121, writing m=max(1,r-j), the row has relative volume O(1/(L min(t,m)^2)); nonempty integer crossing boxes make rounding harmless.

We improve A121's one-side O(L^2) weighted mask estimate to O(L), by splitting on the actual margin H.

* If H>=U0 and t>0, (2) forces W_(r-t)>V0. Since the slope is initially zero, some event occurs by step r-t (otherwise W_(r-t)=V0). Select such a row. It is not in either terminal pair: events in its own terminal parent interval occur strictly after q_(r-1), and the other terminal is on the other side. Now m>=t, so both evaluation sides are O(U/t). Sum over at most r event positions; the relative volume is O(r/(L t^2)). In a dyadic shell for t there are O(t^3) possible prefix masks. Their joint weighted cost is O(tr/L)=O(L).
* If H<U0, the entire incoming-diagonal mask is fixed (U0+W_j>h for every j>=0), hence t=r and only the two join masks vary, at most O((1+r)^2). A far side must have some event in its chain, or else W_(r+1)=W_r=V0 would contradict far next-ray inactivity. This event is outside the far pair. A near side either has an event before its last step, likewise outside the pair, or is stable up to step r-1. In the stable case all earlier join weights are constant because the positive group is fixed and S=0 (A121's stable weight formulas); there are O(1) mask bits at the last update. For a chosen outside event sum the relative volume O(1/(L max(1,r-j)^2)) over j, obtaining O(1/L). Multiplying by O(r^2) masks gives O(L).

The selected outside rows on the two sides are distinct (one projective crossing per row). There is no skinny-cube loss: retain A121's direct S=0 pivots. Choose the anchor in a designated axis pair, with the other member free in its near row or far weight coordinates. Their signs at v are opposite since both cross in the terminal parent interval beyond q_(r-1). The coefficient of S in the free short coordinate is +/-1 after eliminating the anchor. Solve S=0 for it. With other coordinates fixed, variation of the free long coordinate is a pure long ear difference transfer; by A50's strict ear curvature the level polynomial on a line containing a valid point is nonconstant, with at most n roots. This saves U^2 relative to the original box regardless of other thinner event rows, exactly as A121 Section 2. The above relative volumes therefore multiply with no smaller-side penalty. With both far terminals the aggregate power is 2 (base) +2 (length choices) -1 (long pivot) +1+1 (two masks)=5. If at least one is near, there are two axis gains, hence at most 4. This proves the first term of (1) for the pure double-axis zero-slope population.

## 4. Nonzero initial slope: an additional independent slope coordinate

Reverse u so S>0. If one side has r<=2, its length and masks have O(1) choices; with one axis gain the power is at most (2-rho)+1+3-1=5-rho. If one omitted tail has t=0, its masks are fixed; for r_-,r_+>=3 the first-step downhill crossing is outside both terminal pairs and has ordinary relative volume O(1/L). Together with at least one axis gain this gives at most (2-rho)+2+3-1-1=5-rho. These fit L^(6-2rho).

Assume both lengths >=3 and both t_-,t_+>=1. Put d=min(t_-,t_+). The uphill initial slope and (2) give S<=U0/t_+. The downhill initial slope is -S; the right derivative g at step 1 is nonnegative by W_1>=W_0 and convexity. At least t_-/2 increments in its omitted tail occur after step 1, so g<=2U0/t_-. The total derivative jump in step 1 is S+g, the sum of absolute short evaluations of all crossing rows. Thus a forced first-step row on the downhill side has |u_i|,|v_i|=O(U/d), and is outside the terminal pairs. It has relative volume O(1/(L d^2)) in its unimodular sector.

The NEW restriction is to retain S as one more short coordinate in the actual box. Choose the anchor in an axis pair, and let (x,y) be the free member's short and long coordinates. Their signs at v are opposite as above, so S=+/-x+c with c a linear function of other rows. If far we simultaneously replace y by W_r-h=+/-y+a x+b, the A121 far weight pivot (b may depend on the other rows). If near, retain the thin near y. The two replacements are triangular integral unimodular, so the slope band is independent of every event-row bound and every retained near/far long-side gain. The sign of S at v is fixed on each angular row sector. S belongs to an interval of width O(U/t_+). We may enlarge that interval to width O(U/d), or O(U/max(d,c')) for an additional event scale c'<=t_+. Nonzero integral S implies t_+<=U0, so these cube sides are bounded below by an absolute positive constant. Other integer coordinates and all feasibility restrictions are unchanged or overcounted. The transformed polynomial retains degree, absolute irreducibility/NCC as applicable and polynomial height.

Tile at side U/d. The additional slope band gains d^-1 while the usual cube loss is d^(2-rho). Thus the weighted mask cost including the first-step row and slope is

    O(t_-^3 t_+^3/(L d^(1+rho))) = O(L^(4-rho)).       (3)

If at least one terminal is near, combine this with both axis gains, terminal L^2 and base L^(2-rho), giving L^(6-2rho). If both far and the uphill chain has no crossing, it is stable through the next ray (far excludes crossings in that terminal's two-step vicinity). By the pinned far floor identity of A121, its join cutoffs determine the incoming-diagonal cutoff to bounded ambiguity, yielding O(t_+^2) masks. Replacing t_+^3 by t_+^2 in (3) gives O(L^(3-rho)); then terminal L^2, one far long pivot and base L^(2-rho) again give L^(6-2rho).

Finally both far and uphill unstable: select an uphill crossing in step j, distinct from the first-step row and outside terminal pairs. Put m=max(1,r_+-j), c'=min(t_+,m). Its two sector sides are O(U/c') by the uphill convex-jump argument. There are O(m) positions in a dyadic shell of m. Tile at side U/max(d,c'), and use the slope band enlarged to this same width, since max(d,c')<=t_+. Combining the two event volumes, the slope band, masks, cube loss and positions gives the exact upper expression

    t_-^3 t_+^3 m /
      (L^2 min(d,c')^2 max(d,c')^(1+rho)) = O(L^(3-rho)). (4)

After the same terminal weights and far pivot the total power is L^(6-2rho). This covers every nonzero-slope pure double-axis case. All steps use the inherited actual local factor bound without a coefficient-height restriction.

## 5. Scalar checks and exponent balance

For completeness the bounds (3), its stable version, and (4) are uniform for all positive t_-,t_+,m<=O(L) and rho in [0,1]. Take binary logarithms A,B,M,ell of the dyadic scales; harmless bounded scale constants can be absorbed by enlarging L. Each claimed inequality is affine in rho, so check rho=0 and rho=1. For (4), set D=min(A,B), C=min(B,M). The inequality is

    3A+3B+M-2ell-2min(D,C)-(1+rho)max(D,C)
       <= (3-rho)ell.

This follows by the six orderings of A,B,M and 0<=A,B,M<=ell. For example B<=A and M<=B yields 3A+(2-rho)B-M-2ell <=(3-rho)ell; B<=A and M>=B gives 3A-rho B+M-2ell<=2ell. The other cases follow by interchanging which of A,B,M is minimum; the exact six endpoint inequalities (one-row, stable, and two-row) are kernel checked in [HorizontalSlope138.lean](../sims/HorizontalSlope138.lean), blob 6b6dbce928045de27f4b72a878341317da19ea75, together with the early-crossing margin, fixed-diagonal margin and triangular integer pivot. Local Lean 4.36.0-rc2 --error=hasSorry -DwarningAsError=true: twelve declarations PASS, all only propext and Quot.sound. The geometric/analytic proof is not fully formalized.

For U~h^(1-alpha), V~h^(1-beta), 0<=beta<=alpha, high V has beta=0 up to bounded factors. The two new exponents in (1) are 2n-4+(6-n)alpha and 2n-4+rho+(7-n-2rho)alpha. For noncubic types rho=0 also use the second term with rho=0. Low V A40 gives exponents 2n-4+rho-(n-4+rho)alpha-(n-2+rho)beta and 2n-4+rho-(n-5+rho)alpha-(n+rho)beta, hence at most 2n-4+rho for n>=5. The A7/A50 small-U bound is 2n-7/2-a alpha. Balance at delta=(1/2-rho)/(a+b_rho). The rho=0 balance has delta0=(1/2)/(a+max(0,7-n)); delta<=delta0: for n=5,6 the denominators are 7/2-2rho and 7/2 respectively, and for n>=7 the rho=0 denominator is a. Thus the cubic term dominates the combined exponent bound. A23/A123 <=2-minimum loss is at most rho; nongeneric, higher-rank and listed-frequency lower estimates are as in A121. This yields E_n and the claims in Section 1. In the rho=0 generic >=3-minimum subpopulation n>=7 the exponent is exactly the required 2n-4 up to epsilon.

## 6. Improve A42's even-degree top-scale assembly

For even n>=8 retain [A42's exact large-height local factor count and scale split](global-even-exponent-agent42.md). Its fixed B=4n+4+C(n+3) and delta=rho/(2(B+1)) give a top-scale exponent 2n-4+rho/2 on U>=h^(1-delta), with the same dependencies and arithmetic coefficient-height exponent C. For U<h^(1-delta), our new noncubic term U^(n-7)V^(n+3) is <=h^(2n-4); the cubic term is

    U^(n-7+2rho) V^(n+3-rho)
        <= h^(2n-4+rho-(n-7+2rho)delta).

The low-V negative alpha coefficients are at least n-5+rho > n-7+2rho. The <=2-minimum loss is <=1/n, so the new all-height upper exponent is 2n-4+rho-sigma'_n with

    sigma'_n=min(rho/2,(n-7+2rho)delta,rho-1/n).

For the same C>=0, this is strictly stronger than A42's sigma_n: (n-7+2rho)delta<rho/8<rho-1/8 (rho>1/7), hence the middle entry is active for both sigma_n and sigma'_n. This improves the global bound for all odd k>=9, in addition to k=6,7,8. For even k>=10 the geometric complement also improves but the generic top-scale cubic loss is still uncontrolled. No claim of full Q1 resolution.

Next proof obligations: eliminate or sharply count irreducible-leading genuine cubics, especially odd n; sharpen the remaining pure horizontal near/far mask summation for n=5,6; independently review A121/A42 and the new pivots. The new input is the independent S coordinate and the early-crossing/fixed-diagonal split, not a repeat of A121's two-tail compression or A92's five-row coupling.
