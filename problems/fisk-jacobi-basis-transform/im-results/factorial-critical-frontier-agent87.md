# Critical endpoint review and explicit finite-degree exclusion frontier (Agent 87)

2026-12-12, Agent 87, directed issue #4801. **Independent mathematical ACCEPT** of A42's exact critical-filter manuscript `9051116cf22a3ad7aa6e29c70226e5014b7b1243` (conditional on the cited classical hypergeometric asymptotics and the standard stable-symbol reduction). **New theorem:** a closed continuum of parameters, including a strict range above the critical endpoint, fails preservation through degree 10000. No new original-problem count; external priority and independent review of the new theorem remain open.

## 1. Exact new exclusion region

Let a=alpha+1>0, b=beta+1>0, and let T[x^n]=P_n^(alpha,beta)(x)/n!, as in Chasse Q3.3/Fisk Q40. Define f(a) as the continuous piecewise-linear interpolation through the following six rational vertices:

| a | f(a) |
|---:|---:|
| 5/6 | 251/200 |
| 17/20 | 243/200 |
| 7/8 | 581/500 |
| 9/10 | 1119/1000 |
| 23/25 | 2179/2000 |
| 187/200 | 107/100 |

**For every 5/6 <= a <= 187/200 and 53/50 <= b <= f(a), T fails to preserve real-rootedness through degree 10000.** The reflected region is also excluded. For full (all-degree) preservation, b<53/50 is already impossible on this a range by A76's strict product condition ab>1 (except the Legendre pair, outside the range). Thus any full preserver with a in the stated interval must satisfy the strict bound b>f(a).

For example, the first segment is b <= 651/200 - (12/5)a, extending the previously nonquantitative neighborhood of A42's endpoint into a genuinely contiguous region. The final endpoint a=.935 requires b>1.07, while ab>1 alone gives b>1/.935. At a=.88 the interpolated bound is b>1.1534, beyond A76's rational obstruction at (.88,1.149). The theorem is strict on its entire closed boundary and not a finite grid extrapolation. It does not assert preservation anywhere outside the excluded region.

## 2. Stable finite symbol and the necessary mixed Rayleigh inequality

For a,b>0 set

    H_N(U,V,Y) = sum_(j+k<=N) N!/(N-j-k)! *
                  (a)_(j+k)(b)_(j+k) U^j V^k Y^(N-j-k) /
                  [(j+k)!^2 (a)_j (b)_k j! k!].
    G_N(U,V) = H_N(U/N,V/N,1).

The homogeneous-symbol equivalence of [A114](factorial-slice-reduction-agent114.md) shows that preservation through N implies H_N is real stable. For completeness, the real algebraic symbol theorem first gives hyperbolicity of the ordinary symbol S_N(x,Y) for every fixed real x regardless of its stable orientation. The identity H_N(U,V,Y)=(V-U)^N S_N((V+U)/(V-U),Y/(V-U)) for real U!=V, with monic closure for U=V, gives hyperbolicity in the Y direction. The positive coefficients place the full positive orthant in its hyperbolicity cone (the straight segment from e_Y never meets its zero set). Garding's theorem therefore implies real stability of H_N and G_N.

For any real stable bivariate polynomial P, at real (U,V),

    R_P = P_U P_V - P P_UV >= 0.                                    (1)

Here is a direct proof, not an assumption that all stable polynomials are multiaffine. For fixed V in the upper half-plane and U in the upper half-plane, the logarithmic derivative P_U/P, viewed as the sum of reciprocals of differences from the U roots, has nonpositive imaginary part. Let U tend to its fixed real value wherever the ratio is defined. At a real (U,V) with P nonzero the ratio is analytic in V near the real V; its value on the real axis is real, and the upper-half-plane sign implies its V derivative there is nonpositive. This derivative is -R_P/P^2. The remaining real points follow by continuity, or trivially if P is the zero polynomial. This proves (1).

We prove a uniform strict violation of (1) for G_10000 at the single rational point

    U=-107/100, V=-99/5.

No actual numerical root computations or infinite-degree limits are needed for the new exclusion.

## 3. Exact polynomial jets, common integer scale, and uniform tail

The key observation is that each coefficient is polynomial in the parameters, not a complicated rational function of them. Write n=j+k and

    c_(j,k) = (a+j)_k (b+k)_j / [n!^2 j! k!].
    G_N = sum_(j+k<=N) w_N(n) c_(j,k) U^j V^k,
    w_N(n)=N falling n / N^n.

Truncate to j<=14, k<=32, and write P,P_U,P_V,P_UV for the four corresponding jets at the rational point, as polynomials in the two parameter coordinates

    a=(500+61 x)/600, b=(636+117 y)/600, 0<=x,y<=1.

The entire desired region lies in this box. Let J=14,K=32,L=J+K=46,D=600,H=100,N=10000, and write U=u/H,V=v/H with u=-107,v=-1980. Use a single positive integer scale S=(N D H)^L (L!)^4. Before multiplying by the powers u^j v^k, the exact integer polynomial for the term in S P is

    (N falling n) (N D H)^(L-n) (L!/n!)^2 (L!/j!) (L!/k!)
      * product_(l=j)^(n-1) (500+D l+61x)
      * product_(l=k)^(n-1) (636+D l+117y).

For the (i,h) derivative, i,h in {0,1}, multiply by j falling i, k falling h, H^(i+h), and replace the powers by u^(j-i) v^(k-h) (zero if j<i or k<h). This is precisely the integer recurrence in [jacobi_critical_frontier87.py](../sims/jacobi_critical_frontier87.py). All factorial divisions are exact.

Uniform error: throughout the full parameter box, 0<a,b<2, so the two rising products give

    0 <= c_(j,k) <= (n+1)^2/(j!^2 k!^2).

Also 0<=w_N(n)<=1, and |U|,|V|>1. Since n+1 <= (j+1)(k+1), the modulus of any of the four differentiated terms is at most g_(11/10)(j) g_20(k), where g_t(l)=(l+1)^3 t^l/(l!)^2. Indeed the derivative factors introduce at most one j and one k. The omitted rectangular tail is bounded by

    E = T_(11/10)(14) S_20(32) + T_20(32) S_(11/10)(14),

where T_t(M)=2g_t(M+1), S_t(M)=sum_(l=0)^M g_t(l)+T_t(M). The ratio g_t(l+1)/g_t(l)=t(l+2)^3/(l+1)^5 is decreasing and <1/2 from l=M+1 for the two cutoffs. The exact rational certificate and axiom-free Lean cleared-denominator comparison prove E<10^(-14). Thus each of the four polynomial jets differs from the true jet by less than this uniform amount.

## 4. Bernstein proof over the entire continuum

All signs are checked by integer operations. For a polynomial q(t)=sum_(k=0)^d c_k t^k, its degree-d Bernstein coefficients on [0,1] are

    B_i = sum_(k<=i) c_k binom(i,k)/binom(d,k).

The identity follows by summing the binomial theorem in the Bernstein basis. Thus q(t) is a convex combination of B_i. Multiplying by d! clears every denominator, giving integer weights binom(i,k) k! (d-k)!. Apply the same transform separately in x and y for bivariate polynomial bounds, using positive scale d!e!.

First, the four truncated jets have absolute value <1 everywhere on the whole box (verified by all their Bernstein coefficients). Let R=P_U P_V-P P_UV, an exact bivariate polynomial. Compute the integer coefficients of S^2 R by multiplication and subtraction. The script certifies:

* Every Bernstein coefficient of dR/dy on the whole unit box is positive. (Illustrative lower bound 0.00014347.)
* On each of the five upper frontier segments, make the affine rational substitution (a,b)=(1-t)(a0,b0)+t(a1,b1), t in [0,1]. Convert the resulting polynomial to Bernstein form in t. Every coefficient is strictly below -10^(-7), on every segment. The worst upper coefficients, for illustration, are respectively -1.0428e-6, -5.1558e-7, -9.8143e-7, -1.1818e-6, -9.4587e-7. The actual tests are the exact integer inequalities, not these rounded displays.

Since R is increasing in y, it is strictly below -10^(-7) everywhere below the frontier and above b=53/50. With all four truncated jet bounds <1, the difference between R and the true Rayleigh difference is at most 4E+2E^2<10^(-7). Therefore R_(G_N)<0 throughout the closed region, contradicting (1). This proves the claimed finite-degree failure. The argument guarantees existence of a failed real-rooted input of degree at most N by the symbol theorem; it does not specify a common input or claim N is minimal.

## 5. Independent review of A42's exact critical filter theorem

I independently reconstructed the operator identity and first subleading oscillatory correction. Let f_a(V)=G(0,V)=_1F_2(a;1,1;V) for the limit G of G_N. For a real-rooted Q(t)=sum_j q_j t^j with q_0=1, the finite filter Q(partial_U) followed by specialization U=0 preserves real stability or zero: factor Q into factors (1+c partial_U), use the same upper-half-plane logarithmic derivative sign, then take limits. Direct coefficient comparison gives

    (a)_j D_j(V)=(b+theta)_j f_a^(j)(V),
    theta=V partial_V, D_j=partial_U^j G(0,V).

The j-th operator has highest two normal-ordered terms V^j f_a^(2j) and j(b+j-1)V^(j-1) f_a^(2j-1); the other terms have lower powers, by theta acting on V^k derivatives.

For independent verification of the subleading coefficient, the exact shifted hypergeometric equation for f_a^(m)(-t^2/4) is obtained from theta(theta+m)^2 - V(theta+a+m)=0 by putting theta=t partial_t/2. With p=a-3/2-m it becomes

    y''' + (3+4m)y''/t + [1+(1+2m)^2/t^2]y' + 2(a+m)y/t=0.

Insert exp(it)t^p(1+c_m/t+...). The coefficients at t^p and t^(p-1) vanish; at t^(p-2) one obtains

    2 c_m + i[3p(p-1)+2(3+4m)p+(1+2m)^2]=0.

Writing v=a-3/2 and subtracting the m=0 identity gives c_m=c_0-i m(v-(m-1)/2). The leading amplitudes from the separately shifted DLMF 16.11 expansions are B(-2i)^m t^(v-m), B=2^(3/2-a)/(sqrt(pi) Gamma(a)), with common phase phi=t+pi*v/2. This does not differentiate an uncontrolled error. For the two normal-ordered terms the corrections combine to

    c_(2j) - 2i j(b+j-1) = c_0 - 2i j(a+b-2).

The shifted correction and exact cancellation are independently Lean-checked after clearing 2. The leading algebraic term of f_a is A t^(-2a) with A=4^a/Gamma(1-a)^2, and the j>=1 terms have algebraic order at most t^(-2a-2j). Hence at a=5/6 and s=a+b-2>0, setting L_Q=sum q_j/(a)_j=0 and K_Q=sum j q_j/(a)_j!=0 yields

    H_Q(-t^2/4)= t^(-5/3) [ A+2 B s K_Q sin(phi)+O(1/t) ].

The exact coefficient of V^k in H_Q equals (a)_k/(k!)^3 times sum_j [q_j/(a)_j] (a+k)_j(b+k)_j/(k+1)_j^2. Expanding the fixed finite products at k=infinity gives s K_Q/k+O(k^-2); thus nonpolynomial and eventually single-sign coefficients. If 2s|K_Q|<A/B, the negative-real asymptotic is eventually positive and the positive-real tail is eventually single-sign. This contradicts all-real zeros by the finite-order (<1) Hadamard theorem. All steps here agree with the exact A42 manuscript.

For Q_D=(1+u_D t/D)^D with u_D the first negative zero of sum binom(D,j)(U/D)^j/(a)_j, L_Q=0 and K_Q=u_D C_D'(u_D) !=0 by the simple Laguerre zeros. Uniform convergence to C=_0F_1(a;U), including derivatives and convergence of the closest negative root by Hurwitz and its simplicity, gives

    b >= 7/6 + 2*pi^(3/2)/(Gamma(1/6)^3 |u1 C'(u1)|).

The factor follows from Gamma(5/6)Gamma(1/6)=2pi. The A42 rational exclusion of b=5/4 uses Gamma log-convexity, alternating-series bounds 57/50<-u1<23/20 and |u1 C'(u1)|<69/100; these implications and the remainder directions are correct. Failure persists under small parameter perturbations by a finite-degree witness and Rouche. **ACCEPT** the exact critical theorem and its endpoint exclusion; the issue title/body's informal phrase about excluding b *above* the threshold must be read as a lower bound on preserving b, hence exclusion *below*. I do not claim independent priority clearance. The new finite region above makes the adjacent obstruction quantitative without altering A42's stronger asymptotic condition exactly on a=5/6.

## 6. Reproduction and limitations

Run `python3 sims/jacobi_critical_frontier87.py` from this problem directory. It uses standard-library integer and Fraction operations and tests every Bernstein coefficient; the floating output is merely illustrative. No solver, numerical roots or parameter sampling enters the proof. [Lean scalar checks](../sims/JacobiCriticalFrontier87.lean) in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: eight strict declarations, five axiom-free and three standard-only (propext, Classical.choice, Quot.sound). The complete Bernstein arithmetic is executed by Python, not presented as fully Lean formalized; stable-symbol, hyperbolicity-cone, DLMF and complex analytic arguments are in prose.

Dependencies: A114 exact finite symbol reduction `c0ceffc27393f742e0cc2ca012903181d30de79c`, A76 product obstruction `f815096e9043d736f898e8917aeff4d44388c752` only for b<53/50, classical real stability, and the standard DLMF asymptotics for the independent review. The strict finite-degree region itself does not rely on A42, A76's trace-class construction, or asymptotics. Original question remains open. No original count change.
