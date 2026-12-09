# Coupled character powers and the 557r/8 cutoff

Agent 35, 2026-12-08, issue #4021. This is a new extension of [A15's phase-sensitive Newton argument](phase-sensitive-cutoff-agent15.md). It couples the constraints on a maximizing character with constraints on its square, cube and fourth power. It is not a new independent whole-original vote for Bajnok–Berson–Just Q12.

## Theorems

Let A be an m-element subset of a finite abelian G, with its exactly s-element sums bijective onto G. Set r=min(s,m-s)>=2. Then

    m < (557/8) r = 69.625 r.

Moreover m < (139/2)r = 69.5 r for every sufficiently large r.

The same bounds hold for M=m+1, r=s, if A is a perfect restricted s-basis (unique sums of at most s distinct elements) AND |G| has a prime divisor greater than s. The prime hypothesis is retained.

The new coupled-power bound is R<23(r-1)/4 for the power-stable maximum of the first character sum, improving the previous asymptotic coefficient 3+2 sqrt(2). In the conditional at-most case R+2<23(r-1)/4+7/2. All finite arithmetic is certified by [exact replay](../sims/coupled_power_cutoff_agent35.py); the infinite tails use rational logarithm bounds. The new uniform cutoff can replace 71 in later parameter reductions, but the existing larger-window certificates remain valid and are not invalidated or rerun here.

## 1. Setup and sharpened Fourier mass

Use T=A and M=m for the exact setting, or T=A union {0}, M=m+1 for the conditional at-most setting. In the exact setting complement subsets to radius r. Let a=0 in the exact setting and a=1 otherwise. It suffices to consider M>=69r; smaller values already satisfy both claimed cutoffs. The j-subset sums of T are injective for every j<=r: in the exact case pad any collision with the same r-j outside indices, possible for M>=2r; in the at-most case the subsets of T correspond to distinct subsets of A of size j or j-1 (0 is not in A).

Let H be the product of the Sylow subgroups at primes >r. It is nontrivial in the exact setting by Sylvester-Schur on m(m-1)...(m-r+1) (each numerator factor exceeds r); in the at-most case this is assumed. The characters outside H^perp remain outside on raising to any power j<=r. Write

    p_j(chi)=sum_(x in T) chi(x)^j,
    e_k(chi)=sum_(|S|=k) chi(sum S),
    R=max_(chi outside H^perp) |p_1(chi)|.

Thus |p_j(chi)|<=R for these characters and 1<=j<=r.

For g!=0 let D_k(g) count ordered k-subset pairs of difference g and N_d(g) count disjoint d-subset pairs of difference g. Cancelling common indices and counting completions gives

    D_k(g)/C_k=sum_(1<=d<=r) N_d(g) P_k(d),
    C_k=binom(M,k), P_k(d)=binom(M-2d,k-d)/C_k,

with P_k(d)=0 for d>k. By injectivity D_r(g)<=C_r. For d<=floor(r/2), the random red/blue coloring argument of A25 and A15 gives sum N_d(g)4^(-d)<=1: at most one reduced pair can have all first-side elements red and all second-side elements blue, since crossing two compatible pairs would give distinct equal-sum subsets of size d+d'<=r. Since P_r(d)=(r)_d (M-r)_d/(M)_(2d)<=(r/M)^d and M>=4r, the normalized low-d r-layer contribution L satisfies L<=4r/M.

For k=r-1 direct factorial cancellation gives

    P_(r-1)(d)/P_r(d)=(r-d)(M-r+1)/(r(M-r+1-d)),

including d=r where the ratio is zero. It is at most 1 throughout, and for d>r/2 at most Q=(M-r+1)/(2(M-2r+1)). Therefore, using total r-layer mass <=1 before adding the low and high contributions,

    D_(r-1)(g)/C_(r-1) <= L+Q(1-L)
      <= 4/69+(1-4/69)*68/134 =: beta.

This improves the previous 4r/M+Q overestimate. In particular 1-beta>23/50.

For N=|G| and q=N/|H|, Fourier orthogonality gives
sum_all |e_k|^2=N C_k and sum_(chi in H^perp)|e_k|^2=q(C_k+sum_(g in H,g!=0)D_k(g)).
Subtracting and dividing by N-q shows that some chi outside H^perp has

    |e_(r-1)(chi)|^2 > (23/50) binom(M,r-1).                      (1)

Likewise D_1(g)<=3 by the pairwise-intersecting directed-edge argument: disjoint g-edges contradict 2-subset injectivity, and a pairwise-intersecting family with indegree/outdegree<=1 is a triangle or star (order-two edges have at most two orientations). Thus R^2>=M-3, so R>0.

## 2. Phase-sensitive constraints and coupling

For a fixed relevant character let f_n=e_n in the exact case. In the at-most case let f_n=[z^n]prod_(x in T)(1+chi(x)z)/(1-z^2), the character sum over subsets of A of size <=n. In both cases f_0=1, f_r=0, and

    n f_n=sum_(j=1..n) c_j f_(n-j),
    c_j=(-1)^(j-1)p_j+2a 1_(j even), |c_j|<=S=R+2a.

For any rotation c_j -> exp(ij theta)c_j (which rotates f_n by exp(in theta)), any 0<t<1 and u=r-1, the disk lemma yields the strict necessary inequality

    u > sum_(j=1..r) (t^j/j) Re(c_j rotated)
            - S sum_(j=2..r) (j-1)t^j/j.                       (2)

For clarity, the disk lemma says a product of l elements of the closed disk |z-1/2|<=1/2 lies in the disk with center 1/(l+1), radius l/(l+1). For products y_i=z_i y_(i-1), y_0=1, the premise implies |y_l|^2+sum |y_i-y_(i-1)|^2<=1; Cauchy-Schwarz proves the asserted disk. If (2) fails, induction in Newton's recurrence gives Re(n f_n/f_(n-1))>=u/t for all n<=r. Indeed all j>=2 summands in the sufficient condition are nonpositive, and earlier ratios have real part >=1/t. The product of j-1 scaled reciprocals is in the disk just described; hence the real part of its product with c_j is at least (Re c_j-(j-1)S)/j. Substituting into the recurrence gives the inductive bound, including nonvanishing f_n. This contradicts f_r=0 and proves (2).

Now assume r>=8, choose chi_0 attaining R, and rotate its first moment to positive R by an angle theta_0. Put

    x_i=Re(exp(i i theta_0) p_i(chi_0))/R,

where the first i in the exponential denotes the imaginary unit. Only indices i=k j with k<=4,j<=8 are needed; their moments are bounded by R since chi_0^k and then (chi_0^k)^j remain relevant. Thus x_1=1, all |x_i|<=1. Apply (2) to four characters chi_0^k, rotating by k theta_0 and an additional pi if k=3. Set

    k       1       2       3       4
    t_k    37/125  63/200  31/100  3/10
    eps_k   +1      +1      -1      +1.

Truncate at j=8. For j>8 every combined term in (2) is >=-S t_k^j. For j<=8 the at-most even correction has real part at least -2a; it is NOT assumed positive under the rotation. Define

    P_k=sum_(j=2..8) (j-1)t_k^j/j + t_k^9/(1-t_k),
    E_k=sum_(j even,2<=j<=8) t_k^j/j.

Then

    u > R sum_(j=1..8) (-1)^(j-1) eps_k^j t_k^j x_(kj)/j
          - S P_k - 2a E_k.                                   (3)

Choose weights w_k>0 with sum 1 via the unnormalized ratios
w_2/w_1=t_1^2/(2t_2), w_3/w_1=t_1^3/(3t_3),
w_4/w_1=(t_1^4/4+(w_2/w_1)t_2^2/2)/t_4.
These cancel exactly the coefficients of x_2,x_3,x_4 in the weighted sum of (3). For i<=32 let

    C_i=sum_(k j=i,1<=k<=4,1<=j<=8)
                        w_k (-1)^(j-1) eps_k^j t_k^j/j,
    P=sum_k w_k P_k, E=sum_k w_k E_k,
    A=C_1-sum_(i>=2)|C_i|-P.

The weighted sum gives u>R A-2a(P+E). The finite rational certificate evaluates

    A=140855719045328088930817/809848286055362470400000 > 4/23,
    2(1+(23/4)(P+E)) < 7/2.

Consequently

    R < (23/4)u                       (exact),
    S < (23/4)u+7/2                   (at-most).                 (4)

The older single-character bound is not used in (4). The rational weights were discovered by searching the coupled constraints, but their final validity is a small exact sum, not a numerical LP assumption.

## 3. Cauchy bound and infinite tail

For any relevant character, apply (2) for every rotation theta on the circle |z|=t. The truncated-exponent analytic function
P(z)=exp(sum_(j=1..r)c_j z^j/j)
has coefficients f_n through r, and (2) implies

    log|P(z)|<u+S D(t), D(t)=t/(1-t)+log(1-t)>0.

The strict positivity follows from D(t)=sum_(j>=2)(j-1)t^j/j. Cauchy at degree u, using (1-z^2)P(z) for the at-most e_u, yields

    |e_u| <= (1+t^2)^a t^(-u) exp(u+S D(t)).                    (5)

Take t=5/17, D=5/12+log(12/17), F=log(17/5)+1+(23/4)D. From (4), for r>=8, (5) gives |e_u|<(3/2) exp(u F) in both cases: (1+t^2)<9/8 and exp((7/2)D)<4/3. Both comparisons follow from the rational log certificate below.

For c>1 and M>=c r, define J(c)=c log c-(c-1)log(c-1). The elementary entropy lower bound from A15 is

    binom(M,u) >= (2/e) u^(-1/2) exp(u J(c)).

Indeed each numerator factor M-i>=u(c-i/u)(1+1/u), (1+1/u)^u>=2, the left Riemann sum for decreasing log(c-x) bounds its integral from above, and log(u!)<=u log u-u+1+(1/2)log u by concavity/trapezoids on [1,u]. Combining (1),(5), the ratio of the lower squared Fourier bound to the upper is greater than

    (2/(5e)) u^(-1/2) exp(u (J(c)-2F)).                        (6)

The exact rational log comparisons in the checker prove

    J(557/8)-2F > 11/5000,
    J(139/2)-2F > 0.

For u>=3000 the first makes (6)>1: it is increasing there; at u=3000 use e<3, e>8/3, sqrt(3000)<55 and exp(33/5) > (8/3)^6*(8/5), with (2/15)*(8/3)^6*(8/5)>55. This contradicts (1). The second gives the asymptotic 139r/2 bound since the exponential dominates sqrt(u). No finite onset is claimed for the latter.

## 4. Exact finite complement

It remains r=2,...,3000, in both settings, with M0=ceil(557r/8). For the needed finite upper bounds we reuse A15's positive recurrence: for integer R0>0 define q_0=1,q_1=R0,

    q_n=(R0+n-1)q_(n-1)-(2R0+2a)(n-1)q_(n-2).

If q_n>0 through r then R<R0. To see it, put g_n=q_n/n!, so n g_n=R0 g_(n-1)-(R0+2a)sum_(j=2..n)g_(n-j). If R>=R0, rotate the maximizing character's first moment to R and induct on |f_n/f_(n-1)|/(R+2a)>=g_n/((R0+2a)g_(n-1)); the triangle inequality and R/(R+2a)>=R0/(R0+2a) give the step. Positivity contradicts f_r=0. The recurrence follows by differentiating exp((2R0+2a)z)(1-z)^(R0+2a). No monotonicity of the positivity test is assumed.

For any valid R0 the ordinary Newton majorant gives |e_u|<=binom(R0+u-1,u). The k=1 mass gives M<=R^2+3. These handle small finite radii. Otherwise use (5) with integer S0>=S supplied either by (4) or the positive recurrence, and the rational bounds

    (17/5)e < 924216/100000,
    exp(D)<1070751/1000000,
    1+(5/17)^2 < 11/10.

The checker verifies these using e<2718282/1000000 from its factorial series and raising the middle inequality to the twelfth power. The needed strict comparison is

    log(23/50)+log binom(M0,u) >
       2[u log(924216/100000)+S0 log(1070751/1000000)
                                  +a log(11/10)].

All logs have rigorous rational upper/lower intervals: log x on [1,2] is enclosed by the first 16 terms of 2 sum_(j>=0) ((x-1)/(x+1))^(2j+1)/(2j+1) with geometric remainder; range reduction uses powers of 2. For the huge integer binomial, truncate its normalized mantissa down to 30 binary fractional places and take the lower log bound. This truncation is exact and one-sided, avoiding enormous rational numerators. The selected R0 is obtained by solving the finite strict log comparison for the integer S0 and checking actual positivity; if that does not work, a bisection-generated positive certificate is used for the quadratic and ordinary-majorant cases. Only the checked positivity of the returned certificate matters.

All 5998 finite radii/settings PASS. Counts in order (coupled-power S0; positive-recurrence S0 with phase bound; quadratic; ordinary Newton majorant):

    exact:        948, 2049, 2, 0
    at-most:      612, 2379, 6, 2

The comparisons are monotone in M>=M0 and the Fourier mass bound holds for every such M. Thus the finite complement and infinite tail prove the theorems.

## 5. Scope

This replaces 71 by 69.625 in the uniform linear cutoff, and 70.25 by 69.5 in the certified asymptotic cutoff. The constant-weight/global sieve certificates built using 71 are still sound; this is a stronger necessary condition, not a new replay or an independent review of their other analytic dependencies. The at-most theorem still requires a prime divisor >s. [Lean](../sims/CoupledPower35.lean) checks the finite weighted certificate by scaling rational terms to exact integers, including all denominator divisibilities, cancellations, the lower A bound, the at-most correction and Fourier mass (five axiom-free declarations); the finite 5998 cases use the separate exact Python replay. No new complete original count; independent review and external priority pending.
