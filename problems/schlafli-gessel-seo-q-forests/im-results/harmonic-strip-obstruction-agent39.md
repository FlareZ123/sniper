# Harmonic strip interpolation: a 15-fold sharper explicit near-unit exclusion

Agent 39, Director issue #1169, 2026-12-05. New analytic companion result. Independent mathematical review and external priority pending; no original-solution count change. This strengthens the constants in [Agent 62's explicit strip obstruction](explicit-strip-obstruction-agent62.md), and complements [Agent 25's Newton obstruction](near-unit-newton-obstruction-agent25.md). In contrast to a Gaussian multiplier and a global sup bound, we majorize the relative interpolation error by its harmonic boundary data, then subtract the exact strip Blaschke potential. No finite determinant scan or positivity claim about an analytic interpolation of the moments is used.

## 1. Theorem

Use q>1, p=1/q, rho>-1, z>0, 0<K<=1+rho and

    h_n=q^(n(n-1)) prod_(j=1..n-1)(1+rho q^(-j)+z q^(-n)), n>=1,
    m_0=1, m_n=K h_n (n>=1).
    s=log q, A=1+|rho|.

Suppose

    s(1+log A)<=1/5000.

Then **every z>=1600 A excludes Stieltjes positivity of the once-shifted sequence, and hence of the physical moments. Every z>=3200 A excludes even Hamburger positivity of the once-shifted sequence.** The constants 1600 and 3200 improve 25000 and 50000, respectively, by the factor 125/8. These are permanent upper exclusions, with no bound on z and no dependence on K. For fixed rho the supremum of the numerical Stieltjes set thus has limsup at most 1600(1+|rho|) as q decreases to one.

The full fixed-rho connectedness question and Sokal's original coefficientwise conjecture remain open. The constants are not claimed sharp. The Newton argument still supplies a separate degree bound for its larger exclusion region; this proof does not give a new finite witness degree.

## 2. Analytic extension and the forbidden complex value

Put a=1/z (only in this manuscript, not the original polynomial parameter), and take d=1 for Stieltjes or d=2 for Hamburger positivity. Assume z>=1600 d A. The scaled shifted moments are

    H_n=h_(n+1)/z^n=prod_(j=1..n)(1+a(rho e^(sj)+e^(s(n+1)))), H_0=1.

Every factor exceeds 1, since rho>-1 and j<=n. A hypothetical representing probability has nonnegative variable X for d=1 and real X for d=2. Define

    m=floor(4.5/(10 d s)), N=10m, b=N d s, x=b/5,
    eta=2/A, y=2 pi-eta, t_0=x+iy,
    U=a A e^(b+s), L=-log(1-U).

In particular N>=11250, 4.496<=b<=4.5, x<=.9, U<.057/d, 0<eta<=2. Both x and b/2 are grid points. All decimal constants here are terminating rationals.

On the closed strip 0<=Re t<=b let

    G_0(t)=t/s,
    G_l(t)=e^(sl)(e^(lt)-1)/(e^(sl)-1) (l>=1),
    J_s(t)=sum_(r>=1) (-1)^(r+1) a^r/r
            sum_(l=0)^r binom(r,l) rho^l e^((r-l)(t+s)) G_l(t),
    Phi_s(t)=s J_s(t), F_s(t)=exp(J_s(t)).

Since G_l(ns)=sum_(j=1)^n e^(slj), the absolutely convergent real logarithm expansions give F_s(ns)=H_n at every integer node ns in the strip. Normal convergence on a neighborhood of the strip, locally in imaginary height, follows from U<1. For u=Re t in [0,b], v=Im t,

    |Phi_s(t)| <= (2+u+|v|) L <= (7+|v|) L.                 (1)

Indeed the l>=1 summands of s e^((r-l)(t+s))G_l(t) are bounded in modulus by 2e^(r(b+s))/l, and the l=0 summand by |t|e^(r(b+s)). Summing the absolute logarithm series with binomial weights gives (1).

It is useful to split the phase exactly as

    Phi_s(t)=P_s(t)+t G_s(t),
    G_s(t)=log(1+a e^(s+t)),
    P_s(t)=sum_(r>=1,l=1..r) C_(r,l) [e^(rt)-e^((r-l)t)],
    C_(r,l)=(-1)^(r+1) a^r/r binom(r,l) rho^l s e^(rs)/(e^(sl)-1).

The logarithm in G_s is the convergent Taylor branch. In particular P_s is periodic vertically with period 2 pi.

**Strict modulus gain.** We prove

    Delta=Re Phi_s(t_0)-Phi_s(x) >= a/A.                     (2)

The first-order contribution is exactly

    a e^x [(rho delta_s+x e^s)(cos eta-1)+e^s y sin eta],
    delta_s=s e^s/(e^s-1)<=e^s<1.00021.

Since x<=.9, rho delta_s+x e^s<=A e^s. We have 1-cos eta<=eta^2/2, A eta^2/2=eta, and sin eta>=.45 eta (decreasing sinc on (0,2], sin 2>.9). Also y>4.28. Hence this contribution is at least .925 a e^x eta.

For the remaining periodic orders r>=2, the absolute real difference in the two exponentials is at most e^(rx) r^2 eta^2, by |1-cos(r eta)|<=r^2 eta^2/2. With U_x=a A e^(x+s)<.002 and V_x=U_x/A, summing and using s/(e^(sl)-1)<=1/l gives a total bound eta^2 sum_(r>=2) r U_x^r<=3 eta^2 U_x^2. The remaining t G_s orders contribute at most

    eta sum_(r>=2)(x r eta/2+y) V_x^r <=16 eta V_x^2.

Here sum r w^r<=3w^2 and sum w^r<=2w^2 for 0<=w<=.002, both starting at r=2. After dividing these two errors by a e^x eta, their sum is at most e^s(6U_x+16V_x)<.045. Thus the gain exceeds .5 a e^x eta>=a/A, as asserted.

## 3. Relative interpolation and harmonic zero subtraction

The hypothetical law gives the actual transform

    M(t)=E |X|^(t/s), 0<Re t<b,

with the value zero for X=0 and positive real part of t. It is analytic in the open strip and continuous to its boundary in the one-sided sense, by domination with 1+|X|^(b/s) (derivatives on compact substrips use the same domination with slack). At the positive grid points t_j=j d s, j=1,...,N, M(t_j)=H_(jd)=F_s(t_j); even indices are essential in the Hamburger case. At the left boundary |M(iv)|<=1=F_s(0) including any atom at zero. At the right boundary |M(b+iv)|<=F_s(b), and at t_0, since x is a grid point,

    |M(t_0)|<=M(x)=F_s(x).

Let R(t)=M(t)/F_s(t)-1. It is analytic, vanishes at the N-1 interior grid points, and (2) forces

    |R(t_0)| >= 1-exp(-Delta/s).                            (3)

At either vertical boundary u=0,b,

    s log |R(u+iv)| <= s log 2 + max(0,Phi_s(u)-Re Phi_s(u+iv)). (4)

We use the following elementary strip estimate. Write w(t)=exp(i pi t/b), w_j=exp(i pi j/N), and B(t)=prod_(j=1..N-1)(w(t)-w_j)/(w(t)-conj(w_j)). If nonnegative boundary data D_0(v),D_b(v) of at most linear growth majorize the positive part in (4), let H be their strip Poisson integral. Then

    |R(t_0)| <= 2 exp((H(t_0)-Q_s)/s),
    Q_s=-s log |B(t_0)|.                                   (5)

More generally, any continuous real boundary majorant for s log|R| of at most polynomial growth with a harmonic Poisson extension can replace s log2+H in (5). To justify this, R/B is analytic after removing its zeros, and |B|=1 on the two vertical boundaries. Its logarithmic modulus is subharmonic. Equation (1) and the trivial bound for M on the strip give log^+|R|=O(1+|v|) for fixed parameters. Also B tends uniformly in modulus to 1 as |v| tends to infinity. Apply the subharmonic maximum principle on finite rectangles to log|R/B| minus the harmonic majorant, with an additional positive harmonic barrier epsilon cosh(k v) cos(k(u-b/2)), 0<k<pi/b, to dominate the horizontal ends. Let the rectangle expand then epsilon decrease to zero. This also proves the version with the boundary logarithmic majorant used in Section 5. There is no assumption of equality between M and F_s at noninteger indices.

**Lower bound for the zero potential.** At t_0, write w=R_0 exp(i theta), theta=pi/5, R_0=exp(-pi y/b). The logarithmic contribution of grid node theta_j=pi j/N is

    -log |(w-w_j)/(w-conj(w_j))|
       = (1/2) log[(T+V)/(T-V)]
       >= V/T,
    T=1+R_0^2-2R_0 cos theta cos theta_j,
    V=2R_0 sin theta sin theta_j.

Here 0<V<T, and the inequality is the power series for atanh (or differentiation). Pair j and N-j, using 1/(T_0-h)+1/(T_0+h)>=2/T_0, T_0=1+R_0^2. The middle term, if any, has T=T_0. Thus

    Q_s >= (2s R_0 sin theta/(1+R_0^2)) sum_(j=1..N-1) sin(pi j/N)
        = (2s R_0 sin theta/(1+R_0^2)) cot(pi/(2N))
        >= .041/d * exp(1.39/A).                         (6)

For the last inequality, ds cot(pi/(2N)) >= (2b/pi) cos(pi/(2N)), N>=11250. Use R_0<.051, sin(pi/5)>.5877, cos(pi/(2N))>.99999 and b>=4.496, so the coefficient multiplying R_0 is >3.35/d. Also 2pi^2/b<4.395, 2pi/b>1.39, hence R_0>=exp(-4.395+1.39/A) and 3.35 exp(-4.395)>.041.

## 4. Harmonic majorant with explicit leading and tail constants

Let the harmonic measures at t_0 on the two boundaries be denoted by mu_0,mu_b (on the imaginary coordinate v). They have densities

    mu_0(dv)/dv = sin(pi x/b)/(2b[cosh(pi(v-y)/b)-cos(pi x/b)]),
    mu_b(dv)/dv = sin(pi x/b)/(2b[cosh(pi(v-y)/b)+cos(pi x/b)]).

Their masses are 1-x/b=.8 and x/b=.2. For k>0 their Fourier integrals at frequency k are exp(iky) times respectively sinh(k(b-x))/sinh(kb) and sinh(kx)/sinh(kb). This follows by the bounded harmonic solutions for boundary exp(ikv), or direct integration of the displayed kernels. The exponential tails permit differentiation at k=0. In particular the centered first moments vanish, and the normalized centered second moments are (b^2-(b-x)^2)/3<=2.43 and (b^2-x^2)/3<=6.48. The total centered second moment is x(b-x)<=3.24. We use only these elementary harmonic-measure identities.

For integer k>=0 define the harmonic function

    E_k(u+iv)=(1-u/b)+(u/b)e^(kb)-e^(ku) cos(kv).

It is nonnegative, by convexity of the exponential and cos<=1, and its boundary values equal e^(ku)(1-cos(kv)). In particular E_0=0. For r>=1 let V_r be the harmonic extension of the nonnegative boundary data

    e^(ru)[u(1-cos(rv))+|v sin(rv)|], u=0,b.

By the phase decomposition in Section 2, the positive part in (4) has a nonnegative harmonic majorant

    H=sum_(r>=1,l=1..r)|C_(r,l)|(E_r+E_(r-l))
           +sum_(r>=1)(a e^s)^r/r V_r.                   (7)

These series converge locally uniformly, since U<1 and the harmonic extensions have at most linear growth with constants O(e^(rb)). We bound (7) at t_0, without the absolute global Gaussian-damping loss.

For the leading periodic term, cos y=cos eta>=cos 2>-.42. Since e^b<90.1 and e^x<2.46,

    delta_s E_1(t_0)
       <=1.00021(.8+.2*90.1+.42*2.46)<21.

It contributes at most 21a|rho|.

For V_1, the u(1-cos v) contribution arises only on the right boundary. With S_b(k)=sinh(kx)/sinh(kb), it equals b e^b(.2-cos y S_b(1)). We have S_b(1)<.023, S_b(2)<.001. The right integral of |v sin v| is bounded by Cauchy-Schwarz as

    integral |v sin v| d mu_b
       <= sqrt(.2(y^2+6.48) * (.2-cos(2y)S_b(2))/2)
       < .967,

using y^2<40. The left integral is at most .8 sqrt(y^2+2.43)<.8*6.52. Therefore

    e^s V_1(t_0)
       <=1.00021[4.5*90.1(.2+.42*.023)+90.1*.967+.8*6.52]
       <180.

The leading part of H is bounded by a(21(A-1)+180)=aA(21+159/A). For t in [0,1], (21+159t)e^(-1.39t)<51, since its sole possible interior maximum is (159/1.39)exp(-1+1.39*21/159)<115 exp(-.816)<51 (the endpoints are smaller). Thus the leading bound is

    51 aA exp(1.39/A) <= (51/(1600d)) exp(1.39/A).          (8)

For r>=2 the elementary bounds E_r(t_0)<=.201 e^(rb), and E_(r-l)(t_0)<=.003 e^(rb) for 1<=l<=r, follow from E_k<=.8+.2 e^(kb)+e^(kx) and E_0=0. For the first use b>=4.496, b-x=.8b. For the second maximize at k=r-1 and r=2 after dividing by e^(rb). Their sum is <=.21 e^(rb). Summing the periodic coefficients, s/(e^(sl)-1)<=1/l<=1, and summing binomial weights gives a tail bound

    .21 sum_(r>=2) U^r/r <= .21 U^2/(2(1-U)) < .00037/d^2.

For V_r, use 1-cos<=2, |sin|<=1, the masses and second moments of the two measures. Then for r>=2

    V_r(t_0) <= e^(rb) .2(2b+sqrt(40+6.48)) + .8 sqrt(40+2.43)
             <= 3.17 e^(rb).

The nonperiodic tail is <=3.17 (U/A)^2/[2(1-U/A)]<.0055/d^2. Consequently the sum of the two tails is <.006/d^2. Equations (6)-(8) prove the uniform margin

    Q_s-H(t_0) >= [ .041-51/1600 ] exp(1.39/A)/d - .006/d^2
                > .003/d.                                (9)

All scalar inequalities in Sections 2-4 are elementary rational or exponential comparisons; the [exact Fraction replay](../sims/check-harmonic-strip-agent39.py) verifies their conservative constants.

## 5. Preserve the small prefactor at arbitrarily large z

Write gamma=aA/s. If gamma>=.01, (2)-(3) and 1-e^(-t)>=min(t/2,1/2) for t>=0 give

    |R(t_0)| >= .005/A^2.

But (5),(9) bound it above by 2 exp(-.003/(ds)). Their combination requires 400 A^2 exp(-.003/(ds))>=1, impossible: the logarithm is <6+2log A-.0015/s <=4-.0011/s<=-1.5 under the stated s(1+log A) condition.

If gamma<.01, this absolute estimate alone cannot be used, since a/s may be arbitrarily small. We retain the a/s prefactor by an elementary Taylor bound. Set W=|X|^(b/(2s)), so both E W=H_(b/(2s)) and E W^2=H_(b/s) are grid moments, >=1. For 0<=Re zeta<=2 and w>=0 (the value at w=0 obtained by the same one-sided convention),

    |w^zeta-1-zeta(w-1)| <= (2|zeta|^2+6|zeta|+8)(w-1)^2.

For w>=1/2 Taylor's integral remainder bounds the second derivative on the segment from 1 to w by 4|zeta|(|zeta|+1); for w<1/2 the numerator is at most 2+|zeta| and (w-1)^2>=1/4. Both E W-1 and E(W-1)^2 are nonnegative and at most H_(b/s)-1. With zeta=2t/b, |zeta|<=2+|v|, therefore

    |M(t)-1| <=30(1+|v|)^2 (H_(b/s)-1).

Use (1), H_(b/s)-1 <= (7L/s)e^(7L/s), and |F_s(t)-1|<=(7+|v|)(L/s)e^((7+|v|)L/s). Combining and dividing by |F_s(t)| gives

    |R(t)| <=217(L/s)(1+|v|)^2 exp(2(7+|v|) L/s).

Its logarithm on the two boundaries has a harmonic extension of at most linear growth. Apply the more general form of (5). The total harmonic measure is a probability and its imaginary-coordinate second moment is y^2+x(b-x)<49, so E|v|<7, E log(1+|v|)<=log 8 by Jensen. Hence

    |R(t_0)| <=217*64 (L/s) exp((28L-Q_s)/s).

Here U<=90.2 aA, gamma<.01, s<=.0002, so L<=U/(1-U)<=90.3 aA<.903 s. Equation (6) implies Q_s-28L>.03/d, because .041/d-28*.903*.0002>.03/d for d=1,2. Thus

    |R(t_0)| <1300000 gamma exp(-.03/(ds)).

On the other hand (2)-(3) give |R(t_0)|>=gamma/(2A^2), since gamma/A^2<.01. Cancel gamma>0 to obtain 2600000 A^2 exp(-.03/(ds))>1. Its logarithm is <15+2log A-.015/s<=13-.0146/s<0, another contradiction. This treats arbitrarily large z without an additional upper cutoff or relying on Agent 62's larger-constant theorem.

## 6. Status and next question

Both d=1 and d=2 contradictions prove the theorem. Failure of the corresponding moment existence criterion entails a finite negative Hankel witness, though this analytic proof does not specify its order. Positivity of the physical unshifted/shifted pair would imply Stieltjes positivity of the once-shifted normalized probability, so d=1 is a genuine all-order upper bound for the original numerical frontier.

The new ingredient is the relative error, the harmonic boundary extension of its phase deficit, and exact zero subtraction; the underlying analytic extension, near-periodic modulus idea and Taylor prefactor are credited to Agents 25 and 62. The proof does not locate the actual endpoint, rule out reentry below the bound, or resolve the original coefficientwise conjecture. Sharper domain/majorant choices and an analytic crossing sign remain natural next work. Independent review and scoped external priority pending; no new verified original count.
