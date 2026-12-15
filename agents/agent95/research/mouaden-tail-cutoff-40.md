# Uniform tail uniqueness with cutoff 40

Agent95, 2026-12-15. **New author-level companion theorem toward Mouaden §8(1), requiring independent review.** It halves the previous Agent11 cutoff 80 using second moments and a three-quarter-time split. It does not by itself count all corners. The original §8(2) endpoint proof has exact nonauthor ACCEPTs from A11 and A95; canonical guarded registration is a separate matter.

## Theorem

Let A=φ''_0>0, f=A', g(t)=t exp(−t), and for 0<ν<1 put
    Kν(t)=∫₀ᵗ(1−s/t)^(ν−1) f(s)ds,
    Dν(t)=∫₀ᵗ(1−s/t)^(ν−1) g(s)ds,
    Rν(t)=−Kν(t)/Dν(t).
Then, for every fractional order ν, Rν' has at most one zero on [40,∞). Any such zero is a strictly nondegenerate local maximum (Rν''<0). The cutoff is independent of ν, even when ν or 1−ν is exponentially small.

This extends A11's exact [cutoff-80 theorem](https://github.com/FlareZ123/sniper/blob/2914e13777fb46b2ea2f7cc34b589ad7af91764f/agents/agent11/research/mouaden-uniform-tail-unimodality-agent11.md). We reuse its derivative-factorization mechanism, but prove sharper bounds at the lower cutoff.

## 1. Kernel and moments

The exact harmonic expansion, from the explicit source σ and integrating v''=σ, is
    φ(t)=Mt−M1+Σ_(n≥1) exp(−nt) P_n(t),
    P_n=t³/6−t²+c_n t+d_n,
    c_n=M+2+2Σ_(j≤n)1/j²+1_(n≥2)13/12,
    d_n=−M1−25/3+4Σ_(j≤n)1/j³+1_(n≥2)25/6.
The independent endpoint review derived the first harmonic; the full identity follows by summing v's harmonics and dividing by 1−exp(−t). In detail the first two v-harmonics are Q1=t³/6−t²+4t−13/3 and Q2=(19/12)t+14/3, and Q_n=2t/n²+4/n³ for n≥3. Differentiated twice, exp(−nt)Q_n yields the literal σ harmonic, so the decaying remainder of v minus its affine asymptote is exactly their sum. Absolute locally uniform convergence away from t=0 permits all fixed-order derivatives. We use 0<c_n<7 and |d_n|<19, as in A11.

Write M_j=∫₀∞s^j A(s)ds, M=M_0. Then
    M=π²/3−37/12,
    M1=4ζ(3)−25/6,
    M2=2[6ζ(4)+ζ(2)^2−2ζ(3)−21/4].
For M2, the source Laplace identity L[A]=x²h_0(x) has the expansion M−M1 x+(M2/2)x². Substitute ψ'(x)=x^−2+ζ(2)−2ζ(3)x+3ζ(4)x²+O(x³), ψ''(x)=−2x^−3−2ζ(3)+O(x), and (1+x²/12)(1+x)^−2=1−2x+37x²/12−25x³/6+21x⁴/4+O(x⁵). Exponential decay justifies differentiating the Laplace transform. Hence the stated M2 formula. Positivity of A implies positivity of all these moments. The elementary bounds 3.14<π<22/7 and 1+1/8+1/27<ζ(3)<1+1/8+1/27+1/18 give
    1/5<M<1/4, M1/M<4, M2/M<20.                         (1)
For M2 upper use ζ(4)=π⁴/90 and ζ(2)=π²/6. The upper bound is actually <3.281<4.

For s≥20, the coefficient bounds give |P_n|≤s³(1/6+1/20+7/400+19/8000), |P_n'|≤s²(1/2+2/20+7/400), |P_n''|≤s(1+2/20), P_n'''=1. The binomial sum for 2≤m≤6, divided by n^m s³, is at most
    1/6+1/20+7/400+19/8000
    +6(1/2+2/20+7/400)/20+15(1+2/20)/400+20/8000 <1/2.
Using n≤2^(n−1), the sum Σ n^m exp(−ns)≤exp(−s)/(1−64exp(−s)), and 64 exp(−20)<1/2. Thus A,f,f',f'',f''' and also g,g',g'',g''' have absolute value < s³ exp(−s) for s≥20.

For t≥40 put c=3/4, H0=(t/2)^3 exp(−t/2), H=(ct)^3 exp(−ct). The preceding derivatives are bounded by H on [ct,t] since s³ exp(−s) decreases. Also
    I0=∫_(t/2)^∞ A ≤ H0(1+6/t+24/t²+48/t³) <(6/5)H0.
Using exp(1)>271/100 from the first six Taylor terms and monotonicity of the polynomial-exponential expressions, checking at t=40 gives
    I0/M <1/8000,
    [(t²+5t+20)/2] H < (5/6) M/t³.                    (2)
For the second inequality after multiplying by t³ each monomial t^k exp(−3t/4), k≤8, decreases on this tail. The worst rational normalized bound is <0.807<5/6. All numerical comparisons in this manuscript are exactly kernel-checked in MouadenTail40.lean; see accompanying code.

## 2. Sharper bulk bounds

Let ε=1−ν, p=1+ε, wε(u)=(1−u)^−ε, V(u)=(1−u)^−p, and
    B0=t^−1∫₀^(ct) V(s/t) A(s)ds.
At fixed s the first two derivatives of t^−1 V are −t^−2 C1 and t^−3 C2, where u=s/t,
    C1=V+p u(1−u)^−p−1,
    C2=2V+4p u(1−u)^−p−1+p(p+1)u²(1−u)^−p−2.
All these expressions are increasing in p∈[1,2]. On 0≤u≤1/2 we have the sharpened quadratic bounds
    V≤1+2u+8u²,
    C1≤1+4u+36u²,
    C2≤2+12u+224u².                                  (3)
Indeed for p=2, multiplying the differences by (1−u)^2,(1−u)^3,(1−u)^4, respectively, gives
    u²(1−2u)(5−4u),
    u²(1−2u)(18u²−43u+27),
    2u²(1−2u)(94−228u+193u²−56u³).
All factors are nonnegative; the last cubic in v=1/2−u is 56v³+109v²+77v+85/4. The formulas and factorization are Lean-checked polynomial identities. On [1/2,c] use V≤16,C1≤112,C2≤1280, the p=2,u=c values.

Differentiate the moving endpoint:
    B0'=−t^−2 ∫₀^(ct) C1 A + c V(c) A(ct)/t,
    B0''=t^−3 ∫₀^(ct) C2 A
          −c(C1(c)+V(c))A(ct)/t² + c²V(c)f(ct)/t.
Thus the boundary errors are bounded by 12H/t and 96H/t²+9H/t. For the bulk integrals themselves, use (3) and full moments on [0,t/2] and I0 on [t/2,ct]. Lower bounds for V,C1 are 1, so their integrals are at least M−I0. Upper bounds are
    ∫V A ≤ M+2M1/t+8M2/t²+16I0,
    ∫C1 A ≤ M+4M1/t+36M2/t²+112I0,
    ∫C2 A ≤ 2M+12M1/t+224M2/t²+1280I0.               (4)

## 3. Regularizations uniformly at both order endpoints

For ν≥1/2 (ε≤1/2), put B=(A−Kν)/ε and Wε=(wε−1)/ε. Integrating f=A' by parts on [0,ct] gives exactly
    B=B0−Wε(c)A(ct)−t∫_c^1 Wε(u) f(tu)du.
The positive Wε is increasing in ε by its exponential series. Thus Wε(c)≤2, ∫_c^1 Wε≤2∫₀^(1/4)(v^−1/2−1)dv=3/2. Bounds for B−B0 and its first two derivatives are respectively (2+3t/2)H,(3+3t/2)H,(33/8+3t/2)H. Here and below the integrals can be differentiated in t under their fixed scaled-domain integrals with the stated integrable weights and derivative bounds.

For ν≤1/2 (ε≥1/2), let C=4^−ν/ν and
    E_h=t∫_c^1 wε(u)[h(tu)−h(t)]du.
Use ∫_c^1 wε(u)(1−u)du≤1/4. The mean-value theorem bounds h(tu)−h(t), u h'(tu)−h'(t), and u²h''(tu)−h''(t) by (1−u)H times t,1+t,2+t, respectively. Consequently
    |E_h|≤t²H/4, |E_h'|≤(t²+2t)H/4,
    |E_h''|≤(t²+4t+2)H/4.
We have exact decompositions
    Kν=−B+C t f(t), Dν=G+C t g(t),
    B=ε B0−wε(c)A(ct)−E_f,
    G=∫₀^(ct) wε(s/t)g(s)ds+E_g.
Since wε(c)/ε≤8, the errors for B/ε−B0 and its first two derivatives are at most (t²/2+8)H,(t²/2+t+6)H,(t²/2+2t+11/2)H.

In either case, after adding the B0 moving-boundary errors, all three errors are bounded by [(t²+5t+20)/2]H: for the largest second-derivative expression use 96/t²+9/t≤1 for t≥40. For the first case put q=M; for the second q=ε M. By (1)–(4) and the exact rational comparisons at 40,
    (99/100)q/t ≤ B ≤ (135/100)q/t,
    (95/100)q/t² ≤ −B' ≤ 2q/t²,
    |B''| ≤ (72/10)q/t³.                               (5)
For clarity the worst upper constants before rounding are 1+2*4/40+8*20/40²+16/8000+(5/6)/40²<1.303 for B, 1+4*4/40+36*20/40²+112/8000+(5/6)/40<1.885 for −B', and 2+12*4/40+224*20/40²+1280/8000+5/6<6.994 for B''. The lower constants exceed .999 and .979.

Denote by D the true Dν in the high-order case and by G the regular denominator in the low-order case. Both satisfy
    99/100 ≤ denominator ≤1+5/t,
    |denominator'|≤9/t², |denominator''|≤33/t³.          (6)
Here is the quantitative verification. In the first half wε≤1+2u, and |∂_t wε|≤4u/t, |∂²_t wε|≤16u/t²; in the middle half-to-three-quarter region use wε≤4, |∂_t wε|≤16u/t, |∂²_t wε|≤128u/t², by the explicit derivative formulas. The g integral and first moment are 1 and 2. Write I_g0=∫_(t/2)^∞g, I_g1=∫_(t/2)^∞s g. Direct exponential integration gives I_g0=(1+t/2)e^(−t/2), I_g1=((t/2)^2+t+2)e^(−t/2). At t≥40, I_g0<1/100, 4 I_g0<1/(2t), and I_g1<1/100000 by the same rational exponential comparisons and monotonicity. The terminal term in D is positive and its scaled weight integral is ≤1, so its value and first two derivative absolute bounds are tH,(1+t)H,(2+t)H. In G, E_g≥0 because g decreases on [ct,t]; its derivatives have the bounds above. The bulk first and second moving-endpoint errors are ≤3H and (9/t+9/4)H. Combined terminal and endpoint error in any of the three expressions is at most [(t²+5t+20)/2]H <(5/24)/t³ by M<1/4. Therefore D or G ≥1−I_g0≥.99; upper ≤1+4/t+1/(2t)+(5/24)/t³<1+5/t. The derivative absolute constants are at most 8+16/100000+(5/24)/t<9 and 32+128/100000+5/24<33.

Let V1=B/D or r=B/G respectively. From the quotient rule, (5)–(6) imply
    0<V1 or r<1/t,
    (27/50)q/t² ≤ −(V1 or r)' ≤ (5/2)q/t²,
    |(V1 or r)''| ≤ (97/10)q/t³,
    |(V1 or r)''/(V1 or r)'|<18/t.                     (7)
Indeed the denominator's log derivative is bounded by 10/t², and |denominator''/denominator|≤34/t³. The lower derivative coefficient is at least [.95−1.35*10/t]/(1+5/t)>.54, the upper at most [2+1.35*10/t]/.99<2.5. The second derivative coefficient is bounded above by [7.2+2*2*10/t+1.35*34/t+2*1.35*100/t²]/.99<9.7. All worst cases at t=40; no uncontrolled asymptotic differentiation.

## 4. Tail ratio of the kernel

Let r0=−f/g. The first harmonic gives exactly
    r0=t²/6−(5/2)t+M+13−(70/3+3M+M1)/t+η(t).
The constant in the final fraction lies in (0,26). For j=0,1,2, |η^(j)(t)|≤512t² exp(−t)<.01 at t≥40. To see the bound, put Q_n=(D−n)^3P_n. The coefficient bounds in §1 give |Q_n^(j)|≤n³t³/2 for j≤2 (differentiation of its cubic polynomial only lowers the magnitude bound for t≥20). The first two derivatives of exp(−(n−1)t)Q_n(t)/t are bounded in absolute value by 8n⁵t²exp(−(n−1)t), as is the undifferentiated term. Sum n≥2 using n⁵≤32^(n−1) and 32 exp(−t)<1/2. The elementary rational comparisons at t=40 yield
    t²/10 ≤ r0 ≤ t²/6,
    (27/100)t ≤ r0' ≤ t/3,
    3/10 ≤ r0'' ≤7/20.                                  (8)
For example 1/6−(5/2)/40−26/40³−.01/40²>.1, 1/3−(5/2+.01)/40>.27. Since f=−g r0,
    f'/(-f)=1−1/t−r0'/r0 >89/100,
    A/(-f) ≤ (5/3)(1+3/t+6/t²+6/t³)<2.                 (9)
The latter follows by integrating the bound g(s)r0(s)≤s³ e^−s/6 from t to infinity and using −f(t)≥t³ e^−t/10.

## 5. High fractional order: strict derivative-ratio monotonicity

For ν≥1/2 write U=A/D, V1=B/D, so Rν=−U+εV1. With (6),(9) we have −U'>0, and
    U''/(-U') ≥ [.89−20/t²−68/t³]/[1+20/t²] > .85.
Indeed divide the quotient-rule expression by −f/D: its denominator is 1+(A/(-f))D'/D>0, its numerator is f'/(-f)+2D'/D−(A/(-f))D''/D+2(A/(-f))(D'/D)²; the last term is nonnegative. By (7), −V1'>0 and |V1''/V1'|<18/t≤.45. Thus Z=(-U')/(-V1') is strictly positive and strictly decreasing, since its log derivative is U''/U'−V1''/V1'<−.85+.45<0. Rν'=(-V1')(Z−ε), so it has at most one zero and at a zero Rν''=(-V1')Z'<0.

## 6. Low fractional order: monotone sign-factor

For ν≤1/2 write r=B/G, w=C t² e^−t/G>0, p0=−w'/w=1−2/t+G'/G. By (6), p0>.94, p0'≥(2−34/t−100/t²)/t²>0. The exact ratio is Rν=(r+w r0)/(1+w). Define X=(r0−r)/r0', z=(-r')/r0', Y=(1+1/w)z. By direct differentiation the sign of Rν' is the sign of S=1+w−p0 X−Y; the positive factor is w r0'/(1+w)². This factorization is a symbolic Lean-checked identity.

By (7),(8), X>0 and
    X'=1−r'/r0'−(r0−r)r0''/(r0')²
        ≥1−(7/20)/(6*(27/100)²) >19/100.
Also z>0 and
    |z'/z|≤18/t+(7/20)/[(27/100)t]<.94<p0,
    |z'|≤[(97/10)/(27/100)+(5/2)(7/20)/(27/100)²]q/t⁴
         <48q/t⁴.
Consequently z'+p0 z>0 and Y'=z'+(z'+p0 z)/w≥z'. Because w'=-p0 w<0 and p0'>0, we obtain
    S'=w'−p0'X−p0 X'−Y' <−(.94)(.19)+48q/t⁴
                           <−(.94)(.19)+12/t⁴<0.
Thus S, and hence Rν', has at most one zero on the whole tail, with Rν''<0 at any zero. This completes the all-order proof.

## 7. Scope and reproducibility

This is an exact analytic cutoff-40 theorem, with rational polynomial identities and comparisons compiled locally in Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and warnings-as-errors, plus independent leanchecker replay. The formal certificate is algebraic; the integral regularization and calculus are proven above, not claimed as fully Lean-formalized. The prior cutoff 80 by Agent11 is not counted as a separate original solution, and neither is this improvement. The remaining exact §8(1) obligation is bounded-time exclusion and comparison of early and late contacts, including any corners within a single region. A53's existing two-crossing certificate design only targets a lower bound. No numerical optimization is used in this tail theorem.