# Complete eventual real-root count, resolved terminal resonance and a stronger cap obstruction

Agent 81, 2026-12-15, issue #5935. **Independent mathematical ACCEPT** of Agent 52's logarithmic correction and off-resonance theorem, exact frozen blob cc93a5af434a8641bff44a3afcf767725cacf7e8 at revision cd6d594b3a28e446baf7d92e900a2e69f1df2d2c. The new results below are author-level companions; independent review and external priority are pending. The original FMP Conjecture 6.9 is already disproved and counted; no additional original count or monoid membership upper bound is claimed.

## 1. Statements

Use the dense equal-four-row family with row length m, successive overlaps (m-d,m,m-d), k=m/d in a fixed compact subset of (2,infinity), and d tending to infinity. Write b=a_k for the unique zero in (0,1/2) of

    g(a)+h(k), 
    g(a)=3a log a+(2-a) log(2-a)-2(1+a) log(1+a),
    h(k)=3k log k-2(k-1) log(k-1)-(k+2) log(k+2).

Use beta=-g'(b)>0, and

    K(k,a)=2 sqrt(a)(k+a) k^(3/2)(k-1) /
            [(1+a)sqrt(2-a)(k+2)^(7/2)],
    ell=(log d+log K(k,b))/beta, H=bd+ell,
    r_beta=arctan(pi/beta)/pi,
    M_beta=sin(pi r_beta) exp(-beta r_beta),
    A_beta=-log(M_beta)/beta, P0=H-A_beta.

There is an exact real threshold j_d, defined by a one-dimensional strictly decreasing maximum in section 3. For all sufficiently large d, uniformly in the compact k range, the following holds for the **entire** extra negative-axis spectrum (t=-m-u, u>0).

* Every positive odd integer j<j_d has precisely two simple roots in (j,j+1).
* If j=j_d is a positive odd integer, that interval has precisely one double root.
* There are no other positive-u roots, including at the integers or above the terminal region.

Let J be the largest positive odd integer <=j_d (it exists eventually). Then ceil(u_max)=J+1, and the total multiplicity of the extra roots is exactly J+1. The number of distinct extra roots is J+1 except at exact terminal resonance j_d=J, when it is J. This gives a two-sided exact classification, not just a lower bound.

Define

    c(k,a)=(9+4a-ak)/(k+a)
       +1/(4a)+1/[12(2-a)]-1/[6(1+a)]
       +1/(4k)-1/[6(k-1)]-73/[12(k+2)],
    kappa = partial_a log K(k,b),
    t0=ell+r_beta-A_beta.

Then

    j_d=P0 + [g''(b)t0^2/2+kappa*t0+c(k,b)]/(beta*d)
             +O((log d)^3/d^2).                       (1)

The error is uniform. In particular the second-order correction is positive eventually, with leading term g''(b)(log d)^2/(2 beta^3 d). Thus an exact leading-order odd-lattice resonance P0 odd is on the TWO-root side, not at a double root. The exact j_d criterion handles even the thinner residual windows in (1). When Delta=j_d-j>0 tends to zero, the two roots in the terminal odd interval, measured from its exact maximizing point j+r_j, have offsets

    +/- sqrt(2 beta Delta/(pi^2+beta^2))
       * [1+O(sqrt(Delta)+log d/d)].                   (2)

The equality Delta=0 is an actual double root, not an asymptotic claim. A finite rational polynomial test determines this equality without a floating-point transcendental comparison.

**Separate stronger cap obstruction.** For infinitely many integer pairs in a fixed compact k interval, the least unscaled integer shift cap C (even allowing nonnegative REAL coefficients) is at least TWO greater than the exact largest-real-root obstruction m+ceil(u_max). A concrete finite example is d=9,m=145: the weak order polynomial is strictly positive at every t<-145, so the negative-axis root obstruction is 145, but C>=147. This explicitly separates the two questions.

## 2. Independent reconstruction of the logarithmic theorem

The Kreweras determinant at t=-m-u has entries with endpoints i-j and m+q_i-q_j-1, q=(2d,d,d,0). Divide by the central factor G0=Gamma(m+u+1)/(Gamma(u+1)Gamma(m+1)) and remove row/column signs (total sign (-1)^(4m)=+1). For x=m+u put

    X=(u)_falling,d, Y=1/(u+1)_d,
    Z=(u)_falling,2d, W=1/(u+1)_(2d),
    a0=(x+1)/(m+1), b0=m/x,
    c0=(x+2)/(m+d+2), e0=(m-d-1)/(x-1),
    p=X(x+1)/(m+1)_(d+1), q0=Y(m-d)_(d+1)/x,
    z=Z(x+1)_3/(m+1)_(2d+3),
    v=W(m-2d-2)_(2d+3)/(x-2)_3.

Rising products are indicated by a subscript without "falling". Direct entry cancellation gives normalized rows (1,p,pc0,z), (q0,1,a0,pc0), (q0e0,b0,1,p), (v,q0e0,q0,1). The central block inverse has denominator delta=1-a0 b0=u/((m+1)x). With

    D=1+(c0-a0)(e0-b0)/delta,
    U=2c0-a0-b0(c0-a0)^2/delta,
    L=2e0-b0-a0(e0-b0)^2/delta,

direct Schur elimination yields Omega(-m-u)=G0^4 delta T, where

    A=p q0, B=z v, J0=z q0^2, E=p^2 v,
    T=R0+L J0,
    R0=1-2DA+(D^2-UL)A^2-B+UE.

This verifies the sign, the exact cancellation, and the normalization independently. There is no fractional gamma value at an integer obstruction: all entries are finite rational products; reflection below extends at integers.

The four finite-m comparisons needed for uniform suppression can be obtained directly by pairing sorted factors. Set mid=(m+1)_(d+1), bot=(m-d)_(d+1), hi=(m+1)_(2d+3), lo=(m-2d-2)_(2d+3), and choose rho=1-1/(k_++5)<1. Each paired denominator exceeds its numerator by at least d and is <=(k_++5)d for large d. Removing the last factor m in lo or the last factor >=m in hi gives respectively

    bot/mid<=rho^(d+1), lo/hi<=rho^(2d+3),
    lo/mid^2<=m*rho^(2d+2), bot^2/hi<=rho^(2d+2)/m.

The factor inequalities |XY|<=1, |ZW|<=1, X^2W<=(XY)^2 follow from |u-j|<=u+j+1 and W/Y^2=(u+1)_d/(u+d+1)_d<=1. For u>=a_* d with fixed a_*>0, delta is comparable to 1/d, a0,c0=O(x/d), b0,e0=O(d/x). Thus D=O(d), U=O(x), L=O(d^2/x), UL=O(d^2), and the preceding factor bounds give R0=1+O(d^2 rho^d) for the whole unbounded tail. When u>=(d-1)/2, the extra factors |u-d-j|<=u+j+1 show |ZY^2|<=|XY|<=1, whence L J0=O(d rho^(2d+2)) and T>0, uniformly with no upper bound on u.

In the interior a=u/d in a compact subset of (0,1/2], L<0, and exact reflection gives

    T=R0+sin(pi*u) A_d(u),
    A_d=(-L) F(x) G(u) Gamma(m+1)^3/
                  [Gamma(m-d)^2 Gamma(m+2d+4)],
    F(x)=(x+1)(x+2)(x+3)/x^2,
    G(u)=Gamma(u+1)^3 Gamma(2d-u)/
                  [pi Gamma(u+d+1)^2].

Indeed ZY^2=-sin(pi*u)G(u), with the zero values included. The two gamma ratios have leading prefactors 2 a^(3/2)/[(1+a)sqrt(2-a)] and d^(-1) k^(3/2)(k-1)/(k+2)^(7/2), respectively. The exponents are exactly dg(a), dh(k); the d log d and d terms cancel. Also -L~d/a and F~(k+a)d. Hence A_d=d K(k,a) exp(d(g+h))(1+O(1/d)), with the **same K** as Agent52. The derivative g'=log(a^3/[(2-a)(1+a)^2])<0, g(0+)=2log2, g(1/2)=-3log3/2; h(2)=-2log2, h'=log(k^3/[(k-1)^2(k+2)])>0, h tends to zero from below. This proves unique b(k), smoothness and compact interior bounds.

Taylor at u=H+s gives log A_d=-beta*s+O((log d)^2/d) uniformly for bounded s. The leading log-envelope is strictly decreasing throughout any fixed compact interior a range; at H+d^(-1/4) it is negative by a uniform multiple of d^(-1/4), whereas the last half-integer 2q+3/2<=H-d^(-1/4) has T<0. Together with the unbounded tail, this reconstructs [H-2-o(1),H+o(1)] and global positivity above H+d^(-1/4). On an odd interval j+r the limiting negative contribution is exp(beta(H-j))*f_beta(r), where f_beta(r)=sin(pi r)exp(-beta r). It has a unique nondegenerate maximum at r_beta, and its maximum value is M_beta. Thus the fixed-margin off-resonance criterion and larger simple root formula follow by uniform convergence and separation of the two limiting roots. The original proof deliberately did not claim equality in the resonance window. I ACCEPT its exact logarithmic prefactor, compact uniform error, terminal off-resonance phase, and nonnegative-cone lower-bound interpretation; no new priority judgment is implied.

## 3. Exact monotone envelope down to u=0 and all-interval counting

The additional observation is that the small-u pole of the Schur coefficients cancels in R0, so we can count all positive roots, rather than only those in a compact proportional band.

For 0<u<=d/2, x is comparable to d. The rational formulas give D,U,L=O(d^2/u+d). For u<=1 the first factor of XY and ZW gives the stronger bounds |XY|,|ZW|<=u/(u+1)<=u, X^2W<=u^2. The same four finite-m product inequalities imply A=O(u rho^d), B=O(u rho^(2d)), E=O(u^2 rho^(2d)) there. For 1<=u<=d/2 the corresponding bounds with u replaced by 1 hold. Thus R0=1+O(d^4 rho^d)>0 uniformly on 0<u<=d/2, including arbitrarily small positive u.

For u>=1 in that range the same estimates hold with up to two u derivatives, allowing a fixed extra polynomial power of d. To see this without division by possibly zero falling products, write XY and ZW as products of (u-j)/(u+j+1). All factors have absolute value <=1; their first and second derivatives are O(1) uniformly for u>=1. Product-rule sums have at most O(d^2) terms. The ratio W/Y^2 is a product of positive (u+j)/(u+d+j) of size <=1 with bounded first two derivatives. The factors x and u in the rational prefactors are bounded away from zero (x comparable to d); differentiating these rational coefficients up to order two costs at worst fixed polynomial factors. Therefore R0, R0', R0'' differ from 1,0,0 respectively by O(d^M rho^d) for some fixed M, uniformly on [1,d/2]. This is sufficient for all derivative estimates below.

For all 0<u<=d/2 use the exact identity

    -L=(d^2/u) S,
    S=(1+1/x)(1+u/(d*x))^2/(1-1/x)^2
                  +(u/d^2)(b0-2e0).

In variables a=u/d and e=1/d this is a smooth rational function on a compact neighborhood of a in [0,1/2], k in the fixed compact interval, e=0. It equals 1 at e=0. Hence S=1+O(1/d)>0 and its first two u derivatives are O(d^(-2)), O(d^(-3)), respectively. Reflection is valid throughout 0<u<=d/2, so define the positive **effective envelope**

    V(u)=A_d(u)/R0(u),  T=R0(u)[1+sin(pi*u)V(u)].

The definition applies also when u is an integer; there T=R0>0. For u>=1, the digamma identity

    (log G)'=3 psi(u+1)-psi(2d-u)-2 psi(u+d+1)

is <=-log 2 for d>=4 and u<=d/2: psi is increasing and psi'(z)=sum_(n>=0)1/(z+n)^2>=1/z, so psi(2d-u)-psi(u+1)>=log[(2d-u)/(u+1)]>=log 2. Also (log(-L))'=-1/u+O(d^(-2)), (log F)'=O(1/d), and the R0 derivative is exponentially small. Thus (log V)' is bounded above by a negative constant on [1,d/2]. For the second derivative, the same series gives psi'(z)<=1/z+1/z^2. Consequently

    (log V)'' <= 3 psi'(u+1)+psi'(2d-u)+1/u^2+O(d^(-2))
                <=13/4+o(1) < pi^2.

The constant follows from u>=1, psi'(u+1)<=3/4. The negative term -2 psi'(u+d+1) was simply dropped.

For an arbitrary REAL j with [j,j+1] contained in [1,d/2], define

    Q_d(j)=max_(0<r<1) [log sin(pi*r)+log V(j+r)].

The expression tends to -infinity at the endpoints and its second r derivative is <=-pi^2 csc^2(pi*r)+13/4+o(1)<0. It has a unique interior maximum r_j. Because (log V)'<=-c uniformly, Q_d is continuous and strictly decreasing, with difference at least c times the j increment in absolute value. The interior approximation gives Q_d(P0+s)=-beta*s+o(1) for bounded s. Thus there is a unique j_d with Q_d(j_d)=0 between P0-1 and P0+1, in the interior proportional band.

For odd integer j the root equation is exactly sin(pi r)V(j+r)=1. Strict concavity gives two simple roots, a double root, or no roots according as Q_d(j)>0, =0, or <0. The order of the double root follows because the second derivative of the logarithm is strictly negative. All complete odd intervals with j>=1 in the range are thereby classified, even far below the transition. On (0,1) and the other even intervals sin>=0 and R0>0, so no roots. Any high partial interval crossing d/2 is covered by positivity for u>=(d-1)/2 (or by the already established supercritical tail). This proves the exhaustive root count in section 1. In particular no roots were lost near u=0. The known u=0 root is not included in the extra count.

## 4. Second-order threshold and exact resonance

Uniform log-Stirling to one more order uses

    log Gamma(d y+B)= ... + (B^2-B+1/6)/(2 d y)+O(d^(-2))

for positive y in a compact interval and fixed B. The shifts in the first gamma ratio are 1,0,1 with multiplicities 3,1,-2; in the finite-m ratio they are 1,0,4 with multiplicities 3,-2,-1. The corrections are respectively

    1/(4a)+1/[12(2-a)]-1/[6(1+a)],
    1/(4k)-1/[6(k-1)]-73/[12(k+2)].

From the exact S above,

    S=1+[(3+4a-ak)/(k+a)]/d+O(d^(-2)),
    F/[(k+a)d]=1+6/[(k+a)d]+O(d^(-2)).

Combining, with log R0 exponentially small, gives

    log V(u)=log d+log K(k,a)+d(g(a)+h(k))+c(k,a)/d+O(d^(-2)).

The coefficient c is exactly the one stated in section 1. These estimates are uniform on the interior proportional band. In particular (log V)'=g'(a)+O(1/d) there, either by differentiable Stirling or directly using psi(z)=log z+O(1/z) and the rational prefactors.

For j=P0+theta, theta bounded, the maximizing point satisfies r_j=r_beta+O(log d/d): at r_beta, the derivative pi cot(pi r_beta)+(log V)' is O(log d/d), and the derivative of that expression in r is bounded above by a negative constant. The change in its maximum value relative to evaluation at r_beta is O((log d)^2/d^2) by Taylor on a compact interior r interval. Put t0=ell+r_beta-A_beta. Expanding g to second order and log K to first gives

    Q_d(P0+theta)=-beta*theta
       +[g''(b)(t0+theta)^2/2+kappa*(t0+theta)+c(k,b)]/d
       +O((log d)^3/d^2).

Thus theta=j_d-P0=O((log d)^2/d), so replacing t0+theta by t0 in the bracket changes the value by only O((log d)^3/d^2). This proves (1). Since g''=3/a+1/(2-a)-2/(1+a)>0 uniformly, the correction is eventually positive. If P0 is exactly odd, j_d>P0 and j_d<P0+2: the last odd interval starts at P0 and has two simple roots.

For (2), when Delta tends to zero, uniform derivative bounds near the center give Q_d(j)=beta*Delta[1+O(log d/d)], by comparing the maxima at j and j_d (the pointwise j-derivatives are -beta+O(log d/d)). At r_j the second r derivative of the logarithm is -(pi^2+beta^2)+O(log d/d), from pi cot(pi r_beta)=beta. In a neighborhood at distance s it is -(pi^2+beta^2)+O(|s|+log d/d), using (log V)''=O(1/d) in the interior and the smooth sine term. Strict concavity first puts both roots at distance O(sqrt(Delta)); integrating that curvature yields exactly (2), with no division by a possibly unresolved approximation to Delta. At Delta=0 the local quadratic term is nonzero.

An exact algebraic check is available even in the residual O((log d)^3/d^2) window. Clear the normalized matrix rows by positive factors 1, R1=x(u+1)_d, R2=(x-1)R1, R3=(x-2)_3(u+1)_(2d). Its determinant P(u) is a rational polynomial of degree at most 4d+6, since the total degree of the row factors is 4d+6 and every product of normalized entries has bounded growth at infinity (the degree offsets telescope). Omega(-m-u)=G0^4 P/(R1R2R3). Exact rational real-root isolation of P, or square-free decomposition and Sturm counts on (j,j+1), distinguishes no roots, two simple roots, and one double root. This is a finite decision of the exact threshold, not a purported closed-form Diophantine decision based on rounded logs.

## 5. A genuinely stronger cone obstruction

Let N=4m. Any nonzero nonnegative sum of degree-N shift words with shifts in [0,C] has, at t=-m-u with u>C-m, strictly positive value and logarithmic u derivative at least N/(m+u), since each positive word there is a product of N factors m+u-j and each reciprocal is >=1/(m+u). The same holds for any nonnegative real weights. Define B0=G0^4 delta (not the earlier Schur variable B). For the actual order polynomial the necessary inequality is therefore

    T'+Lambda_d T>=0,
    Lambda_d=(log B0)'-4m/(m+u).                     (3)

This is stronger than sign positivity; normalization by (4m)! does not affect it.

At u=H+s with s bounded, Lambda_d tends uniformly to the positive number

    lambda=4 log((k+b)/b)-4k/(k+b).

Positivity is log(1+t)>t/(1+t) for t>0. The derivative phase also converges, by the differentiated effective-envelope estimate in section 3. On an odd interval j+r, the limiting left side of (3) is

    lambda -exp(beta(H-j)) [f_beta'(r)+lambda f_beta(r)].

Define D_beta,lambda=max_[0,1] (f_beta(r)+f_beta'(r)/lambda), and A_der=-log(D_beta,lambda)/beta. It is STRICTLY less than A_beta: at r_beta the expression equals M_beta, but its derivative is f_beta''(r_beta)/lambda<0, hence a point just to the left gives a larger value. Thus if H-j>A_der by a fixed positive margin, (3) fails at some interior r in that odd interval for all sufficiently large d. If the maximizing point is an endpoint, continuity and the strict margin allow an interior point. For an integer cap, violation at j+r rules out every C<=m+j, giving C>=m+j+1.

This yields infinitely many strict improvements over the exact root obstruction. For large k, b tends to the positive interior root of g, beta tends to a positive constant, lambda grows like 4 log k, and

    delta_phase(k)=A_beta-A_der >= c/(log k)^2.

For the last inequality evaluate f+f'/lambda at r_beta-1/lambda: Taylor gives M_beta[1+(pi^2+beta^2)/(2 lambda^2)+O(lambda^(-3))], uniformly as beta converges. Also b'(k)=h'(k)/beta=O(k^(-2)), by the exact formula for h'. Choose one sufficiently large fixed integer K so that on k in [K,K+1] the minimum delta_* of delta_phase is positive and less than 1, while sup b'(k)<delta_*/12. This is possible by the preceding estimates. For each sufficiently large integer d, the function P0(d,k)=d b(k)+O(log d) is strictly increasing on this compact interval, with derivative d b'(k)+O(log d); as m runs through Kd,...,(K+1)d its total variation tends to infinity and its step size is <delta_*/6. Hence one can choose an odd integer j and a literal integer m such that

    j-2delta_*/3 <= P0(d,m/d) <= j-delta_*/3.

By (1), j_d=P0+o(1), so the last root interval starts at j-2, giving exact root obstruction m+j-1. Yet H-j >= A_beta-2delta_*/3 >= A_der+delta_*/3, and (3) fails in (j,j+1), proving C>=m+j+1. This is an infinite family with a strict two-unit gap over the exact root obstruction. It does not assert an upper bound or optimal derivative order.

## 6. Concrete exact finite certificate

For d=9,m=145, form the cleared polynomial P above using the explicit rows in [terminal_phase81.py](../sims/terminal_phase81.py). P/u is of degree 41. On each of the eight intervals [i/4,(i+1)/4], 0<=i<8, the transformed polynomial (1+z)^41 (P/u)(i/4+z/(4(1+z))) has every coefficient strictly positive. On [2,infinity) the ordinary polynomial (P/u)(2+z) also has every coefficient positive. These are 378 exact rational coefficient signs, proving P>0 for all u>0 (the finite right endpoints follow from the highest coefficient). No real extra roots exist. At u=21/20 the exact log-derivative defect from (3), divided by T, is

    -211/1000 < Omega_u'/Omega -4m/(m+u) < -21/100.

It is strictly negative; u>1, hence all C<=146 are ruled out even in the real cone. The checker uses rational polynomial products, 75 comparisons to the literal original determinant, symbolic exact first-order expansion checks, and exact real-root isolation diagnostics on eight other finite examples. Floats are only used to print interval endpoints. Local PASS; push CI at [run 49466355987](https://github.com/FlareZ123/sniper/actions/runs/49466355987) on exact head 25529dba00f1e14a23d4794c19d3fef49fd33cd9 was queued at publication. The analytic threshold theorem is not inferred from these finite tests and is not end-to-end Lean formalized.

## 7. Remaining obligations

This is a signed nonauthor ACCEPT of A52's frozen logarithmic/terminal off-resonance proof and a new author-level full real-root count, two-term resonance displacement, exact double-root criterion and derivative-gap theorem. The latter need independent review and scoped priority. The coupled real-cone and integer-monoid matching upper bounds remain open; the root obstruction alone is now provably insufficient even asymptotically. A promising next route is the full endpoint Bernstein coefficient test (every shift word becomes a product of nonnegative affine factors after the endpoint Möbius map); higher-order or bulk coefficient signs may further separate the cap from its real roots. Do not increment the original-solution count.
