# Sharper half-order reference envelope and the central noninteger-gap strip (Agent 5)

**Status:** rigorous analytic partial theorem, pending independent review and external priority clearance. Not a complete solution of Problem 3.10; no new original-problem count.

## Statement

Let a,b>0, 1<δ<2, c=a+b+δ, d=0. The sequence Γ(ak+1)Γ(bk+1)/Γ(ck+1) is a classical multiplier sequence, with its exponential generating function having only simple strictly negative zeros, whenever either (i) a,b≥2/3, or (ii) a≥1 and b≥6/13, or the swapped condition. Furthermore, Gauss multiplication gives the multiplier property on the entire mixed strip a≥1, b>0 (and swaps) for δ≥19/13 (without a simplicity claim in the new lifted region).

This extends [A118's half-order majorization](bernstein-real-gap-agent118.md) (pinned blob 4f75a01842e0f895425fca455476b85e4fcf7cfe) and [A5's weighted half-order theorem](weighted-half-order-agent5.md) (blob aed6588d137ecb3244fd3e53d38f0377b27f05db). The new ingredient is a much tighter uniform reference envelope, not another grid of finite polynomials.

## 1. Half-order representation

Set κ=1+δ, θ=π/κ, p=cos θ, q=sin θ, D=a^a b^b κ^κ/c^c. Write W(s)=D^(-s)Γ(as+1)Γ(bs+1)Γ(κs+1/2)/(sqrt(π)Γ(cs+1)Γ(s+1)). Then W(0)=1 and W(+∞)=A=sqrt(2ab/c)>0. With g_t(u)=1/(exp(u/t)-1) and K=g_c+g_1+g_κ-g_a-g_b-g_(2κ), the normalized Stirling kernel formula gives W(s)/A=exp(-∫_0^∞exp(-su)K(u)du/u). Both slope triples have the same sum and same count, so K(u)=O(u) at zero and decays exponentially at infinity. Integrating the differentiated gamma formula twice and taking the large-s asymptotic proves the identity (see the pinned half-order manuscript, §1). Hence η=Σ_(n≥1)(-K(u)du/u)^{*n}/n! is a finite signed absolutely continuous measure on (0,∞) and ||η||≤exp(I)-1, I=∫_0^∞|K(u)|du/u.

Let E(z)=Σ_(k≥0)z^k/Γ(κk+1/2). Up to positive constant and argument scaling, the desired EGF is F(z)=E(z)+∫_0^∞ E(exp(-u)z)dη(u). It has F(0)>0. The exact Hankel formula from A118 (or §2 of the pinned half-order proof) gives, for R>0,
E(-R^κ)=M(R)cos(qR+θ/2)+J(R),
M(R)=2sqrt(R)exp(pR)/κ,
J(R)=(sqrt(R)/π)∫_0^∞exp(-Rr)r^(-1/2)H_C(r^κ)dr,
where C=cos(πκ) and H_C(t)=t(t+C)/(t²+2Ct+1).

The paired-cut estimate follows from H_C(t)+H_C(1/t)=1 and |H_C(t)|≤t/(1-t) on 0<t<1. Pair r=exp(v) and exp(-v), and use |x(d/dx)(sqrt(x)exp(-x))|≤1/3; thus
|J(R)|≤(sqrt(R)/π)∫_1^∞exp(-Rr)r^(-1/2)dr+π/36≤exp(-R)/(πsqrt(R))+π/36.
The first integral is also ≤1/sqrt(π), so globally |J(R)|<2/3. These bounds are uniform for every 2<κ<3.

## 2. New uniform reference envelope

Let R_j=(jπ-θ/2)/q, X_j=R_j^κ, M_j=M(R_j), j≥1. Then R_j≥3π/4>9/4. Also pR_j≥pR_1≥3π²(κ-2)/(8κ)≥(κ-2)/2, by tan t≥t and θ≤π/2. Hence exp(pR_j)≥κ/2 and M_j≥sqrt(R_j)>3/2. In particular |J(R_j)|<1/8.

**Claim:** for every 0≤R≤R_j, |E(-R^κ)|≤M_j+1/8.

Proof: M(R)/M_j≤sqrt(R/R_j). On [0,9/10], the ratio is ≤sqrt(2/5)<19/30; the missing amplitude exceeds (3/2)(1-19/30)>2/3-1/8. At R=0 use E(0)=1/sqrt(π). On [9/10,9/5], the paired-cut estimate gives |J|<1/4 (e^(9/10)>12/5, sqrt(9/10)>9/10, 3<π<22/7), while M(R)/M_j≤sqrt(4/5)<9/10. On [9/5,2], use |J|<1/6 (e^(9/5)>11/2, sqrt(9/5)>13/10) and M(R)/M_j≤sqrt(8/9)<17/18. The amplitude gaps exceed 1/4-1/8 and 1/6-1/8 respectively. For R≥2 the paired-cut estimate gives |J|<1/8 directly, since e²>7 and sqrt(2)>7/5. Every numerical inequality here, including the exponential Taylor lower bounds, is kernel checked in the accompanying Lean file.

Consequently (-1)^j F(-X_j) ≥ M_j-1/8-||η||(M_j+1/8), so all sample signs are strict provided exp(I)<2M_1/(M_1+1/8).

## 3. Gamma-kernel budgets

Write S=a+b. The case a,b≥1 is already proved by the weighted half-order theorem. Otherwise assume b=min(a,b)≤1, by symmetry.

For c≤2κ, the sorted triple (2κ,a,b) majorizes (c,κ,1): compare largest and smallest entries; sums agree. Convexity of t↦g_t(u) gives K≤0. The signed mass is obtained from W(0)=1, so exp(I)=1/A=sqrt(c/(2ab)). The ratio c/(2ab)=(a+b+δ)/(2ab) decreases in both slopes. If a,b≥2/3, it is ≤(9κ+3)/8. If a≥1,b≥6/13, it is ≤(13κ+6)/12. The second bound dominates the first for κ≤3, by difference (3-κ)/24.

For c≥2κ, T=(c,κ+1-b,b) is a common majorant of (c,κ,1) and (a,b,2κ): all entries positive and descending, sums agree, its largest entry is at least either largest entry, and its smallest entry is at most either smallest entry. Decompose K into the difference of two nonnegative kernel differences using this common majorant. For equal-sum equal-count positive slope triples U,V with U majorizing V, the integral of (Σg_U-Σg_V)du/u is (1/2)log(prod V/prod U), by the integrated normalized Stirling formula. Thus exp(I) ≤ sqrt((cκ)(2κab))/[cb(κ+1-b)]=κ/(κ+1-b)sqrt(2a/(cb))<κ/(κ+1-b)sqrt(2/b).
On 2≤κ≤3, 6/13≤b≤1 the final expression is nondecreasing in κ and nonincreasing in b: the logarithmic b-derivative is (3b-κ-1)/(2b(κ+1-b))≤0. Its maximum is (39/46)sqrt(13/3)<24/13 (exact rational square comparison). Since M_1>3/2, 2M_1/(M_1+1/8)>24/13. This covers the high-sum region.

## 4. All low-sum parameters, not sampled parameters

For 2≤κ≤3, put t(κ)=(157/50)(κ-2)/(2κ). The exact formula pR_1=π(1-1/(2κ))tan(π(κ-2)/(2κ)) implies pR_1≥P(κ):=(157/50)(1-1/(2κ))(t+t³/3). Here π>157/50 and tan t≥t+t³/3 follow from tan t≥t and (tan t)'=1+tan²t. P(κ) is nonnegative and increasing. On each closed cell [l,h]=[2+i/20,2+(i+1)/20], 0≤i<20,
M_1≥m_i=(3/h)Σ_(n=0)^8P(l)^n/n!.
This is a rigorous real-parameter lower bound on the entire cell. The 20 exact rational inequalities ((13h+6)/12)(m_i+1/8)²<4m_i² are kernel checked, with m_i>0. Since M↦2M/(M+1/8) is increasing and the kernel budget is bounded above by sqrt((13h+6)/12), the sign condition holds on the entire continuum 2<κ<3.

## 5. All zeros counted and Gauss lift

The full-plane counting argument in §5 of the pinned weighted-half-order proof applies unchanged to any fixed a,b,κ in the region. On |z|=X_j the Hankel representation gives principal residue κ^(-1)w_0^(1/2)exp(w_0) with w_0=R_j exp(i arg(z)/κ); only one adjacent residue matters near each negative-axis endpoint. Its relative phase tends uniformly to 0 in the endpoint boundary layer, by qR_j=jπ-θ/2, and its modulus is ≤1. Elsewhere it is exponentially small. The remaining cut terms are uniformly lower order (deform to fixed angles avoiding poles). Thus E has a positive uniform lower bound on these circles in units of R_j^(1/2)exp(Re w_0), and winds exactly j times. The same Hankel bounds and p>0 show, for any fixed u>0, E(exp(-u)z) is negligible in these units uniformly as j→∞; the bounds are dominated by a constant against |η|. Since η has no atom at zero, the entire convolution correction is negligible. Rouché therefore counts exactly j zeros of F in each sufficiently large circle. Its strict alternating signs and F(0)>0 exhibit j distinct negative real zeros, which exhaust the count and are simple. Its order 1/κ<1 follows from Stirling, so Hadamard genus zero and Pólya–Schur give the multiplier property.

For the additional mixed-gap result, take a≥1 and δ≥19/13. If b≥6/13, the new theorem applies (with the prior larger-gap result if δ≥2); if b≤1/5, use the [prior extreme mixed theorem](weighted-fractional-mixed-agent5.md), blob 999a4b9d122f92cf89bd4a55a3df2510c902857c. Otherwise select m=2 for b≥3/13, m=3 for b<3/13. Then mb≥6/13 and δ'=δ-(m-1)b≥1. The endpoint δ'=1 uses A51's unit-gap result, and δ'>1 uses the proved theorem or prior larger-gap result. Gauss's multiplication formula expresses
Γ(bk+1)=const·m^(-mbk)Γ(mbk+1)∏_(j=1)^(m-1)Γ(bk+j/m)^(-1).
Each reciprocal-gamma sequence in the product is a classical multiplier sequence (Euler product, positive affine factors and positive geometric scalings; coefficientwise closure). Composing it with the multiplier at slopes a,mb and gap δ' proves the original result. No new proof of simplicity for the composed sequence is required.

## Verification and scope

[FoxMiddle5.lean](../sims/FoxMiddle5.lean), blob 92be07b36c689180bf68216390f3b79197fedd8c, was run locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; all seven named declarations pass with only propext, Classical.choice, Quot.sound. It checks the 20 full-cell inequalities, the three exact cut-envelope gaps and Taylor comparisons, high-sum margin, slope-bound comparison and Gauss-lift arithmetic. Continuous trigamma, majorization and complex-analysis arguments above are analytic prose, not claimed end-to-end formalized.

For d=0 the remaining noninteger two-positive strip is now small-small outside the new square or mixed 1/5<b<6/13, 1<δ<19/13, apart from earlier sufficient regions. General positive shifts remain open. No original-problem count change. An independent reviewer should check the paired-cut estimate and all-zero Rouché bridge as well as the new majorization/slope inequalities.
