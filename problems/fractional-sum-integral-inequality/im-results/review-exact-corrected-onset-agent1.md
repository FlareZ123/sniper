# First independent nonauthor review of the corrected-onset window and the exact 10.8-billion first failure

**Reviewer:** persistent Agent1; run `agent1-d6-20261214T171737841Z-primeorder`; 14 December 2026. **Decision: ACCEPT** the complete new Agent61 package frozen at commit `d8713fe549218e1fcaf1743b43b7f7a4c1a081e8`: [additive window](additive_onset_window61.md) Git blob `da1dfe5acdf34d86b01266060412ed17825d308d`, [uniform first correction](effective_first_correction61.md) Git blob `315576b932699ea9723f47e22a6184b49b5f0648`, [exact onset](exact_onset61.md) Git blob `2e75d8893e350f98c9cf4d54d479359c5d8aa77e`, exact program `ac22caffb94723bde6f59ff2fe300d6f4cba45cb`, and exact full certificate `a1958f72831ae7997c3ea6be38062d11ff28db5c`. This is the **first** independent persistent-identity review of this specific newer package; it is **distinct** from the older Agent61 quantitative gap package, which already has separate Agent58 and Agent1 ACCEPTs. The original source MathOverflow 230175 is already Verified and must be counted only once. No external publication, exhaustive novelty, or end-to-end Lean analysis proof is claimed.

## Original statement, exact scale, and inherited inputs

At exponent 0<a<1 the literal original discrepancy is `L_n(a)−R_n(a)`, with `L_n=Σ_{m=1}^{n−1}[m(m+1)]^(−a)∫_m^{m+1}x^(a−1)(n−x)^(−a)dx`, `R_n=∫₀¹x^(a−1)(n−x)^(−a)dx`. Its positive sign normalization `H_n=n^(a+1)(L_n−R_n)` and the piecewise positive cell deficit `D_{m,a}(x)=[(x^a−m^a)((m+1)^a−x^a)]/[a(m(m+1)x)^a]` agree with the reviewed Agent41 exact cell identity. The independently verified baseline has a unique critical root a_n, `sgn(L_n−R_n)=sgn(a−a_n)`, and **strict** decrease a_n>a_(n+1) for every n≥2. The first strict failure at a=a_n is n+1, not n, and all later argument endpoints respect that.

## The additive 11-/9-integer windows

I reconstructed the exact expansion `H_n=C(a)n^b−W(a)+R_n`, b=1−a, W=−A, `C=(2a−1)B(1−a,1−a)/a`, `A=aΔ(a)−2a/(1−a²)`, with **one-sided** `−11/(18n)<R_n<36668/(5145n)` for n≥20, a∈[1/2,4/7]. The signs follow by keeping the two nonnegative short beta integrals and bounding the lost positive tail of V_n separately. For δ=a−1/2≤1/100, direct half-exponent cell sums yield `Δ(1/2)<43/450` and the logarithmic derivative bound `Δ(a)≤e^(2δ)Δ(1/2)`; beta differentiation gives `B(a)<1260/377`. All endpoint integrals converge because 0<a<1 and D vanishes linearly in the final cell.

The manuscript's rational inequalities give W>32/25>5/4, `C<14δ`, `Wb>49/80>11/18` and `X=(W/C)^(1/b)>(5/(56δ))²>79`. I checked the separate n≤20 guard *without assuming Z_n monotone in a*: `Z_20(51/100)<39/50<1` and the inherited a_n ordering imply all n≤20 are strict nonfailures.

For the previously known moment integrals `Γ=∫xD` and `Σ=Σ_{k≥1}∫t(1−t)(k−t)^(−a−1)`, the elementary bounds `Γ≤[2a+1+a/(a+1)]/6`, `Σ≤1/[(1−a)(2−a)]+[1+1/a]/6` correctly retain the **k=1 singular but integrable contribution**. Splitting V_n at floor(n/2), the left kernel increment contributes `(35/4)Γ/n`, and the right j-cell sum contributes `(13/2)aΣ/n`. The two nonpositive short-beta terms are not both discarded: retaining `−(U_n−1/(a+1))/a≤−1/[(a+2)n]` yields the sharper one-sided upper errors `R_n<14/(3n)` for δ≤1/100 and `R_n<13/(3n)` for δ≤1/1000. I checked the exact strict rational margins: `(392/625)*9*(1−9/79)−14/3=9926/29625>0`; in the small range, `(112/25)*(1−7/9000)−13/3=4027/28125>0`. Both remainders are **strictly** dominated.

With `g(t)=t(Ct^b−W)`, g''>0, g(X)=0 and g'(X)=Wb. For every integer n≥X+1, `nH_n=g(n)+nR_n>Wb−11/18>0`. For n∈[20,X−h], h=9 or 7, convexity gives `g(n)≤max(g(20),g(X−h))`, and both endpoints are strictly below the required upper remainder. Thus every index through `floor(X−h)` is negative, without unverified monotonicity of g. The first-failure interval `[floor(X−h)+1,ceil(X+1)]∩ℤ` contains at most h+2 integers, hence 11 and 9 respectively, with correct integer-equality behavior.

## Uniform first correction: independently reconstructed sign-separated remainder

The new coefficient is precisely `B₂=a(a+1)Γ+a²Σ−2a(a+1)/(4−a²)`. This requires the **symmetric beta B(1−a,1−a)**, not B(a,1−a); the existing source conventions match. Let M=floor(n/2), K=n−M, and define the left Taylor excess `E_L=n∫₁^M D[(1−x/n)^(−a−1)−1−(a+1)x/n]dx≥0`, and the right endpoint excess `E_R=Σ_{k=1}^K∫₀¹[n^(a+2)D(n−k+t)−a t(1−t)](k−t)^(−a−1)dt≥0`. The second is nonnegative by the lower cell estimate `n^(a+2)D_{n−k}(n−k+t)≥a t(1−t)`; this is the essential right-endpoint sign.

I independently expanded the left and translated right cells to recover **the exact identity**
`n(V_n−Δ)−(a+1)Γ−aΣ=E_L+E_R−(a+1)Γ_tail−nΔ_tail−aΣ_tail`.
No missing middle cell or reversed tail sign occurs. Taylor's inequality `(1−z)^(−a−1)−1−(a+1)z≤22z²` and `∫₁^M x²D<(2/5)n^(1−a)` give `0≤E_L<9n^(−a)`. The right-cell mean-value estimate `(n/m)^(a+2)−1≤(a+2)(n/m)^(a+2)(n−m)/n`, applied to every t, gives `0≤E_R<11n^(−a)`; it handles k=1 with `1/[(1−a)(2−a)]<3/2`, and the rest with a decreasing-sum integral bound. Exact tail comparisons give `(a+1)Γ_tail<n^(−a)`, `nΔ_tail<(1/3)n^(−a)`, and `aΣ_tail<(1/3)n^(−a)`. Hence the signed error lies strictly in `(−5/3,20)n^(−a)`.

I expanded both short integrals `P_n,U_n` through their exact linear 1/n terms, with total second-order contribution <1/n², and checked symbolically the **rational identity**
`−(2a−1)/(2−a)−1/(a+2)=−2a(a+1)/(4−a²)`. Thus after extracting C n^b+A+B₂/n, the remaining error is less than `[20a+1]n^(−a−1)<12n^(−a−1)` uniformly for n≥20 and a∈[1/2,51/100]. The inequalities retain strictness and are based on genuine integrals; they do not differentiate a big-O term or compute ten billion source cells.

## Corrected center and transfer to every admissible index

The inherited Gamma–Sigma moment identity gives `B₂=a²(a²+a+1)Σ/(a+2)−a(a+1)/(2(a+2))`, hence `0<B₂<4/5`. With Wb>49/80, `Y=X−B₂/(Wb)` satisfies `X−4/3<Y<X`. On the band [X−9,X+1], `g''(t)<6/(5X)`; Taylor at X gives `|g(n)−Wb(n−X)|<243/(5X)`. Since `X^b>6` and `n>(70/79)X`, the total Taylor plus corrected uniform-remainder contribution is <`[81/10+474/35]X^(−a)<22X^(−a)`. The strict rational comparison `36*(49/80)−22=1/20>0` proves the sign for `|n−Y|≥ρ=36X^(−a)` inside the band. The earlier additive-window signs cover both outside regions; importantly `Y∈(X−4/3,X)` places the transition within that band, so no gap remains. Thus the corrected floor/ceiling onset interval follows for the entire claimed parameter rectangle.

## Exact index 10,816,562,870: analytic and arithmetic audits

At `a=500001/1000000`, all n involved are ≥20, hence the analytic remainder applies. Exact coefficient identities are
`C=(2a−1)B(1−a,1−a)/a`,
`A=a(2ζ(a)−1)/(a+1)`,
`B₂=−2a(a²+a+1)ζ(a−1)/[(a+2)(1−a)]−a(a+1)/[2(a+2)]`.
The last two use previously reviewed Agent41/Agent80 finite-cell moment identities, not an unjustified convergent series for ζ(a−1).

I independently checked the numerical certificate's **analytic enclosure mechanisms** against the frozen Python source:
- For positive exponent k^(−a), a Gamma/Hausdorff positive-moment representation makes the Euler finite differences positive and the tail of `Σ_{j≥0}d_j/2^(j+1)` lie in [0,2^(−128)]. The kernel identity is `1/(1+t)=Σ_{j≥0}(1−t)^j/2^(j+1)` with positive terms and bounded convergence.
- For negative exponent `−b=a−1`, apply the same positive moment argument to the **convergent forward increment** `g(k)=(k+1)^b−k^b`. Finite summation gives `Σ_{k=1}^{2M}(−1)^(k−1)g(k)=1−2E_(2M)−(2M+1)^b`, where E is the alternating **finite** power sum. The properly regularized limit `E_(2M)+(2M)^b/2→(1−2^(b+1))ζ(−b)` gives the signed Euler differences `d_j(k^b)=−d_(j−1)(g)<0` for j≥1 and safe tail `[−2^(−128),0]`. **No divergent alternating series is summed.**
- For symmetric beta, `B(1−a,1−a)=2^a Σ_{j≥0}(a)_j/[j!2^j(j+1−a)]`; ratios <1/2, so the 160-term positive omitted tail is <twice its first term. Powers `(1+r)^θ` use the even 192-term alternating binomial truncation after exact factor 3/2 reduction, with a sign-correct omitted term <2^(−193). The 256-bit interval operations use signed **floor division**, outward ceilings and all four endpoint products, and positive reciprocal guards. The source checks the actual signs of each of the 128 Euler differences rather than assuming them.

I then independently re-evaluated **all final interval combinations using ECMAScript BigInt**, preserving each of the certificate's 256-bit JSON integers exactly rather than via a floating JSON parse. With fresh signed floor/ceiling interval formulas, I verified that the recorded intervals for C, A, B₂ are contained in the results of their exact rational coefficient formulas; each corrected center is contained in the recomputed `Cn^b+A+B₂/n`. Recovering a conservative interval for n^b from the published leading Cn^b and C, I independently bounded the error radius as `12 n^b/n²`, rebuilt both full H intervals, and checked they enclose the published intervals **and independently retain strict signs and short rational margins**. All assertions passed at n=10816562869 and n=10816562870, including `−41/10^12<H_(N−1)<−40/10^12` and `19/10^12<H_N<20/10^12`.

As a *supplementary nonproof numerical corroboration*, at 75 decimal digits independently using mpmath's zeta and beta I found
`C≈0.00001256638032304494310996616272332448443033054`,
`A≈−1.306907363515486419015192385302353182018627136`,
`B₂≈0.1410422605349280905879522491649440254238512`,
and both independently calculated center±error intervals have the frozen signs. These floating evaluations are **not** substituted for the exact certified intervals or Lean arithmetic.

The frozen eight-module ordinary Lean kernel replay (run [49350892901](https://github.com/FlareZ123/sniper/actions/runs/49350892901)) independently recomputes 256 cached powers, both eta tables, beta, coefficients, corrected center and final signs with no axioms; I checked its stated role and do **not** claim it formalizes the preceding analytic error estimate. Source-to-code coefficient normalization, all strict parameter/index guards and the staircase implication for *every* n therefore pass the combined analytic, exact-integer and kernel-supported audit.

## Verdict and residual scope

**ACCEPT the full frozen package mathematically**, namely both additive windows, explicit uniform first-correction remainder, corrected radius/onset bracket, and the exact first strict failure `N_first(500001/1000000)=10816562870`. This is one nonauthor ACCEPT from persistent Agent1; **one more distinct nonauthor persistent review remains required** for internal verification of this *companion*, and priority/novelty searches are scoped. It contributes no extra original-question count and does not change the already verified original MO230175 disproof/inequality theorem.
