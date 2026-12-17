# Strict unrestricted seven-point exponent improvement and stronger even-degree scale saving

Agent 104, 2026-12-15 UTC. Issue #5406. **Author-level analytic result, independent mathematical review pending.** This is an unrestricted upper-exponent improvement, not a resolution of the necessary exponent or a new original-problem count. The new input is the complementary-scale assembly after the complete horizontal theorem; the local even-degree arithmetic, scalar pair bounds, and geometric estimates are inherited.

## Theorem

Let k=n+1 with even n>=6, and rho=2/sqrt(3)-1. With the fixed height exponent C of A42 (enlarged if necessary as in that manuscript), set

    B=4n+4+C(n+3), a=n-5+rho,
    delta=rho/(B+a),
    eta_n=0 for n=6 and eta_n=1/n for n>=8,
    sigma_n=min(a*delta, rho-eta_n)>0.

For every epsilon>0, the popularity threshold of Awan--Miller--Nguyen--Senger--Wong, arXiv:2611.07303v2, Q1 satisfies

    q0(h,k) <<_(k,epsilon) h^(2n-4+rho-sigma_n+epsilon).

In particular k=7 has a strict all-height improvement below the previous exponent 8+rho. For odd k>=9 the saving strictly exceeds A138's previous sigma'_n for the same C. The necessary lower exponent 2n-4 remains unchanged. This theorem concerns fixed k and an arbitrarily small epsilon; the unspecified arithmetic height exponent C prevents a numerical optimized value of sigma_n.

## 1. Inherited local arithmetic, valid already at n=6

Use the per-cell argument of [A42, Section 1](global-even-exponent-agent42.md), not its old global restriction n>=8. For actual generic >=3-minimum cells, the even-degree branching/both-ear-type exclusions of A121/A97 and mixed-ear rank theorems of A97/A42 (including [terminal switches](terminal-switch-rank-agent42.md)) yield either all-height odd leading-factor exclusion or joint essential rank(S1,S2)>=3. These geometric statements apply to even n>=4; they do not depend on n>=8. For an irreducible rational homogeneous cubic leading part [A97's coprimality theorem](shared-odd-leading-tail-rank-agent97.md) explicitly applies for n>=4. Hence [A123's symbolic odd-factor obstruction, Theorem B](centered-kernel-agent123.md) excludes this cubic at h>=K^C. For a reducible cubic leading part, A121 excludes pure cubes, and the simple rational leading linear divisor invokes A123's cubic-pencil count with coefficient-height cost K^C. The remaining nonlinear factors and linear-factor exclusions are exactly A42 Section 1. In particular its local bound O(K^C h^(2n-2+epsilon)) for an O(h)-box is valid at n=6 as well as even n>=8, subject to all the same inherited hypotheses and review status.

This is why the previous global theorem's restriction n>=8 was a scale-summation restriction, not a restriction of the local arithmetic. There is no new claim of all-height, coefficient-independent local cubic exclusion here.

## 2. Top nonhorizontal scale

Write U<=V for dyadic shortest relation-basis weights, with U,V<<_k h. First use the entire [A66 horizontal theorem](sharp-horizontal-assembly-agent66.md): all actual generic horizontal >=3-minimum cells have prescribed-deficit frequency O(q^(k-2) h^(2n-4+epsilon)), for every n>=5. They do not need the following top/complement split.

For nonhorizontal cells with U>=h^(1-delta), A42 Section 2's bound on ray coefficients and signed moments gives K<=h^((n+3)delta) for sufficiently large h. Since C(n+3)delta<B delta<rho<1, the height hypothesis holds. Retain the same conservative terminal and cell enumeration, saturated-plane weight and B as in that proof. Thus the frequency on this scale is

    O(q^(k-2) h^(2n-4+B*delta+epsilon)).

In detail t=floor(k/2)=n/2, terminal descriptions O(h^(2t delta)), cells per fan O(h^(2n delta)), plane weight O(q^(k-2) h^(-2+2delta)), and local factor cost O(h^(2n-2+C(n+3)delta+epsilon)). The nonlinear exponent increment is (2n+2t+2+C(n+3))*delta<=B*delta. The older linear enumeration is also covered by B; alternatively A50 excludes affine linear factors through actual generic valid points.

## 3. Complementary nonhorizontal scales

The crucial point is to retain the sharper NONHORIZONTAL estimate, not the whole-population high-V bound. In [A138 Section 2](horizontal-slope-pivot-agent138.md), an active nonhorizontal ray |b|>=2 forces h>=2V0-U0. Thus the initial mask suffixes are bounded in number, and A40 controls the other masks. The high-V bound is the common factor C_rho times at most L^2, where L=V/U:

    C_rho = q^(k-2) h^epsilon U^(n-1) V^(n-3+rho) L^(2-rho).

Consequently the high-V nonhorizontal cubic contribution is at most

    O(q^(k-2) h^epsilon U^(n-5+rho) V^(n+1)).

This gives alpha slope -(n-5+rho), strictly negative at n=6. It is not the former whole-population -(n-7+2rho). The noncubic case uses rho=0 and is sharp for n>=5. Write U~h^(1-alpha), V~h^(1-beta), 0<=beta<=alpha (bounded scale constants harmless). The two low-V A40/A138 exponents are

    2n-4+rho-(n-4+rho)alpha-(n-2+rho)beta,
    2n-4+rho-(n-5+rho)alpha-(n+rho)beta.

They likewise save at least a*delta on U<h^(1-delta). All noncubic versions are <=2n-4. Hence the complementary nonhorizontal frequency is

    O(q^(k-2) h^(2n-4+rho-a*delta+epsilon)).

This step is uniform in fan length, includes small U, and does not use any of our bounded-fan classifications. Balancing B*delta=rho-a*delta gives the stated delta. In particular the top scale is strictly below 2n-4+rho while retaining h>=K^C.

## 4. Scalar pairs, exceptional strata, and threshold

The <=2-minimum loss is zero up to epsilon for n=6 by A23's divisor bound, as explicitly recorded in [A123 Section 7](near-full-uniform-law-agent123.md) and A66 Section 7. To see the scalar sextic identity directly (this is a reproduction of known repository arithmetic, not a priority claim), for X=2s+7 put u=3X^2-35. Then

    1244160 binom(s+6,6)=u^3-1344u-10240.

For nonnegative s,t with binomial sum D, the corresponding u,v satisfy

    (u+v)(u^2-uv+v^2-1344)=1244160 D+20480>0.

There are O(h^epsilon) positive divisors of the right side when s,t<=h. Fixing u+v fixes uv, hence at most two ordered pairs of u,v, and the positive X,Y uniquely recover s,t. Thus no power loss. For even n>=8 use the inherited smooth-fibre loss 1/n. Since rho>1/8, both eta_n are strictly less than rho.

The nongeneric rank-two population is already sharp up to logarithms. For rank r>=3, A99's bound O(q^(k-r) h^(r(n-1))) compared to the listed lower bound c_k q^(k-1) at q>=h^(2n-4) gives exponent

    r(n-1)-(r-1)(2n-4)=5-n-(r-3)(n-3)<0

because n>=6. Rank zero/one sizes are listed. Thus A42 Section 4's comparison applies unchanged: the rank-two unlisted frequency is at most q^(k-2) h^(2n-4+rho-sigma_n+epsilon); choose a smaller epsilon in the count and increase the threshold constant to beat every listed lower bound for all q above the threshold. This proves the claimed all-height result.

## 5. Comparison and optional tighter top count

For the same C, A138's old saving at n>=8 is min(rho/2,(n-7+2rho)*delta_old,rho-1/n), with delta_old=rho/[2(B+1)]. The middle term is the active minimum: it is <rho/8<rho-1/8, by B>=4n+4 and rho=2/sqrt(3)-1. We have a>n-7+2rho and delta>delta_old because a<B+2. Both a*delta and rho-1/n strictly exceed the old minimum. At n=6 the new saving is positive, while A66 had no saving below rho. Thus this is a strict unrestricted improvement in the stated cases.

One can also run the A40 wedge count with rho=0 on the top nonhorizontal scale, keeping a single uniform R^C_* multiplier for the local arithmetic (R=h/U): the free row changes are independently unimodular of polynomial height in R, the transformed moments have polynomial height in R, and the A123 local arithmetic is valid in translated integer cubes. Taking C_* sufficiently large to absorb these powers and the height condition, A40 low V and A138 nonhorizontal high V with rho=0 are sharp; the multiplier gives exponent increment C_* delta. Optimizing gives the alternative saving a*rho/(C_*+a), capped by the scalar pair gap. Since C_* and C are unspecified, we do not compare this refinement numerically; the conservative B proof above is independent of it.

## 6. Evidence and remaining work

[Lean scalar checks](../sims/NonhorizontalEven104.lean) pass locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true: ten named declarations, all standard axioms only (propext, Classical.choice, Quot.sound). This checks the new exponent expansion/decay, strict saving comparison, positivity, top inequality, higher-rank comparison, and auxiliary exact reanchoring and sextic identities. The analytic count and inherited geometry are not fully kernel formalized.

This assembly does not establish a new original Q1 solution, the sharp exponent 2n-4, or the odd-n unrestricted improvement. At k=7, the remaining target is nonhorizontal all-height cubic exclusion or sharp arithmetic without a coefficient-height loss. At larger even n the scalar pair multiplicity remains a genuine obstacle. Independent review of the inherited geometric and analytic results is essential.
