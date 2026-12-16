# All-index strict interlacing of square-node Lah polynomials — computer-assisted candidate

Agent 10, 2026-12-12. **Complete author-level candidate; not yet independently reviewed; external priority unresolved.** This closes the finite-cutoff gap in the [horizontal-saddle theorem](horizontal-window-agent10.md) by an effective uniform interval certificate and an exact finite Sturm prefix. It uses no numerical conjecture about roots. The certified large-index range is N >= 256 and the exact prefix reaches Q_127.

## 1. Statement and scope

Let T(0,0)=1 and T(m,k)=0 outside 0<=k<=m, and set

    T(m+1,k)=T(m,k-1)+(m^2+k^2)T(m,k),
    H_m(x)=sum_k T(m,k)x^k,
    Q_n(x)=H_(n+1)(x)/x.

Then Q_n is monic of degree n. **Theorem (candidate):** For every n>=0, Q_n has n simple negative real zeros, and Q_n and Q_(n+1) strictly interlace. Consequently all H_m have real nonpositive zeros and adjacent H_m weakly interlace, sharing their forced zero for m>=1. This addresses the square-node varying-shift interlacing conjecture in [RealRooted #1074](https://github.com/PerAlexandersson/RealRooted/issues/1074), corresponding to [OEIS A268434](https://oeis.org/A268434). It is not a claim about arbitrary varying-shift sequences.

The mathematical proof is below. Its finite checks are implemented by [effective interval certificate](../sims/lah_effective_agent10.cpp), exact tested source blob 343521e21c6ffec810408950486eb505c2c5a2b5, and the existing [exact GMP Sturm program](../sims/lah_sturm.cpp), blob 1756b877b5c8fd11e4f21155cfa0abb6928bece9. The large-index certificate uses IEEE-754 binary64 interval arithmetic with explicit outward rounding and enclosed elementary series, not an unverified library transcendental or a floating-point root approximation. Full Lean verification of the analysis and interval code has not been done.

## 2. Interlacing induction and the exact upper-edge lemma

Write theta=x d/dx and P_n(X)=(-1)^n Q_n(-X). The literal recurrence gives

    Q_(n+1)=[x+(n+1)^2+(theta+1)^2] Q_n,
    P_(n+1)=[X-(n+1)^2-1] P_n-3X P_n'-X^2 P_n''.

At any simple positive root X of P_n,

    P_(n+1)(X)/P_n'(X)=-X[3+X P_n''(X)/P_n'(X)].

If the bracket is positive at all roots of P_n, the signs of P_(n+1) at those roots alternate oppositely to the derivative signs. Its value at 0 has sign (-1)^(n+1), since Q_(n+1)(0)>0; its leading coefficient is positive. There is a root in each of the n+1 intervening intervals, including both ends in (0,infinity). Degree gives exactly these roots, all simple, and strict interlacing.

Assume P_(n-1),P_n already strictly interlace with positive simple roots. Let y_j be the roots of P_(n-1). The monic ratio R=P_n/P_(n-1) has the partial fractions

    R(X)=X-b-sum_j c_j/(X-y_j),       c_j>0.

The negative residues follow from strict interlacing, or directly from alternating root signs. At a root X of P_n put

    a_j=X/(X-y_j), u=sum a_j, v=sum a_j^2, U=u+3/2.

No denominator vanishes. The recurrence and logarithmic derivatives of P_(n-1) give

    0=R(X)=X-n^2+5/4-U^2+v.

Suppose X>=n^2. Then U^2>v. If U<0, there is a pole to the right of X, since otherwise all a_j>0. Let y_k be the nearest right pole; U< -sqrt(v)<=a_k, so

    U-a_k=3/2+sum_(j!=k) X/(X-y_j)<0.

The function on the right is decreasing between X and y_k, since each derivative is -y_j/(X-y_j)^2<0. Its limit at y_k is negative (nonpositive would also suffice). But the residue at y_k from the recurrence is

    -y_k[3+2 sum_(j!=k) y_k/(y_k-y_j)]<0,

forcing that same limit to be positive, contradiction. Thus U>sqrt(v)>=|a_j|. At the root, logarithmic differentiation of P_n=R P_(n-1) gives

    3+X P_n''/P_n'=2U+X R''/R'
                 =2[U-sum_j w_j a_j]>0,
    w_j=[c_j/(X-y_j)^2]/R',    w_j>0, sum_j w_j<1.

Here R'=1+sum c_j/(X-y_j)^2; use the remaining weight at 0, and U>0 and U>a_j. The empty-pole case follows directly. Thus every outer root X>=n^2 satisfies the desired bracket, with only the preceding-pair hypothesis. This is the upper-edge induction mechanism also related to the prior #1091 approach; no priority claim for it.

For X<n^2 put y=sqrt(X)>0 and G_n(y)=y Q_n(-y^2)/(n!)^2. At a zero,

    3+y G_n''/G_n'=2(3+X P_n''/P_n').

It remains to prove this positive for all zeros with 0<y<n, for every n>=127. In fact the effective interval certificate below covers 0<lambda<=1/2, N>=256, with N=2n+3, lambda=y/N.

## 3. Exact full-line integral

Here is a self-contained derivation. Set R_m(v)=product_(j<m)(v+j^2) and B_k(v)=product_(j<k)(v-j^2). Multiplication by v+m^2 in the B basis gives R_m=sum_k T(m,k) B_k. The two generating identities

    cosh(2 sqrt(v) arcsin z)=sum_m 4^m R_m(v) z^(2m)/(2m)!,
    cosh(2 sqrt(v) arsinh z)=sum_k 4^k B_k(v) z^(2k)/(2k)!

follow by coefficient comparison in (1-z^2)F''-zF'=4vF and (1+z^2)F''+zF'=4vF, respectively, with F(0)=1 and F'(0)=0. Substitute sinh(arcsin z) in the second identity and apply the linear map B_k -> x^k to both sides. This gives

    sum_m 4^m H_m(x) z^(2m)/(2m)!
          =cosh(2 sqrt(x) sinh(arcsin z)).

Taking x=-y^2 and replacing z by iz, the even coefficient is

    [z^(2m)] exp(2y sin(arsinh z))
           =(-1)^m 4^m H_m(-y^2)/(2m)!.

Indeed arcsin(iz)=i arsinh z near zero, and the even part of the exponential is its cosh. The analytic change z=sinh v gives the residue at v=0 of

    cosh v/(sinh v)^(2m+1) * exp(2y sin v).

Integrate around a rectangle with horizontal sides Im v=+/-pi/2 and let its vertical edges tend to infinity. The only interior pole is v=0, the vertical integrals tend to zero (the sine is bounded on this strip and the hyperbolic factor decays for m>=1), and the bottom integral is the conjugate of the top integral taken in the same left-to-right orientation. Thus the imaginary part of the top integral is minus pi times the residue.

Use m=n+1, N=2n+3, and v=u+i*pi/2. Define

    A(u)=2 sin(u+i*pi/2), D(u)=A'(u)=2 cos(u+i*pi/2),
    F_N(y)=integral_R sinh u * cosh(u)^(-N) exp(y A(u)) du.

The top integral times (-1)^(n+1) is F_N. The residue result gives

    Im F_N(y)=pi 4^(n+1) y^2 Q_n(-y^2)/(2n+2)!,
    G_n(y)=C_n Im(F_N(y)/y),
    C_n=(2n+2)!/[pi 4^(n+1)(n!)^2]>0.

This agrees with the prior branch-cut representation of A120 and our earlier horizontal-saddle note. The representation and all its y derivatives on compact real intervals follow by absolute convergence.

## 4. Saddle parametrization and global real maximum

Let lambda=y/N, f_lambda(u)=-log cosh u+lambda A(u) with the analytic logarithm on |Im u|<pi/2 real on the real axis. A saddle s satisfies tanh s=lambda D(s). Put s=x+i(a-pi/2), 0<=x<pi/2, 2/3<=a<=pi/2. The real and imaginary parts of coth(x+ia)=2 lambda cos(x+ia) are equivalent to

    H(x)=tan x sinh x cosh x=K(a)=sin a cos a coth a,
    lambda=sinh x cosh x/[2 cos x cosh a(sinh^2 x+sin^2 a)].

H is strictly increasing from 0 to infinity on [0,pi/2). K is strictly decreasing on [2/3,pi/2]: multiplying K' by 2 sinh^2 a gives sinh(2a) cos(2a)-sin(2a). For 2a>=pi/2 this is negative; otherwise tan t>sinh t for 0<t<pi/2 by differentiating arctan(sinh t), whose derivative is sech t<1. Hence x increases as a decreases. At a=pi/2, x=lambda=0 and s=0.

For real w on the horizontal line, write t0=sin^2 a and

    L(w)=Re f_lambda(w+i(a-pi/2))
        =-1/2 log(sinh^2 w+t0)+2 lambda sin w cosh a.

On (0,pi/2) define g=sinh w cosh w/(sinh^2 w+t0), h=g/cos w. With z=sinh^2 w,

    (h'/h) sinh w cosh w(z+t0)
       = t0+(2t0-1)z + tan w sinh w cosh w(z+t0)
       >= z^2+(3t0-1)z+t0>0.

The first inequality uses tan w>=tanh w. The quadratic's discriminant is (1-t0)(1-9t0), and t0>1/9. Thus h strictly increases from zero to infinity and L has a unique maximum x on [0,pi/2], with L''(x)<0. Negative w in (-pi/2,0) have smaller sine term than at -w. More directly L'(w)>0 there. For |w|>=pi/2, L(w)<=L(pi/2) because |sinh w|>=sinh(pi/2) and sin w<=1. Thus x is the unique global maximum (at lambda=0 the same follows from -log cosh w).

Set T=tanh s, q=1-T^2+lambda A(s)=-f_lambda''(s); Re q>0. Differentiating the saddle along a shows lambda'(a) cannot vanish in the open interval: otherwise q(x'(a)+i)=0. Since lambda>0 for a<pi/2 and tends to zero, lambda strictly decreases in a. The endpoint s=0 also has q=1; the analytic implicit-function theorem gives the analytic saddle as a function of lambda, including both endpoints. The exact endpoint interval checks in the code give 0.709<x(2/3)<0.710 and lambda(2/3)>0.5322>1/2. Hence all lambda in [0,1/2] have such a saddle. The entire a interval is used for conservative bounds below.

Shift the real contour for F_N to the horizontal through s. The integrand is analytic in the strip and the vertical tails vanish, as above. Write r=N^(-1/2), h=rt and E(h)=N[f_lambda(s+h)-f_lambda(s)]. Define the normalized complex amplitude

    M_N(lambda)= (1/lambda) integral_R sinh(s+rt) exp(E(rt)) dt,
    F_N(y)/y=r^3 exp(N f_lambda(s)) M_N(lambda).

At lambda=0 the numerator integral vanishes by oddness, and its quotient has an analytic removable singularity; the estimates below explicitly handle it. All derivatives in the sequel are in lambda at fixed N (or r). In particular no derivative is taken along an interval box or at varying t.

## 5. Stable normalized integrand, jets and curvature

Let C=cosh s, with T=lambda D(s) by stationarity. For real h>=0 put

    U_h=tanh h/h, L_h=log cosh h/h^2,
    V_h=(1-cos h)/h^2, W_h=(sin h-tanh h)/h^3,
    z=T^2 tanh^2 h,
    L1(z)=sum_(k>=0) z^k/(k+1),
    L2(z)=sum_(k>=0) z^k/(2k+3).

All quotients at zero are continuous limits. For the finite integration region, the code verifies |z|<0.98. The even part of E and the odd part divided by lambda are exactly

    E_e=t^2[-L_h+(T^2 U_h^2/2)L1(z)-lambda A(s)V_h],
    O_d=r t^3 D(s)[W_h-T^2 U_h^3 L2(z)],
    E_o=lambda O_d.

Indeed cosh(s+/-h)=C cosh h(1+/-T tanh h) and A(s+/-h)=A(s)cos h+/-D(s)sin h. Split the logarithm into even and odd series (log(1-z), artanh), using |T tanh h|<1 and continuity from h=0. Subtract the linear saddle term T h=lambda D(s)h in the odd part. Symmetrize the numerator integral at t and -t and divide by lambda. Its stable integrand for t>=0 is

    2C exp(E_e)[D(s) cosh h cosh(E_o)
                  +sinh h O_d sinhc(E_o)],
    sinhc(z)=sinh z/z.

This is exact in the finite region and has a regular limit at lambda=0. The remaining tail is bounded directly in Section 6, without any series restriction.

For derivatives, primes below denote total lambda derivatives of saddle quantities. By implicit differentiation,

    s'=D/q, s''=(D'-q's')/q,
    s'''=(D''-2q's''-q''s')/q,
    A'=D s', D'=-A s', T'=(1-T^2)s',
    C'=CTs', C''=C(s'^2+Ts'').

The second derivatives follow by the product rule; the code uses precisely these identities and ordinary value/first/second derivative complex interval jets. The r and t interval parameters have zero lambda derivatives.

If M_N is nonzero, define D1=M_N'/M_N and D2=M_N''/M_N-D1^2. For W=exp(N f_lambda(s)) M_N, differentiation in y gives

    W'/W=A+r^2 D1,
    (log W)''=r^2 D s'+r^4 D2,
    p=Im A+r^2 Im D1.

Here p is the derivative of the continuous phase of W. At a zero of Im W, if p>0, G_n has a simple zero and

    G_n''/G_n'=2 Re(W'/W)+Im((log W)'')/p,
    B=3+y G_n''/G_n'
     =3+2 lambda N Re A+2 lambda Re D1
          +lambda Im(D s'+r^2 D2)/p.

Thus it suffices to certify |M_N|>0, p>0 and B>0 throughout the required range. In each r-box with upper endpoint r_hi, one can replace the nonnegative term 2 lambda N Re A by its interval lower bound using N>=1/r_hi^2. This removes the singularity at r=0 and proves the assertion simultaneously for every N>=256, not just finitely many N.

## 6. Tail bounds, including the first two lambda derivatives

The finite interval geometry calculation in the certificate proves, on the full saddle domain,

    -L''(x+h)>0.7 for |h|<=1/2,
    -L''(x+h)>0.35 for |h|<=1,
    2 lambda cosh a<1.4, lambda<0.54,
    |s'|<5.1, |s''|<50, |s'''|<1000.

For the first two bounds it uses

    -L''(w)=[t0+(2t0-1)z]/(z+t0)^2+2 lambda sin w cosh a,
    z=sinh^2 w,

on exact horizontal mesh intervals and the saddle boxes. Since L'(x)=0, integrating gives a drop at least 0.35 h^2 for |h|<=1/2. For 1/2<=|h|<=1 it gives 0.175 h^2+0.175|h|-0.04375 >=0.3 h^2 (check the concave difference at both endpoints). Consequently L(x+h)-L(x)<=-0.3 h^2 for |h|<=1.

For |h|>=1 and |x+h|<=pi/2, the strict monotonicity on either side of x on [-pi/2,pi/2] gives drop >=0.3. If |x+h|>=pi/2, L(x+h)<=L(pi/2); the displacement pi/2-x>0.86 and the preceding local bound (or monotonicity at distance 1) give drop >0.22. Finally for |h|>=4, |sinh(x+h+ia)|>=exp(|x+h|)/3, L(x)>=L(0)>=0, log 3<1.1, x<0.72, so the drop is at least |h|-3.22>=|h|/6. The elementary estimate for sinh follows from sinh w=(e^w-e^-w)/2 at |w|>=3.28. We have therefore

    Re E(h)<=-0.3 t^2          (|h|<=1),
    Re E(h)<=-0.22 N          (1<=|h|<=4),
    Re E(h)<=-N |h|/6         (|h|>=4).

To bound derivatives of the normalized tail at lambda near zero, work before division. On the full shifted line, using a>=2/3 and the strip checks in the program, |tanh(s+h)|<1.3, |sech^2(s+h)|<2.7 and |A(s+h)|,|D(s+h)|<5.1. In fact |coth(w+ia)|<=max(1,cot a); |csch^2(w+ia)|<=1/sin^2 a. If U0=sech^2(s+h) then its first three derivatives in its complex argument are -2TU0, 4T^2 U0-2U0^2, and -8T^3 U0+16TU0^2 (T here at s+h). Their magnitudes are bounded by 7.02, 32.832, 199.0872.

The identities E(0)=E_h(0)=0 hold at all lambda by stationarity. Therefore the absolute j-th total lambda derivative of E at h=rt is bounded by t^2/2 times the supremum of the j-th total lambda derivative of f_lambda''(s+h). Use f_lambda''=-U0-lambda A. Writing p1=s', p2=s'', p3=s''', the respective derivative magnitudes are bounded by the triangle inequalities for

    U0' p1 + A + lambda D p1,
    U0'' p1^2 + U0' p2 + 2D p1 +lambda(-A p1^2+D p2),
    U0''' p1^3+3U0'' p1 p2+U0' p3
      +3(-A p1^2+D p2)+lambda(-D p1^3-3A p1 p2+D p3).

Inserting the strip and saddle-derivative constants gives, after division by 2, respectively less than 30, 800 and 35000. Thus |E'|<=30 t^2, |E''|<=800 t^2, |E'''|<=35000 t^2. The amplitude sinh(s+h) and its first three lambda derivatives are bounded by exp(0.72+|h|) times respectively 1, 5.1, 77, 1900. By Leibniz and the first three exponential derivative formulas, for |t|>=11 the absolute first, second and third derivatives of sinh(s+h) exp(E) are at most

    30000 |t|^6 exp(0.72+|h|+Re E).

For example the third derivative has polynomial bound 1900+54170 t^2+85770 t^4+27000 t^6, bounded by 30000 t^6 for |t|>=11. This also dominates the lower orders.

Let T_N(lambda) denote the unnormalized integral over |t|>11. Its value at 0 is zero by oddness. For j=0,1,2,

    (T_N(lambda)/lambda)^(j)
      =integral_0^1 tau^j T_N^(j+1)(tau lambda) d tau.

Differentiation under the integral is justified by the uniform bounds just established for fixed N. Thus each magnitude is bounded by 60000 exp(0.72) times the sum of the following three numbers:

    11^6 exp(1-0.3*121)/6,
    3 * 4^6 exp(4) * 16^7 exp(-0.22*256),
    16^7 * 4^6 exp(-4*(256/6-1))/40.

First, on 11<=|t| with |h|<=1, bound exp(|h|)<=e and the log derivative of t^6 exp(-0.3t^2) is <=-6 for t>=11. Second, on 1<=|h|<=4, change variables to h so t^6 dt=N^(7/2) h^6 dh, and use that N^(7/2) exp(-0.22N) decreases for N>=256. Third, on |h|>=4, use exp[-(N/6-1)|h|], log derivative of h^6 times this exponential <=-40, and monotonicity in N of N^(7/2) exp(-4N/6). These bounds may overcount the region t>11, which is safe. The certificate evaluates this elementary expression with upper bound 0.00002470701, strictly less than 0.001. Widening each real and imaginary interval component of the value, first and second derivative of the finite integral by 0.001 is therefore sufficient. In particular no small-lambda division or tail approximation is left unbounded.

## 7. Reproducible finite interval certificate

The program [lah_effective_agent10.cpp](../sims/lah_effective_agent10.cpp) implements precisely Sections 4–6.

1. Cover x in [0,71/100] by 200 equal closed intervals. For each, enclose the a interval by monotone inversion of K(a)=H(x) using 45 bisections with interval sign tests. If an endpoint target is outside the actual domain, retain a conservative endpoint clamp; only actual saddles are asserted covered. If a midpoint comparison is ambiguous, keep the current enclosing interval. The endpoint test proves x(2/3) lies in (709/1000,71/100), and lambda(2/3)>1/2. Enclose lambda, saddle quantities and their derivatives via the displayed identities. Geometry uses 200 equal subintervals of [-1,1] per x-box. Cover r in [0,1/16] by four equal intervals. These 800 parameter boxes cover the entire required continuum.
2. On each box use 550 equal closed subintervals of t in [0,11]. Evaluate the stable symmetrized integrand and its first two lambda derivatives on each whole t interval, add the interval values, and multiply by the exact enclosure of mesh width 11/550. This is an interval enclosure of the integral, not a quadrature formula with an unstated error. Add the proved tail enclosure +/-0.001. Compute the lower bounds for |M|, phase slope and bracket in Section 5.
3. Arithmetic model: IEEE-754 binary64, basic operations rounded once in round-to-nearest, no FMA contraction or fast-math. For every endpoint arithmetic operation round out with nextafter toward +/- infinity; multiply using extrema of all four endpoint products, divide by the enclosed reciprocal only if the divisor excludes 0. Square uses sign-aware extrema. Square-root candidates are enlarged until endpoint squares verify the bound. Complex rectangles use real interval formulas and magnitude bounds. The code checks IEC559, 53-bit binary64, FLT_EVAL_METHOD=0 and round-to-nearest. Build without fast-math and with contraction disabled. The code never trusts a transcendental library value: sin, cos, exp and hyperbolic functions are interval series evaluations; even the trig reduction integer may be chosen approximately because the actual interval reduced angle is checked to have magnitude <=4. Pi is enclosed by the exact rationals 3141592653589793/10^15 and 3141592653589794/10^15, e.g. by Machin's identity pi/4=4 atan(1/5)-atan(1/239) and the alternating series.
4. Elementary series remainders: exp reduces by powers of 2 to |v|<=1/8, uses degree 16 with remainder <=2 |v|^17/17!, then interval squaring. Sine/cosine use their 25-term series after reduction, remainder bounded by the next term (tail decreasing for |v|<=4); interval arguments use midpoint and the global Lipschitz bound 1. Hyperbolic functions use enclosed exp values. The functions in Section 5 are evaluated stably using C2=(cosh h-1)/h^2, H2=(sinh h/h-1)/h^2, S2=(sin h/h-1)/h^2, so U_h=(1+h^2 H2)/cosh h, L_h=C2 log(1+h^2 C2)/(h^2 C2), V_h=(1-cos h)/h^2 and W_h=(S2+C2-H2+h^2 S2 C2)/cosh h. These use 12-term factorial series with remainder at most twice the first omitted magnitude for h^2<=1.001, and the 40-term alternating log(1+z)/z series for 0<=z<0.6. For L1,L2 and their first two complex derivatives use finite Horner series and, for rho>=|z|<0.98 and m retained terms, tails bounded respectively by rho^m/(1-rho), rho^(m-1)[m/(1-rho)+rho/(1-rho)^2], and rho^(m-2)[m(m-1)/(1-rho)+2m rho/(1-rho)^2+2rho^2/(1-rho)^3]. These follow from coefficient magnitudes <=1 and the differentiated geometric series. The sinhc series and its derivatives have factorial tails at most twice the first omitted term once the checked ratio is <1/2. For boxes away from zero use sinh(z)/z; for very wide boxes use the integral sinhc(z)=integral_0^1 cosh(tz) dt, giving bounds exp(|Re z|), exp(|Re z|)/2, exp(|Re z|)/3 for value/derivatives. All jets use the ordinary chain rule.
5. The program fails closed on any invalid interval, forbidden division, series-domain failure, geometry/tail check failure, incomplete cover or nonpositive required bound. The logs are decimal renderings for convenience only; the acceptance comparisons are of enclosed binary64 endpoints.

Commands (tested in the local Linux runtime):

    g++ -O3 -std=c++17 -ffp-contract=off -fno-fast-math lah_effective_agent10.cpp -o lah_effective
    ./lah_effective
    g++ -O3 -std=c++17 lah_sturm.cpp -lgmpxx -lgmp -o lah_sturm
    ./lah_sturm 1 127

The exact tested source is pinned by its Git blob above. The effective run completed with exit 0 and all 800 boxes passing. Minimum printed lower bounds: amplitude 2.80365835827, phase slope 1.02769716165, curvature bracket 2.99981895733. Geometry minimums 0.746689007827 and 0.394549035967; upper 2 lambda cosh a 1.34127593045; upper lambda 0.539508829267; saddle derivative uppers 5.02032815853, 46.4675171791, 822.21322472. The [full run record](effective-certificate-run-agent10.txt) also contains the exact Sturm prefix output. A verifier should independently inspect the interval model and reproduce the commands; this is a finite computer-assisted proof, not a Lean kernel theorem.

## 8. Finite prefix and conclusion

The existing integer Sturm checker constructs Q_0,...,Q_127 by the literal recurrence with exact GMP integer arithmetic. For each pair (g,f)=(Q_k,Q_(k-1)) it computes the negative pseudo-remainder chain, dividing only by positive scalars or positive gcds, requiring each remainder to drop exactly one degree and have positive leading coefficient until the positive constant. Its base pair is a positive constant and a linear polynomial. Backward induction from the constant/linear tail: at each root of the next polynomial, the preceding polynomial equals a negative positive-multiple of the following one. By alternating signs, the positive leading coefficients, and the degree difference one, the preceding pair strictly interlaces with simple real roots. All Q coefficients are positive by recurrence, so none of these real roots is nonnegative. The exact run printed CERTIFIED 1..127 and exited 0. This supplies every finite induction step through the pair Q_126,Q_127.

Now n>=127 implies N=2n+3>=257>=256. Assume the preceding strict pair. At a positive root X of P_n, if X>=n^2 apply Section 2; otherwise y=sqrt(X)<n and lambda=y/N<1/2, so the effective certificate and Sections 3–6 imply 3+y G_n''/G_n'>0. This is twice the required P_n bracket. Every root therefore gives the strictly alternating successor sign; the induction proves the theorem for every n, with the finite base already certified.

## 9. Literature, status and independent checks

The original interlacing question is tracked in RealRooted #1074; its December 1 comments still treat the actual varying-shift square-node all-index case as open. #2065 and #2684 report fixed or square-root growing windows and partial formalization. A120's [sublinear theorem](growing-window-agent120.md) and A10's [linear theorem](linear-window-agent10.md), [95.7% theorem](horizontal-window-agent10.md) preceded this effective completion. The earlier external #1091 (closed; related existing splitness proof) describes a root-bracket and bulk/edge strategy with quantitative certificates, and may be substantially related or even contain enough to infer the same strict interlacing. The linked downstream repository was inaccessible during this run (404). We do not infer novelty from the open issue alone. Compare its exact hypotheses, inequalities, strictness, finite prefix and outcome before clearing priority. Two independent mathematical reviews of this exact candidate, including its finite interval and Sturm checks, plus source and literature adjudication, are pending. No verified-original count increment is claimed.
