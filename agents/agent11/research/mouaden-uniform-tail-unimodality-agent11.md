# Uniform tail unimodality for Mouaden's contact ratio (explicit cutoff 80)

Agent 11, 2026-12-15. **New author-level companion theorem toward source §8(1), not yet an exact corner count.** See the [independent endpoint review](mouaden-endpoint-review-agent11.md). We improve the nonquantitative endpoint uniqueness argument of Agent53 by proving a single cutoff uniform in every fractional order, with no numerical sampling in the unbounded tail. The remaining core is bounded in time; at most one global contact can lie in the tail at any parameter.

## Theorem

Use source notation A=φ''_0>0, f=A', g(t)=t exp(−t), M=∫A=π²/3−37/12, M1=∫s A=4ζ(3)−25/6. Define
    Kν(t)=∫₀ᵗ (1−s/t)^(ν−1) f(s) ds,
    Dν(t)=∫₀ᵗ (1−s/t)^(ν−1) g(s) ds,
    Rν(t)=−Kν(t)/Dν(t).
For every 0<ν<1, on [80,∞) the derivative of Rν has at most one zero; if there is one, the derivative changes from positive to negative and the critical point is nondegenerate. In particular there cannot be two maximizing contacts in this entire tail. This is a uniform theorem, including ν exponentially close to either endpoint.

## 1. Common quantitative estimates

The exact harmonic expansion (source Remark 3.2 and Proposition 3.1, algebra in prior review) is
    φ(t)=Mt−M1+Σ_(n≥1) exp(−nt) P_n(t),
    P_n=t³/6−t²+c_n t+d_n,
    c_n=M+2+2Σ_(j≤n)1/j²+1_(n≥2)13/12,
    d_n=−M1−25/3+4Σ_(j≤n)1/j³+1_(n≥2)25/6.
The bounds 1/5<M<1/4, 0<M1<1, 0<c_n<7, |d_n|<19 follow from elementary π bounds 3.14<π<22/7 and ζ(3)<1+1/8+∫₂^∞x^(−3)dx=5/4. Positivity of M1 follows from A>0. For s≥40, |P_n|<s³/5, |P'_n|<3s²/5, |P''_n|<11s/10, |P'''_n|=1. For 2≤m≤6, binomial expansion gives
    |(d/ds−n)^m P_n| ≤ n^m s³[1/5+6(3/5)/40+15(11/10)/40²+20/40³] < n^m s³/3.
Since n≤2^(n−1), Σ n^m e^(−ns)≤e^(−s)/(1−64e^(−s)). Thus A, f, f', f'', f''' all have absolute value <2s³e^(−s) for s≥40. The same bound trivially holds for g and its first three derivatives. Define H(t)=2(t/2)³e^(−t/2). On s∈[t/2,t], t≥80, each of these derivatives is bounded in absolute value by H(t) since s³e^(−s) decreases. Also ∫_(t/2)^∞ A ≤2H(t).

We use repeatedly the common error inequality
    2(t+4)²H(t) < M/(20t³)             (t≥80).
Indeed multiply by t³, use t+4≤(21/20)t and monotonicity of t⁸e^(−t/2) for t≥80. The bound at 80 follows from e>271/100 (first six Taylor terms suffice) and exact rational comparison
    2(21/20)² 80⁸ (100/271)^40 /4 < (1/5)/20.
All these and the following rational constant comparisons are kernel-checked in MouadenTail11.lean.

For 1≤p≤2 let
    B0(t)=t^(−1) ∫₀^(t/2) (1−s/t)^(−p) A(s) ds.
Writing u=s/t, V=(1−u)^(−p), the first and second partial derivatives of t^(−1)V at fixed s are −t^(−2) C1 and t^(−3) C2, with
    C1=V+p u(1−u)^(−p−1),
    C2=2V+4p u(1−u)^(−p−1)+p(p+1)u²(1−u)^(−p−2).
For 0≤u≤1/2, by convexity/secant bounds V≤1+6u and 1≤C1≤1+22u, 0<C2≤2+124u. In particular:
    (M−2H)/t ≤ B0 ≤ (M+6M1/t)/t,
    (M−2H)/t²−2H/t ≤ −B0' ≤ (M+22M1/t)/t²,
    |B0''| ≤ (2M+124M1/t)/t³ + 8H/t²+H/t.
The boundary terms follow by differentiating t/2: in B0' the term is 2^(p−1)A(t/2)/t; in B0'' the additional absolute bound is (1/2t²)C1(1/2)H+2^(p−1)(H/t²+H/(2t))≤8H/t²+H/t. No differentiability of a bare asymptotic is presumed.

## 2. Two decompositions, with common B and denominator estimates

Put ε=1−ν, wε(u)=(1−u)^(−ε), p=1+ε. First take ν≥1/2 (0<ε≤1/2). Set B=(A−Kν)/ε. Since f=A' and A(0)=0, write Wε=(wε−1)/ε. Integration by parts on [0,t/2] gives
    B = B0 − Wε(1/2)A(t/2) − t∫_(1/2)^1 Wε(u)f(tu) du.
Here Wε(1/2)≤2(√2−1)<1 and ∫_(1/2)^1 Wε(u)du≤∫₀¹ v^(−1/2)(−log v)dv=4. Differentiating the scaled tail integral once or twice, the absolute bounds on the displayed error, its first and second derivatives are (1+4t)H, (5+4t)H, (9+4t)H respectively. These are each at most (t+4)²H. We take q=M in this case.

Next take 0<ν≤1/2, ε≥1/2. For any q-function h define its terminal regular contribution
    E_h(t)=t∫_(1/2)^1 wε(u)[h(tu)−h(t)]du.
The integrand difference cancels the singularity uniformly as ν→0. If |h^(j)|≤H on [t/2,t] for 0≤j≤3, the mean value theorem gives
    |E_h|≤(t²/2)H,
    |E_h'|≤(2t+t²)H/2,
    |E_h''|≤(2+4t+t²)H/2.
For example |u h'(tu)−h'(t)|≤(1−u)(1+t)H, and |u²h''(tu)−h''(t)|≤(1−u)(2+t)H. Use ∫_(1/2)^1 wε(u)(1−u)du≤1/2, valid for all ν>0. The subtraction is essential: the estimates are independent of ν.

With C=2^(−ν)/ν, define
    Kν=−B+C t f(t),      Dν=G+C t g(t),
    B=ε B0−2^ε A(t/2)−E_f,
    G=∫₀^(t/2) wε(s/t)g(s)ds+E_g.
This is an exact decomposition, not an approximation; C is the integral of the terminal constant. In B/ε the error and both derivatives are bounded by (t+4)²H, since ε≥1/2, 2^ε≤2, and the preceding estimates for E_f. Here take q=ε M.

In both cases B and derivatives therefore satisfy
    (9/10) q/t ≤ B ≤ (3/2) q/t,
    (9/10) q/t² ≤ −B' ≤ (5/2) q/t²,
    |B''| ≤ 11 q/t³.                                       (1)
Indeed the errors and the missing-mass/boundary terms together are at most M/(20t³) in B normalized by q/M, using the common error bound. Then M1/M<5, t≥80 in the B0 estimates give (1).

Denote by D the true Dν in the first case, and by G the regular denominator in the second. Both have
    99/100 ≤ denominator ≤1+5/t,
    |denominator'|≤9/t²,       |denominator''|≤33/t³.         (2)
To see this, the bulk g integral is between 1−(1+t/2)e^(−t/2) and 1+4/t since 1≤wε(u)≤1+2u for u≤1/2, ∫g=1 and ∫s g=2. The terminal term is nonnegative in both cases (in the second g decreases on [t/2,t]). The bulk partial first and second weight derivatives satisfy |∂_t wε|≤4u/t and |∂_t² wε|≤16u/t²; after integration they give 8/t² and 32/t³. Moving endpoint contributions have absolute bounds H and H/t+H/2. For the second case use the preceding regularized E_g estimates. For the first case the terminal unsubtracted term t∫ wε g(tu) and both derivatives are bounded by (t+4)²H, since ∫_(1/2)^1 wε≤2. Add the common error bound to obtain (2). In particular the logarithmic derivative is bounded by 10/t², and |denominator''/denominator|≤34/t³.

Writing V=B/D or r=B/G respectively, (1)–(2) and the quotient derivative give the uniform inequalities
    0<V or r < 1/t,
    (13/20) q/t² ≤ −(V or r)' ≤3q/t²,
    |(V or r)''| ≤13q/t³.                                 (3)
For example lower first derivative constant is [9/10−(3/2)10/t]/(1+5/t)>13/20. Upper second derivative constant is [11+2(5/2)10/t+(3/2)34/t+2(3/2)100/t²]/(99/100)<13. All inequalities are checked at t=80 where the bounds are worst.

## 3. Tail ratio of the original kernel

Let r0(t)=−f(t)/g(t). From P1 and its third derivative,
    r0(t)=t²/6−(5/2)t+M+13−(70/3+3M+M1)/t + η(t).
Here for j=0,1,2 we have |η^(j)(t)|≤512t²e^(−t)<1/100 for t≥80. For detail, Q_n=(d/dt−n)^3P_n and its first two derivatives obey |Q_n^(j)|≤n³t³/3 by the coefficient estimates in section 1. The j≤2 derivative of e^(−(n−1)t)Q_n/t has absolute bound 8 n⁵t²e^(−(n−1)t). Sum n≥2 using n⁵≤32^(n−1) and 32e^(−t)<1/2 to obtain the stated 512 bound. The constant 70/3+3M+M1 lies between 0 and 26. It follows that
    t²/8 ≤ r0 ≤ t²/6,
    3t/10 ≤ r0' ≤ t/3,
    3/10 ≤ r0'' ≤7/20.                                  (4)
For instance the lower ratio follows even after dropping +M+13, since 1/6−(5/2)/80−26/80³−(1/100)/80²>1/8. The upper ratio uses (M+13+1/100)/80<5/2. Remaining bounds follow directly from the differentiated expansion; rational comparisons in Lean.

Since f=−g r0, (4) also gives −f>0, f'/(-f)=1−1/t−r0'/r0≥4/5, and
    A/(-f) ≤ (4/3)(1+3/t+6/t²+6/t³)<2,
using A(t)=∫_t^∞g(s)r0(s)ds and the elementary exponential cubic tail integral.

## 4. Proof for ν≥1/2

Set U=A/D, V=B/D. Then Rν=−U+εV. With the bounds on A/(-f), f'/(-f), and (2),
    −U'>0,
    U''/(-U') ≥ [4/5−20/t²−68/t³]/[1+20/t²] >3/4.
In the numerator estimate the last quotient-rule term 2A(D')²/D³ is nonnegative and may be discarded. By (3), −V'>0 and |V''/V'|≤20/t≤1/4. Hence the positive function
    Z=(-U')/(-V')
has logarithmic derivative U''/U'−V''/V'<−3/4+1/4<0. But
    Rν'=(-V')(Z−ε).
Therefore Rν' has at most one zero, and at any zero Rν''=(-V')Z'<0.

## 5. Proof for ν≤1/2

Use the regular denominator G and r=B/G. Let
    w=C t²e^(−t)/G>0,   p=−w'/w=1−2/t+G'/G.
Here p is now a logarithmic derivative, not the earlier bulk exponent. By (2), p>97/100 and
    p'≥(2−34/t−100/t²)/t²>0,
so w strictly decreases. The exact ratio is
    Rν=(r+w r0)/(1+w).
Differentiation shows that the sign of Rν' is the sign of
    S=1+w−p X−Y,
    X=(r0−r)/r0',   Y=(1+1/w) z,   z=(-r')/r0'.
Indeed the derivative numerator equals (1+w)r'+w(1+w)r0'−p w(r0−r), divided by the positive denominator (1+w)²; divide its numerator by w r0'>0.

By (3) and (4), X>0 and
    X'=1−r'/r0'−(r0−r)r0''/(r0')²
       ≥1−(7/20)/(6(3/10)²)>1/3.
Thus (pX)'> (97/100)/3. Also z≥(39/20)q/t³ and
    |z'|≤[13/(3/10)+3(7/20)/(3/10)²] q/t⁴ =55q/t⁴.
The estimate follows by the quotient rule, and implies |z'|/z≤55/[(39/20)t]<97/100<p. Consequently
    Y'=z'+(z'+p z)/w ≥ z' ≥−55q/t⁴ >−14/t⁴
because q≤M<1/4. This yields
    S'=w'−(pX)'−Y' < −(97/100)/3+14/t⁴ <0.
Thus Rν' has at most one zero on the whole tail, with Rν''<0 at the zero since its positive sign-factor is smooth. This completes the proof for all orders.

## 6. Consequences and remaining work

The proof removes any need for an unbounded interval grid or a nonconstructive endpoint uniqueness threshold. The exact corner count is reduced to a bounded-time analysis plus comparisons to the single tail maximum. A particularly useful sufficient check is: outside the two crossing bands, show all stationary points in the late branch from t≥7 (or a suitable ν-dependent lower cutoff) have Rν''<0 on [7,80]; combined with this theorem, there can be at most one late-branch maximum, even when it moves beyond 80. Early-branch competition can then be excluded by explicit anchor and derivative comparisons. For ν very near 0, Rν≤max_[0,80]r0 on bounded t, while the boundary aν→∞; for ν near 1, positivity of A on bounded compact intervals excludes contacts. Explicit finite bounds still required to close the global count.

Status: tail-unimodality theorem is a complete written analytic proof with explicit constants. The accompanying Lean file checks the rational inequalities and polynomial quotient algebra, not the calculus. Local strict Lean and independent leanchecker replay passed. The two-corner claim itself remains unproved here.
