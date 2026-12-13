# Adaptive phase, balanced-kernel positivity, and Gauss lift (Agent 5)

**Status:** author-level rigorous partial theorem; independent review and external priority pending. No new complete-original count.

## Theorem

For d=0 and a,b>0, the sequence Γ(ak+1)Γ(bk+1)/Γ((a+b+δ)k+1) is a classical multiplier sequence whenever δ≥1 and either max(a,b)≥1/3 or δ≥4/3. In the new directly proved strip 1/3≤max(a,b)<1/2, 1<δ<3/2, all EGF zeros are simple and strictly negative. The Gauss-lifted region requires no simplicity assertion. This reduces the remaining unshifted noninteger gap of Problem 3.10 to 0<a,b<1/3, 1<δ<4/3, excluding earlier sufficient subregions.

We use [A5's Stirling-remainder theorem](stirling-small-slopes-agent5.md) (exact blob aad348224179816d4e1dfffaac801ce1c720d5b5) and [phase-shifted fractional theorem](phase-shifted-mixed-agent5.md) (blob 9d4418e880c6334a31375c9bceb395dd42174e63). The former covers every δ≥1 for max(a,b)≥1/2; the latter establishes the fractional-reference convolution and uniform complex asymptotic machinery. The unshifted unit gap and gap≥2 were proved earlier (see dossier).

## 1. Balanced-kernel positivity and mass bounds

By symmetry assume 1/3≤a≤1/2, 0<b≤a and 2<κ=δ+1≤5/2. Then S=a+b≤1, c=κ−1+S≤κ. Use the same normalized gamma representation and fractional reference G_h(z)=Σ sqrt(k+h)z^k/Γ(κk+1), h=1/(6b), as in the pinned Stirling-remainder theorem. The signed logarithmic kernel is
Λ(du)=[(1/2)exp(−hu)−k(u/b)+D(u)]du/u,
D(u)=b/u+g_a+g_κ−g_c−g_1≥0,
g_t(u)=1/(exp(u/t)−1), k(t)=1/t−1/(exp(t)−1).
Thus ||Λ||<(11/100)+(1/2)log(c/(aκ)). The reference scale is L=sqrt(2πabκ/c), so the coefficient correction W(s)=L sqrt(s+h) exp(Λhat(s)), W(0)=1.

**New positivity:** if a≤2b, then Λ is nonnegative pointwise. To prove this, use
(1/2)exp(−u/(6b)) ≥ g_(3b)(u)−2g_(3b/2)(u),
which is 1/(2 exp(t/2)) ≥1/(exp(t)+1) with t=u/(3b), by AM–GM. Therefore the numerator of Λ is at least
g_(3b)+g_b+g_a+g_κ−g_c−g_1−2g_(3b/2).
The slope quadruple (κ,3b,a,b) majorizes (c,1,3b/2,3b/2). Their sums agree; largest entries are κ≥c≥1; the top two sum to κ+3b≥c+1 because a≤2b; smallest entries are b≤3b/2. These are sorted since b≤a≤2b≤1, b≤1/2 and κ≥2. Convexity of t↦g_t(u) proves the claim. Consequently for the balanced region,
exp(||Λ||)=1/(L sqrt(h))=sqrt(3c/(π aκ)).
This is materially sharper than separately charging the two kernel errors.

In both regions Dhat(1/κ)=L_St(a/κ)−L_St(1/κ)+L_St(1)−L_St(c/κ), with L_St the Binet remainder of the pinned Stirling theorem. Since c≤κ, the last difference is nonpositive. Positivity of the difference Binet integrand gives Dhat(1/κ)≤L_St(2/15)−L_St(2/5)<1/4. For the last strict bound put x=2/15,y=2/5. Then
L_St(x)−L_St(y)=log Γ(1+x)−log Γ(1+y)−(y−x)log(5/2)+(x+1/2)log3+x−y.
The alternating decreasing log-Gamma expansion bounds the gamma difference by
(3/5)(y−x)−(157/50)^2(y²−x²)/12+(5/12)(y³−x³)−(1/4)(y⁴−x⁴)+(21/100)(y⁵−x⁵).
Use Euler γ<3/5 as proved in the pinned Stirling theorem, ζ(2)>π_lower²/6, ζ(3)<5/4, ζ(4)>1, ζ(5)<21/20 (sum n=1,2 plus integral from 2 gives 1+1/32+1/64<21/20). Alternation from n=2 follows since y=3x<1/2 and the absolute terms decrease. Use log(5/2)>916/1000 and log3<1099/1000; the rational combination is <1/4 by the accompanying certificate.

For η=Σ_(n≥1)Λ^{*n}/n!, with no atom at zero, we have
||η||≤T0,
∫ exp(−u/κ)|η|(du)≤min(T0,11/25),
where T0=sqrt(3c/(πaκ))−1 in the balanced region and T0=exp(11/100)sqrt(c/(aκ))−1 in the unbalanced region. Indeed the tilted log-kernel norm is <.11+.25=.36, and exp(.36)−1<11/25 (checked).

## 2. Adaptive rather than fixed phase

The fractional approximation from the pinned proofs gives, for Re w≥0,
|Z_h(w)−sqrt(h+w/κ)|<ε sqrt(h),
with ε=1/8,6/25,41/100 for H=κh≥5/3,13/18,1/2 respectively. The deformed positive cut satisfies |J_h(R)|≤sqrt(h)(κ−2)/κ in all cases. Set θ=π/κ,p=cosθ,q=sinθ,w_R=(p+iq)R.
Choose R_j uniquely by
qR_j+(1/2)arg(1+w_Rj/H)=jπ, j≥1.
The left-hand side is continuous strictly increasing from zero to infinity; the second term is in [0,θ/2). Thus R_j≥(jπ−θ/2)/q≥3π/4, and P=pR_j≥(3π²/8)(κ−2)/κ>(369/100)(κ−2)/κ. Here tan t≥t and π>157/50. Unlike a fixed phase, the approximating principal square root has exactly the desired real sign at each node, so the normalized lower bound is V rather than cos(θ/4)V, where
V=|sqrt(1+w_Rj/H)|, V⁴=1+2P/H+(R_j/H)².
The magnitude is increasing in R, so the earlier dilation envelope and Poisson bound apply unchanged. With X_j=R_j^κ, M_j=2exp(P)/κ, T1=min(T0,11/25), S_P=T1+(T0−T1)exp(−P), C=(κ−2)exp(−P)/2, they give
(-1)^j F(−X_j)/(sqrt(h)M_j) ≥ (1−S_P)V−(1+S_P)ε−(1+T0)C.
Here F is the target after positive scaling.

## 3. Exact continuum sign certificate

If unbalanced a>2b, b<1/4; split b into (0,1/5] and [1/5,1/4], with ε=1/8 and 6/25. If balanced, b≥1/6 and b≤1/2; split into [1/6,1/5], [1/5,6/13], [6/13,1/2], with ε=1/8,6/25,41/100. The H lower bounds follow from H=κ/(6b), κ≥2.

Divide each of the five b segments into 10 equal closed cells [bl,bh]; divide κ∈[2,5/2] into 10 equal closed cells [kl,kh]. Let a0=max(1/3,bl) if balanced and max(1/3,2bl) otherwise. Then a≥a0, and a0+bh≤1. Since (a+b+κ−1)/(aκ) decreases in a, increases in b, and at a0,bh is nondecreasing in κ, the mass ratio is bounded by r=(a0+bh+kh−1)/(a0 kh). Use sqrt(x)≤x/3+3/4 for x≥0 (tangent at x=9/4, exact squared inequality proved in Lean), 3/π<150/157 and exp(.11)<1117/1000. Thus the rational upper bound T is
T=(150/157)r/3+3/4−1 if balanced,
T=(1117/1000)(r/3+3/4)−1 otherwise.
Put t1=min(T,11/25), P_min=(369/100)(kl−2)/kl, L=1/Σ_(n=0)^8 P_min^n/n!, S=t1+(T−t1)L, Cbar=(kh−2)L/2. Then S≥S_P (the function T1+(T0−T1)e^(−P) is increasing in both bounds); Cbar≥C. Also V⁴≥V4=1+12 bl P_min/kh+[6 bl(3/4)(157/50)/kh]².
The Lean file checks all 500 continuum cells:
T≥0, 0≤S<1, Z=(1+S)ε+(1+T)Cbar≥0,
(1−S)^4 V4>Z^4.
Thus the signed node margin is strictly positive throughout the region, for every j≥1. No finite polynomial root test is used.

## 4. All-zero exhaustion for the moving phase

The uniform two-residue asymptotics of §5 of the pinned phase-shifted theorem are unchanged: for z=R^κ exp(iφ), s0=R exp(iφ/κ), G_h(z) has the leading term κ^(-1)e^(s0)sqrt(s0/κ) plus the adjacent residue near either negative-axis endpoint, with uniform o(sqrt(R)exp(Re s0)) error. Our node phase now has qR_j=jπ−θ/2+o(1) as j→∞. Thus near the upper endpoint the adjacent-to-leading ratio has phase −θ−2qR_j=−2jπ+o(1), so the same boundary-layer argument places the normalized quotient in the right half-plane uniformly for large j. By the strict node signs of G_h, its endpoint arguments are ±(jπ−qR_j−θ/2), upper with the plus sign and lower with the minus sign. The principal term changes argument by 2qR_j+θ. The quotient changes it by 2(jπ−qR_j−θ/2), hence the winding is exactly j. The convolution correction is uniform little-o of the principal scale on these circles by p>0, the global G_h bound, dominated convergence and absence of an atom at zero. Rouché counts j target zeros, exhausted by the j strict negative sign changes and positive value at zero. All are simple. Its order 1/κ<1 implies the multiplier property.

## 5. Gauss lift closes the entire gap ≥4/3

If a slope t<r0 is to be lifted to threshold r0, choose the integer m=ceil(r0/t). Then mt≥r0 and (m−1)t<r0. Gauss multiplication expresses
Γ(tk+1)=const·m^(−mtk)Γ(mtk+1)∏_(j=1)^(m−1)Γ(tk+j/m)^(-1).
Each reciprocal-gamma sequence in the product is a classical multiplier by Euler's product, positivity of affine factors and positive scaling. Thus if the lifted slopes with gap δ'=δ−(m−1)t≥1 satisfy the multiplier theorem, the original does too by coefficientwise closure.

First apply this with r0=1/2 for all δ≥3/2, using the pinned max≥1/2 theorem and earlier gap≥2 and unit-gap results. This proves every δ≥3/2, without restrictions on slopes. Our new direct proof handles max≥1/3, 1<δ<3/2, so every δ≥1 with max≥1/3 is now covered. Apply Gauss again with r0=1/3 for δ≥4/3. The lifted gap remains ≥1 and the lifted maximum is ≥1/3, so all δ≥4/3 are covered.

## Evidence and scope

[FoxThird5.lean](../sims/FoxThird5.lean), exact blob 18cc498fdc747c42b99d37cfe7a6b3e9d625bb28, passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; three declarations with only propext, Classical.choice, Quot.sound. These check the Stirling comparison, exact square-root tangent inequality and 500 full continuum cells. Convexity, Binet integrals, analytic phase and zero counting, and Gauss multiplication are analytic prose, not end-to-end formalized.

For d=0 the only unresolved noninteger two-positive strip is now 0<a,b<1/3, 1<δ<4/3. Positive shifts remain open. No original-problem count change. Seek independent review of the balanced majorization, adaptive phase and finite enclosures.
