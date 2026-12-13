# Phase-shifted fractional reference closes the full unshifted mixed-slope strip (Agent 5)

**Status:** new analytic partial theorem for Craven–Csordas Problem 3.10, independent review and external priority pending. No new complete-original count.

## Theorem

For every a≥1, 0<b, 1<δ<2, c=a+b+δ, d=0, the EGF of Γ(ak+1)Γ(bk+1)/Γ(ck+1) has exclusively simple strictly negative zeros, hence the sequence is a classical multiplier sequence. The swapped statement also holds. This completes the entire mixed-slope parameter strip for every positive real gap δ≥1 (simplicity asserted here for 1<δ<2). The new proof treats 1/5≤b≤6/13. The earlier [extreme mixed](weighted-fractional-mixed-agent5.md) blob 999a4b9d122f92cf89bd4a55a3df2510c902857c and [central/large slope](sharper-half-order-agent5.md) blob 1b6505afe195d0502238e58a817141b020aeaa82 theorems handle the complement. This improves the latter's Gauss-lifted region, including simplicity throughout the noninteger gap.

Three new mechanisms matter: combining the beta-ratio and one-numerator gamma-kernel errors before bounding their variation; a rigorous right-half-plane fractional-density TV estimate for a much wider scale range; and a phase-centered grid with a logarithmic-scale bound on the positive Hankel cut.

## 1. Improved joint kernel budget

Use the notation of the pinned extreme mixed proof, §1: κ=1+δ, θ=π/κ, p=cos θ, q=sin θ, A=a+δ, c=A+b, and D=a^a b^b κ^κ/c^c. The rescaled EGF is Σ W(k)z^k/Γ(κk+1), W=W_1 B as in that manuscript. The positive kernel R(u)=g_A+g_1−g_a−g_κ, where g_x(u)=1/(exp(u/x)−1), comes from W_1; Q(u)=g_c−g_A−g_b comes from the beta ratio B. Put h=1/(6b) and k(t)=1/t−1/(exp(t)−1). Then
Δ(u)=k(u/b)−Q(u)=b/u−g_c+g_A≥0,
Λ(du)=[(1/2)exp(−hu)−k(u/b)+Δ(u)−R(u)]du/u.
As in that proof, W(s)=L_a L_B sqrt(s+h) exp(Λhat(s)), where L_a=sqrt(aκ/A), L_B=sqrt(2πAb/c). All terms are finite in total variation after the indicated cancellations at zero.

**Key improvement:** define R_inf(u)=δ/u+g_1−g_κ. The function x↦g'_x(u) is increasing and at most 1/u. Thus
R_inf−R = ∫_a^(a+δ)(1/u−g'_x)dx,
Δ = ∫_(a+δ)^(a+δ+b)(1/u−g'_x)dx.
Because b≤δ and the integrand is nonnegative decreasing, Δ≤R_inf−R pointwise. Also R≥0 because a≥1. Consequently |Δ−R|≤Δ+R≤R_inf, *without charging simultaneously the incompatible worst cases in a*.

The universal integral ∫_0^∞|k(t)−exp(−t/6)/2|dt/t<11/100 is proved with exact rational certificate in [A51](complete-unshifted-real-agent51.md) blob b3dab721e61e632ccd897bea4656e3867b2ab0fa, §2 (Lean 454424ceec5f96c818f704dc9e5ac52e9f63f52b). It follows that
∫ |Λ| ≤ 11/100+(1/2)log κ,
∫ exp(−u/κ)|Λ|(du) ≤ 11/100+I(κ),
I(κ)=(1/2+1/κ)log κ−1+1/κ+log Γ(1+1/κ).
These are the exact R_inf mass and tilted mass computed in the pinned extreme mixed proof, §1. I(κ) is nonnegative increasing because R_inf and exp(−u/κ) both increase with κ, and I(κ)≤(1/2)log κ.

Let η=Σ_(n≥1)Λ^{*n}/n!; it has no atom at zero. Put T0=exp(11/100)sqrt(κ)−1, T1=exp(11/100+I(κ))−1. For every P≥0, the convolution bound and positive exponential-series expansion give
||η||≤T0,
∫ exp[−P(1−exp(−u/κ))]|η|(du) ≤ S(P)=T1+(T0−T1)exp(−P).
This follows termwise by ∫exp(−j u/κ)|η|≤T1 for j≥1 and the total bound for j=0. It is the same Poisson-series smoothing as before with a strictly improved joint budget.

## 2. Wider fractional approximation

Let G_h(z)=Σ sqrt(k+h)z^k/Γ(κk+1). The target, after positive scaling, is F(z)=G_h(z)+∫G_h(exp(−u)z)dη(u). Define
Z_h(w)=sqrt(h)+∫_0^∞[1−exp(−w(1−exp(−u/κ)))] exp(−hu)du/(2sqrt(π)u^(3/2)).
For Re w≥0, we prove
|Z_h(w)−sqrt(h+w/κ)| < (6/25)sqrt(h), whenever H=κh≥13/18.   (1)

Under v=1−exp(−u/κ) the Lévy density in Z_h is ρ(v)=(1−v)^(H−1)/(2sqrt(πκ)[−log(1−v)]^(3/2)) on 0<v<1, zero elsewhere. The density for sqrt(h+w/κ) is ρ_L(v)=exp(−Hv)/(2sqrt(πκ)v^(3/2)) on v>0. The difference is integrable at zero since the leading v^(−3/2) coefficients agree; its signed mass is zero by comparing lower cutoffs: the two original u cutoffs differ by O(v²), while the density is O(v^(−3/2)). Thus the error is at most 2∫(ρ−ρ_L)_+. Write L=−log(1−v) and ℓ_H(v)=(1−H)L+Hv+(3/2)log(v/L). After dividing by sqrt(h) the bound is
(1/sqrt(πH))∫_0^1 v^(−3/2) exp(−Hv)(exp(ℓ_H(v))−1)_+dv.
This decreases with H because L>v and every nonnegative factor decreases. It suffices to bound it at H_0=13/18.

For x=sqrt(v), the integral before the prefactor becomes 2∫_0^1 exp(−H_0 v)(exp(ℓ(v))−1)_+/v dx. We certify a rational upper bound on 0≤x≤98/100 and use the exact transformed tail. Let A(v)=Σ_(n≥0)v^n/(n+2), so L/v=1+v A(v). For each x-cell [i/100,(i+1)/100], i=0,...,97, let l,r be the squares of its endpoints, and set
a_l=Σ_(n=0)^19 l^n/(n+2),
a_r=Σ_(n=0)^19 r^n/(n+2)+r^20/[22(1−r)],
z=l a_l/(2+l a_l).
Then a_l≤A(v)≤a_r. The positive atanh series for log(1+v A(v)) gives
ℓ(v)/v = 1+(1−H_0)vA(v)−(3/2)log(1+vA(v))/v
≤ e_i := max(0, 1+(1−H_0)r a_r − [3 a_l/(2+r a_r)] Σ_(j=0)^5 z^(2j)/(2j+1)).
The formula also bounds the limit at v=0. All 98 exact cells have 0≤e_i≤H_0, so exp(−Hv)(exp(ℓ)−1)_+/v ≤ e_i exp(−(H_0−e_i)l). Upper bound this by e_i/(1+y+y²/2+y³/6), y=(H_0−e_i)l. The Lean certificate compares each rational bound with a specified integer cap divided by 1000; their sum is 15990. Hence the integral on this part, including its prefactor, is <(4/3)*15990/100000, since πH_0>9/4.

For the tail v≥(98/100)^2, discard the negative part of the linear density and substitute y=−log(1−v). The normalized positive difference bound is at most
(1/sqrt(πH_0))∫_(L_0)^∞ exp(−H_0 y)y^(−3/2)dy
< (1/8)/[(3/2)H_0(51/10)].
Here L_0>3 by e<11/4 and the exact rational comparison (11/4)^3(1−(98/100)^2)<1; e^(3H_0)>8 by its degree-six Taylor sum; sqrt(3)>17/10. The sum of both rational bounds is <6/25. All comparisons are checked by the accompanying Lean file. This proves (1) on the entire right half-plane, not only along sampled w.

## 3. Better positive-cut estimate and centered phase

The Mittag–Leffler E(z)=Σ z^k/Γ(κk+1) has on the negative ray
E(−R^κ)=M(R)cos(qR)+J(R), M(R)=2exp(pR)/κ,
where J is the Laplace transform of a positive finite measure of total mass J(0)=1−2/κ; see the exact Hankel formula in the pinned extreme mixed proof, §2. Fractional Bernstein deformation gives
G_h(−R^κ)=M(R) Re[exp(iqR) Z_h((p+iq)R)]+J_h(R),
J_h(R)=sqrt(h)J(R)+∫[J(R)−J(exp(−u/κ)R)]exp(−hu)du/(2sqrt(π)u^(3/2)).
The integrand of the second term is nonpositive. For x≥0 and u≥0, 0≤exp(−x exp(−u/κ))−exp(−x)≤u/(eκ), by differentiating in logarithmic scale and using sup x exp(−x)=1/e. Integrating gives
−sqrt(h)J(0)/(2eH)≤J_h(R)≤sqrt(h)J(0).
Since H≥13/18, |J_h(R)|≤sqrt(h)J(0) for every R≥0. This sharper bound avoids the earlier linear growth in pR.

Choose R_j=(jπ−θ/4)/q, X_j=R_j^κ, P=pR_j, M_j=M(R_j), and V_j=|sqrt(1+(p+iq)R_j/H)|. The argument of the square root is between 0 and θ/2. Rotating by −θ/4 therefore gives real part at least cos(θ/4)V_j>(23/25)V_j. Its magnitude is nondecreasing in R. By (1), at each node
(-1)^j G_h(−X_j)/(sqrt(h)M_j) ≥ (23/25)V_j−6/25−C,
where C=exp(−P)(κ−2)/2. At every dilation of this node,
|G_h(−exp(−u)X_j)|/(sqrt(h)M_j) ≤ (V_j+6/25)exp[−P(1−exp(−u/κ))]+C.
Consequently the target signed node value, normalized by sqrt(h)M_j, is at least
(23/25−S(P))V_j−(1+S(P))6/25−(1+T0)C.      (2)

## 4. Every gap and every node: exact continuum certificate

For 1/5≤b≤6/13, 2≤κ≤3, 13/18≤H=κ/(6b)≤5κ/6. Also R_j≥7π/8 and
P≥(π−θ/4)cot θ≥7π²(κ−2)/(16κ)>(43/10)(κ−2)/κ.
Here tan t≥t and π>157/50. Therefore
V_j^4=1+2P/H+(R_j/H)^2 ≥ 1+[A+B(κ−2)]/κ²,
A=[(6/5)(7/8)(157/50)]², B=(12/5)(43/10).
The polynomial A+B(κ−2)−[(4/3)^4−1]κ² is strictly positive on [2,3], by concavity and its exact endpoint values. Hence V_j>4/3.

For each of 40 closed κ-cells [l,r]=[2+i/40,2+(i+1)/40], take
P_min=(43/10)(l−2)/l, L=1/Σ_(n=0)^8 P_min^n/n!,
T=(1117/1000)[99/70+(5/14)(r−2)]−1,
w=1/r,
Ibar=(1/2+w)logUpper(r)−1+w−(23/40)w+(5/6)w²−(7/18)w³+(9/32)w⁴,
T_1=(1117/1000)expUpper(Ibar)−1,
Sbar=T_1+(T−T_1)L, Cbar=(r−2)L/2.
The logUpper is 12 atanh-series terms with geometric remainder; expUpper is degree-10 Taylor plus 2x^11/11! for 0≤x≤1/2. The bounds for sqrt κ and log Gamma are the exact elementary estimates in the pinned extreme mixed proof §4 (Euler gamma>23/40, zeta(2)<5/3, zeta(3)>7/6, zeta(4)<9/8). In particular exp(11/100)<1117/1000 is additionally checked. Since I increases in κ and P_min≤P, the four quantities T,Sbar,Cbar,T_1 are respective upper bounds. T0≥T1, and all cells check 0≤Ibar≤1/2, 0≤T_1≤T, 0≤Sbar<23/25 and
(23/25−Sbar)(4/3)−(1+Sbar)6/25−(1+T)Cbar>0.
Thus (2) is strictly positive for every j≥1 and every real parameter in the strip. This is a finite rational enclosure of continuous ranges, not a sampled-polynomial test.

## 5. Complex-plane completion

The uniform two-residue asymptotics and remainder estimates in §5 of the pinned extreme mixed proof remain valid for every fixed h>0 used here, with (1) replacing the earlier error constant. In particular for z=R^κ exp(iφ), s_0=R exp(iφ/κ), G_h(z) is asymptotic to κ^(-1)exp(s_0)sqrt(s_0/κ) plus the adjacent residue near each negative-axis endpoint, with error o(sqrt(R)exp(Re s_0)) uniform on circles. This follows by the same fixed-angle Hankel deformation and the fractional integral split at u=1, using the D-derivative bound for the remainder on radial segments. The global bound |G_h(z)|≤C sqrt(1+R)exp(Re s_0) also holds.

On the centered node circles R=R_j, the adjacent-to-principal prefactor at the upper endpoint has phase −θ; the exponential ratio has phase −2qR_j=−2jπ+θ/2, so the resulting phase is −θ/2 modulo 2π, with positive cosine. In the boundary layer |π−φ|≤R_j^(−2/3) the phase differs by o(1), and outside it the adjacent ratio is exponentially small. The conjugate lower endpoint gives the same positive real bound. Thus the quotient by the principal term lies in the right half-plane uniformly for large j. By the strict node signs for G_h (already from the bound before convolution), its endpoint arguments are +θ/4 and −θ/4 respectively. The principal term has argument increment 2qR_j+θ=2jπ+θ/2, so the quotient corrects by −θ/2, counting precisely j zeros. The convolution correction is o(sqrt(R_j)exp(Re s_0)) uniformly on these circles: for each fixed u>0 this follows from Re s_0≥pR_j>0 and the global bound, then by dominated convergence against |η| with no atom at zero. Rouché transfers the count to F. Its j strict alternating samples and positive value at zero give exactly j distinct negative roots, exhaust the count, and imply simplicity. Its order 1/κ<1 follows from Stirling; Hadamard genus zero and Pólya–Schur complete the proof.

## Verification and remaining scope

[FoxPhase5.lean](../sims/FoxPhase5.lean), exact blob e434e96f601890071a299a875481751182d30f4e, passes Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, eight named declarations, all standard-only (propext, Classical.choice, Quot.sound). It checks 98 fractional-density integral cells and the summed/tail bound, 40 full-gap cells, phase and scale constants and a uniform amplitude polynomial. The real/complex analytic steps are prose, not claimed end-to-end formalized.

For the unshifted Problem 3.10, all noninteger positive-gap mixed pairs are now handled, and the remaining two-positive gap region is **only small-small a,b<1 outside the [2/3,1]^2 square and prior sufficient subregions**. General positive shifts remain open. No new original-problem count. Independent review requested of the new joint gamma bound, TV integral and phase-corrected global count.
