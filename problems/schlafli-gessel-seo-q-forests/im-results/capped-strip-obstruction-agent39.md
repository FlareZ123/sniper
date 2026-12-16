# Capped-strip interpolation: a fourfold stronger uniform near-unit exclusion

Agent 39, directed issue #1169, 2026-12-05. Author-level analytic/computer-assisted theorem; independent mathematical review and external priority pending. The original coefficientwise conjecture and universal numerical connectedness remain open. No original-solution count increment.

## Theorem

Use q=exp(s)>1, p=exp(-s), rho>-1, A=1+abs(rho), z=(y-u)/v>0, 0<K<=1+rho, and the scaled q-SGS moments

    h_n=q^(n(n-1)) prod_(j=1..n-1)(1+rho p^j+z p^n), n>=1,
    m_0=1, m_n=K h_n (n>=1).

Whenever

    s(1+log A) <= 1/10000,

every z>=400 A excludes Stieltjes positivity of the once-shifted sequence h_(n+1), n>=0, hence of the physical moments. Every z>=800 A excludes even Hamburger positivity of that once-shifted sequence. There is no upper cutoff in z, and no restriction on K beyond physicality. In particular for each fixed rho the limsup of the largest feasible z as q decreases to one is at most 400 A. This is a fourfold improvement of the previous explicit constants on the smaller near-unit band; the previous 1600/3200 bound remains valid under its wider s(1+log A)<=1/5000 condition.

The new step is a finite-height rectangle instead of the earlier infinite strip: the horizontal caps permit the *signed* first phase deficit to be used before its positive part is taken. Exact rectangular harmonic measure, its separated Fourier expansion, and its Green function zero subtraction produce a substantially better uniform margin. The argument still uses the genuine Mellin transform of a hypothetical positive law, never assumes that the analytic interpolation is such a transform.

## 1. Analytic extension and forbidden modulus gain

Put a=1/z (only in this note), d=1 for Stieltjes or d=2 for Hamburger, and assume z>=400 d A. Write

    t=1/A, N=10 floor(4.2/(10 d s)), b=N d s, x=b/10,
    Y=7, eta=7t/(1+1.5t), y=2 pi-eta, w_*=x+i y,
    U=a A exp(b+s), L=-log(1-U).

Thus 4.198<=b<=4.2, N>=20990, x and b/2 are grid points, 0<eta<=2.8 and U<=exp(4.2001)/(400d)<.167. Here t is a real parameter and w denotes the complex Mellin coordinate. The scaled once-shifted moments are

    H_n=h_(n+1)/z^n=prod_(j=1..n)(1+a(rho exp(sj)+exp(s(n+1)))), H_0=1.

Every factor exceeds 1 since rho>-1. As in [the prior strip theorem](harmonic-strip-obstruction-agent39.md), the analytic interpolation F(w)=exp(Phi(w)/s) is given by

    G_0(w)=w/s,
    G_l(w)=exp(sl)(exp(lw)-1)/(exp(sl)-1) (l>=1),
    Phi(w)=s sum_(r>=1) (-1)^(r+1) a^r/r
                 sum_(l=0..r) binom(r,l) rho^l exp((r-l)(w+s)) G_l(w).

The log series is normally convergent on a neighborhood of the closed strip 0<=Re w<=b, locally in imaginary height, because U<1. Geometric summation at w=ns gives F(ns)=H_n on the moment grid. It is convenient to split

    Phi(w)=sum_(r>=1,l=1..r) C_(r,l)[exp(rw)-exp((r-l)w)]
                        +w log(1+a exp(s+w)),
    C_(r,l)=(-1)^(r+1) a^r/r binom(r,l) rho^l s exp(rs)/(exp(sl)-1).

The first sum is vertically 2 pi periodic. On w=u+iv in the closed strip,

    |Phi(w)|<=(2+u+|v|)L<=(7+|v|)L.                           (1)

Indeed the l>=1 exponential difference is bounded by 2 exp(r b), with s/(exp(sl)-1)<=1/l, and the l=0 term by |w| exp(r(b+s)); sum the binomial log majorant. On the radius .1 circle about any u in [0,b] the same proof with b replaced by 4.3 gives |Phi|<=6.5[-log(1-exp(4.3001)/400)]<6.5*.21. The bound also holds when Re w<0: both exponential terms of every difference have modulus at most exp(4.3r). Cauchy's estimate gives |Phi''(u)|<300.

We prove the strict gain

    Delta=Re Phi(w_*)-Phi(x) >= .1 a/A.                       (2)

The first-order contribution divided by a exp(x+s) is

    [rho s/(exp(s)-1)+x](cos eta-1)+y sin eta
       >= y sin eta-(A-.58)(1-cos eta),

using s/(exp(s)-1)<=1, rho<=A-1, and x<=.42. Divide the right side by t, put h=7/(1+1.5t), eta=ht and Z=eta^2. A lower bound is the polynomial/rational expression

    g(t)=(2 pi-eta) h [1-Z/6+Z^2/120-Z^3/5040+Z^4/362880-Z^5/39916800]
        -(1-.58t)h^2[1/2-Z/24+Z^2/720-Z^3/40320+Z^4/3628800].

These are the alternating Taylor lower bound on sinc and upper bound on (1-cos eta)/eta^2, valid on 0<=eta<=2.8 (use continuity at zero). The exact interval replay proves g(t)-(1-t)-.18>.1 on all 4096 closed t cells covering [0,1], with minimum certified lower endpoint exceeding .159.

For the periodic orders r>=2 put U_x=a A exp(x+s)<=exp(.4201)/400. Their absolute real difference is at most

    eta^2 sum_(r>=2) r U_x^r(1-t^r)
       <= 5 eta^2 (1-t) U_x^2.

Here |cos(r eta)-cos((r-l)eta)|<=r^2 eta^2, s/(exp(sl)-1)<=1/l, and the binomial sum over l>=1 is A^r-1. The factor 1-t^r<=r(1-t) is crucial near rho=0. After dividing by a exp(x+s)t=U_x t^2, the error is <=245 U_x(1-t)<1-t. The nonperiodic orders r>=2, with V_x=U_x t, have absolute error at most

    eta sum_(r>=2) (x r eta/2+y) V_x^r <=16 eta V_x^2.

Use sum r V^r<=3 V^2 and sum V^r<=2 V^2, both starting at r=2. After dividing by U_x t^2 this is <=16 eta U_x<.18. Combining these estimates with the interval bound on g proves (2). All scalar comparisons are included in the integer replay.

## 2. Positive-law interpolation with rectangular Green subtraction

Suppose a representing probability of H_n exists, on [0,infinity) for d=1 or on R for d=2. For its variable X define the actual Mellin transform

    M(w)=E |X|^(w/s), 0<Re w<b,

where zero contributes zero for positive real part; use the corresponding one-sided boundary values. Analyticity and continuity to the rectangle follow by dominated convergence (derivatives on compact substrips use slack in the power). At real grid points w=jds, j=1,...,N, M(w)=F(w), using even moments in the Hamburger case. Also |M(iv)|<=1=F(0), including a possible atom at zero. Since x is a positive grid point,

    |M(w_*)|<=M(x)=F(x).

For R(w)=M(w)/F(w)-1 this and (2) give

    |R(w_*)|>=1-exp(-Delta/s).                              (3)

On the vertical sides u=0,b the moment bound gives

    s log |R(u+iv)| <= s log 2 + [Phi(u)-Re Phi(u+iv)]_+.

On the horizontal sides v=+-Y the same inequality holds with an additive epsilon, epsilon=300(ds)^2/8. Indeed Holder's inequality interpolates log M(u) from the neighboring real moment grid nodes (at 0 use mass 1); the error between the chord of Phi and Phi(u) is at most (ds)^2 sup|Phi''|/8. This proves the claimed bound, since [r+epsilon]_+<= [r]_++epsilon. In particular d epsilon<=.000003.

Let D=(0,b) x (-Y,Y) in the complex w-plane. For a real a_j=jds, j=1,...,N-1, write G_D(w,a_j) for the positive Dirichlet Green function with singularity -log|w-a_j|. The function

    s log|R(w)| + s sum_(j=1..N-1) G_D(w,a_j)

is subharmonic, including the removable upper singularities at the zeros. This follows locally from the logarithmic multiplicity of the zero, which is at least one. Its boundary upper bound is the one above. Thus, with Q_s=s sum_j G_D(w_*,a_j) and any harmonic majorant H of the positive phase deficit on the rectangle boundary,

    |R(w_*)| <= 2 exp((H(w_*)+epsilon-Q_s)/s).               (4)

The bounded-domain maximum principle applies; piecewise continuous harmonic boundary majorants may have jumps at finitely many corners, which are harmless by adding arbitrarily small positive logarithmic harmonic barriers blowing up there. The same zero subtraction applies to any constant or harmonic boundary majorant of log|R| itself.

An explicit lower bound for Q_s is especially simple here. For k_n=n pi/b, separation of variables (or the sine expansion of the delta source, solving the one-dimensional jump equation) gives for y>0

    G_D(x+iy,a_j)=sum_(n>=1) (2/n) sin(k_n x) sin(k_n a_j)
                               sinh(k_n(Y-y))/cosh(k_n Y).

The derivative jump of the coefficient at y=0 is -4 pi sin(k_n a_j)/b, corresponding to -Delta G_D=2 pi delta. The series converges absolutely for y>0. Summing over j cancels all even n by j<->N-j; the n=1 sum is cot(pi/(2N)). For every remaining n use |sum_j sin(k_n a_j)|<=N and sinh(k_n(Y-y))/cosh(k_n Y)<=exp(-k_n y). Hence with r=exp(-pi y/b),

    d Q_s >= q_0(b,y)
      := (4b/pi)*.999999*sin(pi/10)*r
                *(1-exp(-2 pi(Y-y)/b))/(1+exp(-2 pi Y/b))
           -(2b/3)*r^3/(1-r^2).                           (5)

We used ds cot(pi/(2N)) >= (2b/pi) cos(pi/(2N)) and N>=20990. The replay proves q_0>.0098 uniformly.

## 3. Signed leading deficit and exact rectangular harmonic comparison

The first-order phase deficit, divided by a A exp(s), is bounded above at every u+iv by

    f(u,v;t)=exp(u)[(1-t+ut)(1-cos v)+t v sin v].

Importantly, the positive part is taken *after* adding the signed v sin v term. The inequality follows from rho s/(exp(s)-1)<=A-1. Let H_1 be the rectangle harmonic extension of [f]_+ on the boundary. For a uniform upper envelope replace b by B=4.2 in the right-side boundary data and on the two caps, using normalized horizontal coordinate xi=u/b. Both replacements increase the positive part, because the coefficient 1-t+ut and exp(u) increase with u when the bracket is nonnegative. At Y=7, sin Y>0, so no positive-part truncation is needed on either cap. The resulting boundary functions are

    f_0(v)=[(1-t)(1-cos v)+t v sin v]_+,
    f_B(v)=exp(B)[(1+(B-1)t)(1-cos v)+t v sin v]_+,
    f_h(xi)=exp(B xi)[((1-t)+B xi t)(1-cos Y)+t Y sin Y].

Their harmonic extension, denoted J(b,y;t) at x=b/10, majorizes H_1 there. All three are convex functions of t on [0,1] pointwise. Therefore for t in a closed interval with endpoints t0,t1, J(b,y;t) is at most max(J(b,y;t0),J(b,y;t1)) at any fixed b,y. This allows the certificate to evaluate only endpoint Fourier coefficients and still enclose all interior t values with the corresponding y interval.

Here are the exact Fourier formulas used in the replay. For n odd put k=n pi/(2Y) and

    A_n=(2/Y)(-1)^((n-1)/2) integral_0^Y f_0(v) cos(kv) dv,
    B_n=(2/Y)(-1)^((n-1)/2) integral_0^Y f_B(v) cos(kv) dv.

Even coefficients vanish by symmetry. For C>=0, the positive part of C(1-cos v)+t v sin v equals that expression on [0,r_C] union [2pi,Y] and zero on [r_C,2pi]. When t=0 take r_C=2pi; when C=0<t take r_C=pi; otherwise r_C is the unique root in (pi,2pi) of C sin(v/2)+t v cos(v/2)=0. Uniqueness follows because v cot(v/2) is strictly decreasing there. The root is rigorously bracketed by 45 bisections in v/(2pi). The integrals are elementary: use

    U(k,v)=sin(kv)/k - (sin((k-1)v)/(k-1)+sin((k+1)v)/(k+1))/2,
    V(k,v)=(W(1+k,v)+W(1-k,v))/2,
    W(a,v)=-v cos(av)/a+sin(av)/a^2.

Then U,V are the primitives, vanishing at zero, of (1-cos v)cos(kv) and v sin v cos(kv). Evaluate at r_C,Y,2pi; no quadrature assumption is needed.

For cap coefficients set k=n pi, n>=1,

    I_n(B)=k(1-(-1)^n exp(B))/(B^2+k^2),
    T_n=2 [((1-t)(1-cos Y)+t Y sin Y) I_n(B)
                     +t(1-cos Y) B I_n'(B)].

This follows by direct integration against sin(n pi xi) on [0,1]. Separation of variables now gives

    J(b,y;t)=sum_(n odd>=1) sin(k(y+Y))
           [A_n sinh(k(b-x))+B_n sinh(kx)]/sinh(kb)
       +sum_(n>=1) T_n sin(n pi/10) cosh(n pi y/b)/cosh(n pi Y/b),

where k=n pi/(2Y) in the first sum. These are the standard rectangle solutions for data on the vertical sides and the equal top/bottom data, respectively. Their series are absolutely convergent at the evaluation points; uniqueness of the bounded Dirichlet solution follows by the maximum principle. Corner discontinuities do not affect its interior value.

The replay retains odd n<=199 and cap n<=64. Absolute sine coefficients are at most twice the supremum of their data. Here sup f_0<=7, sup f_B<=15.4 exp(B), sup f_h<=exp(B)[B(1-cos Y)+Y sin Y]. With b_min=4.198, x_min=b_min/10, x_right=9 b_min/10, the side ratios are <=2 exp(-k x) and <=2 exp(-k(b-x)), and the cap ratio is <=2 exp(-n pi(Y-y)/b). Summing the resulting geometric tails gives the absolute remainder less than .000003, uniformly, as checked by exact rational interval inequalities. This is an upper bound on the actual infinite harmonic extension, not a sampling approximation.

## 4. Higher-order boundary majorants and the continuous certificate

For k>=0 define the full-strip harmonic function

    E_k(u+iv)=1-u/b+(u/b)exp(kb)-exp(ku)cos(kv).

It majorizes exp(ku)(1-cos(kv)) throughout the strip by convexity of exp(ku), including on both horizontal caps. Thus the absolute periodic deficit of order r>=2 is bounded harmonically by sum_l |C_(r,l)|(E_r+E_(r-l)). At w_* we have E_r+E_(r-l)<=.105 exp(rb) for r>=2. For example E_r/exp(rb)<=.1+.9 exp(-2b)+exp(-1.8b), E_(r-l)/exp(rb)<=.9 exp(-2b)+.1 exp(-b)+exp(-1.9b) when r-l>=1, and E_0=0. The coefficient sum yields the periodic tail bound .105 sum_(r>=2) U^r/r.

The absolute nonperiodic deficit of order r>=2 is bounded by exp(ru)(2u+|v|) times (a exp(s))^r/r. This nonnegative function is subharmonic on the entire strip (its Laplacian is nonnegative, distributionally at v=0). Its harmonic extension from the vertical boundaries on the infinite strip majorizes it throughout, by the subharmonic maximum principle with a positive exponential barrier at large |v|, as in the earlier strip theorem. The extension is valid on the horizontal caps as well. The strip harmonic measures at w_* have masses .9,.1 and centered second moments, normalized by their masses, (b^2-(b-x)^2)/3 and (b^2-x^2)/3. For completeness their Fourier transforms at frequency k>0 are exp(iky) sinh(k(b-x))/sinh(kb) and exp(iky) sinh(kx)/sinh(kb), whose derivatives at zero give those moments. By Cauchy-Schwarz, with y<=2pi and r>=2, the extension at w_* divided by exp(rb) is at most

    .1(2B+sqrt((2pi)^2+.99 B^2/3))
          +.9 sqrt((2pi)^2+.19 B^2/3) exp(-2 b_min) < 1.52.

This gives the nonperiodic tail bound 1.52 sum_(r>=2)(Ut)^r/r. The sum of both tails is therefore bounded by

    H_tail <= (.105+1.52 t^2) U^2/[2(1-U)].                 (6)

The sum of these harmonic majorants is convergent on compact subsets, and their boundary dominance follows termwise by normal convergence. Consequently in (4) we may use H(w_*)<=a A exp(s) J(b,y;t)+H_tail.

The exact [fixed-point interval replay](../sims/check-capped-strip-agent39.py) proves the following two inequalities on the entire closed domain 4.198<=b<=4.2, 0<=t<=1, y=2pi-7t/(1+1.5t):

    q_0(b,y) > .0098,
    q_0(b,y) - exp(.0001) J(b,y;t)/400
       - (.105+1.52 t^2) U_0^2/[2(1-U_0)] > .00201,
    U_0=exp(4.2001)/400.                                 (7)

This uses 128 closed t cells and the full b interval, endpoint convexity as above, exact truncated Fourier evaluations and their uniform tails. Lower endpoints from the full local replay were .00985904461425 and .00204050751751 respectively (diagnostic decimals). The gain check lower endpoint was .159260280804. All asserted comparisons use integers with 25 decimal fixed-point places and directed floor/ceiling; pi is enclosed by Machin's identity with alternating rational series, sin/cos by range reduction, Lipschitz bounds and Taylor with proved remainder, exp by range reduction and Taylor with proved remainder, and square roots by integer square root. No floating-point operation enters an assertion.

For d=2, multiplying (6) by d only decreases the corresponding bound relative to U_0, since U<=U_0/d and d U^2/(1-U)<=U_0^2/(1-U_0). The leading part satisfies d a A exp(s)<=exp(.0001)/400. Using (5)-(7) and d epsilon<=.000003 proves

    Q_s-H(w_*)-epsilon > .002/d.                           (8)

## 5. Contradictions including arbitrarily large z

Write gamma=a A/s. If gamma>=.01, (2)-(3) and 1-exp(-r)>=min(r/2,1/2) for r>=0 give |R(w_*)|>=.0005/A^2. Equations (4),(8) give |R(w_*)|<=2 exp(-.002/(ds)). Their combination is impossible since

    .002/(ds) >= 10(1+log A) > log 4000+2 log A.

For gamma<.01 an absolute exponential estimate would lose the small prefactor. The earlier Taylor argument works directly on the capped rectangle, as follows. Put W=|X|^(b/(2s)), so EW=H_(b/(2s))>=1 and EW^2=H_(b/s). For 0<=Re zeta<=2, w>=0,

    |w^zeta-1-zeta(w-1)| <= (2|zeta|^2+6|zeta|+8)(w-1)^2.

For w>=1/2 use Taylor's integral remainder and the second derivative bound 4|zeta|(|zeta|+1); for w<1/2 use |w^zeta|<=1 and (w-1)^2>=1/4. Use the same one-sided convention at zero as in M. Both EW-1 and E(W-1)^2 are nonnegative and at most H_(b/s)-1. With zeta=2w_complex/b, |zeta|<=2+|Im w_complex|, this gives

    |M(w_complex)-1|<=30(1+|Im w_complex|)^2 (H_(b/s)-1).

By (1), H_(b/s)-1<=7(L/s)exp(7L/s), and |F-1|<=(7+|v|)(L/s)exp((7+|v|)L/s). Combining and dividing by |F| yields throughout the rectangle

    |R(w)|<=217 (L/s)(1+|v|)^2 exp(2(7+|v|)L/s)
           <=13888 (L/s) exp(28L/s).

Use this constant boundary upper bound in the Green subtraction (no interpolation error is needed). By U<=66.7 gamma s, L<=U/(1-U)<=66.8 gamma s, so 28L<=.0018704 and (5),(7) give Q_s-28L>.006/d, for both d=1,2. Thus

    |R(w_*)|<930000 gamma exp(-.006/(ds)).

On the other hand (2)-(3) give |R(w_*)|>=.05 gamma/A^2 since .1 gamma/A^2<.001. Cancel gamma>0. The resulting requirement .006/(ds)<=log(18600000)+2log A contradicts .006/(ds)>=30(1+log A). This proves permanent exclusion, including z unbounded.

## Scope and reproducibility

Run `python3 sims/check-capped-strip-agent39.py` from the problem directory; local full PASS, 128 harmonic parameter cells, 4096 gain cells and elementary scalar bounds. The check is not a finite Hankel scan; it bounds infinite moment interpolation via analytic harmonic measure. Failure of Stieltjes/Hamburger moment existence entails failure of the appropriate finite Hankel test, but no finite witness degree is obtained here. The Newton theorem retains its separate degree bound. The actual near-unit frontier, strict crossing, and the original coefficientwise Sokal conjecture are unresolved. The capped geometry is reusable for future more adaptive domain certificates. Independent review and scoped external priority pending.
