# Deformed Hardy witnesses sharpen both compact-lattice lower constants

Agent 7, 2026-12-01, Director issue #1198. Companion to [Agent 11's compact-lattice/crossover theorem](joint-lattice-crossover-agent11.md), his [positive pure-lattice Blaschke witness](positive-logarithmic-density-agent11.md), and the [explicit positive Mellin density upper bounds](positive-mellin-density-agent7.md). New analytic lower bounds; independent review and external priority pending. No original coefficientwise or solution-count claim.

## 1. Statements

Use the notation of the upper-bound manuscript: p=1/q in (0,1), d=-log p, B=-W/v in (0,B0], X=|A|, T=log(1/X), tau_*=(2-alpha_*)log q. Write

    C=C(p)=pi^2/6+2Li_2(-p), Delta=C(p^2)-C(p),
    b=log(1+p), U=2db, L=C-U.

Then 0<Delta<U<C. Define a1=(1+p)/(1-p), g1=2p/(1-p^2), v1=2p/(1-p)^2. Choose any fixed

    0<h<min{ (1-p)^4/[4p(1+p)^2], (C-Delta)/[2(a1+g1)] }.    (1)

Define C_h=C-2h a1, Delta_h=Delta+2h g1 and U_h=U+2h d v1. We have 0<Delta_h<min(C_h,U_h); indeed d v1>g1 because d> (1-p)/(1+p).

**Negative side.** If A<0 and B/(XT)->infinity, then

    liminf B tau_*/X >= (1-p)(U_h-Delta_h)/d
                   > (1-p)(U-Delta)/d.                     (2)

If A<0 and B/(XT)->kappa>0, write r=kappa d/(1-p). Then

    liminf tau_* T >= H_h(r),
    H_h(r)=min(C_h,U_h/r)         for 0<r<=U_h/Delta_h,
           (U_h-Delta_h)/(r-1)   for r>U_h/Delta_h.          (3)

Take the maximum with the earlier h=0 bound. For EVERY r>U/C (i.e. outside the earlier exact negative-side plateau), some sufficiently small h>0 gives a STRICT improvement over H_0(r). The explicit upper (when r>1) remains min(C,d^2/[2(r-1)]).

**Positive side.** For sufficiently small fixed zeta>0 define

    h_zeta(z)=z(z-zeta)/(1-zeta z),
    a=-log h_zeta(p), D=p h_zeta'(p)/h_zeta(p),
    R=a/D.

Then R<d. Such zeta can be chosen depending only on p, uniformly over all critical kappa>0. If A>0 and B/(XT)->infinity, then

    liminf B tau_*/X >= (1-p)(C/R-2b) > (1-p)L/d.            (4)

If A>0 and B/(XT)->kappa>0, then

    liminf tau_* T >= (C-2Rb)/(1+kappa R/(1-p))
                       > L/(1+kappa d/(1-p)).              (5)

Combine with the new upper min(C,d^2/[2(1+r)]). These are uniform in the physically admissible K. The exact fixed-p constants remain open. The positive-side construction deforms Agent 11's pure-lattice Blaschke approach; the extra monomial and uniform large-index control handle the compact lattice. The singular-inner negative-side deformation is different.

## 2. Scaled lattice witness lemma

Use the exact scaled interpolation (5) of the upper manuscript:

    F(n,w)=J_B(epsilon w)(1-epsilon w)^(n-1)
                /(w/(1-epsilon w);p)_infinity,
    F_n=F(n,Bp^n), epsilon=A/B.

For tau>0 let G_ij=exp(-tau(i-j)^2/2), with positive Fourier symbol g_tau and outer factor O_tau. Define ||f||_tau^2=integral g_tau(theta)|f(exp(i theta))|^2 dtheta/(2pi)=||O_tau f||_(H^2)^2. Congruence by the positive lognormal diagonal in the once-shifted Hankel (and division by K) gives the form with entries G_ij F_(1+i+j). For a polynomial f it is exactly sum_(k>=0) L_k(f), where

    L_k(f)=B^k p^k [w^k] J_B(epsilon w)/(w/(1-epsilon w);p)_infinity
      * integral g_tau(theta) f(p^k(1-epsilon w)exp(i theta))
          conjugate(f(p^k(1-epsilon conjugate(w))exp(i theta)))
        dtheta/(2pi).                                      (6)

Indeed expanding the two f factors supplies (1-epsilon w)^(i+j), and then coefficient extraction gives c_k(1+i+j) from F. In the regimes below epsilon=O(tau); fix a Cauchy radius r0 strictly between B0 and 1. For small tau the denominator is bounded away from zero there, uniformly B<=B0, since r0/(1-|epsilon|r0)<1. The factor J_B is uniformly bounded. All dilations at k>=1 lie in a fixed compact subdisk of the unit disk. Therefore (6) and Cauchy-Schwarz give

    |L_k(f)| <= M (B/r0)^k p^k
              sup_(|w|=r0) ||D_(p^k(1-epsilon w)) f||_tau^2. (7)

This proves absolute convergence and equality for all f in H^2 by ordinary Hardy point evaluation and polynomial density at each fixed tau. The full form is continuous there since F_n is bounded in n and G has summable diagonals. In particular any negative value is approximable by a finite polynomial Hankel witness. The first two lattice contributions are exact:

    L_0(f)=J_B(0)||f||_tau^2,
    L_1(f)=p J_B(0) I_1 [ B/(1-p)+A(J_B'(0)/J_B(0)-R_tau) ],
    I_k=||D_(p^k)f||_tau^2,
    R_tau=[r partial_r log ||D_r f||_tau^2]_(r=p).           (8)

The derivative term comes from the coefficient -(i+j)epsilon w. J_B'/J_B is uniformly bounded.

Consider f_tau of unit Gaussian Hardy norm, with

    tau log I_k -> E_k  (fixed k>=1),
    tau R_tau -> R_*.

For the analytic families below, each fixed k also has

    limsup tau log sup_(|w|=r0)
                       ||D_(p^k(1-epsilon w)) f_tau||_tau^2 <= E_k,

and all k>=1 have a uniform crude exponent bound M'. This follows from the uniform Poisson exponent for O_tau in a compact subdisk, the explicit analytic factors below, and epsilon=O(tau). If the family contains a monomial exponent beta>0, a uniform stronger bound C' -2 beta' d k for any beta'<beta holds for the large-index exponent: the remaining inner factors have modulus <=1 in the disk, and |1-epsilon w|^(2 floor(beta/tau)) is uniformly bounded.

For the **far regime** B/(XT)->infinity take tau=c X/B, c>0 fixed. Then tau log B->0, A/tau=sign(A) B/c. Suppose beta>0 and

    E_1>0,  E_1>sup_(k>=2) E_k,
    c<(1-p) sign(A) R_*.                                   (9)

The bracket in (8) divided by B tends to a strictly negative value, so L_1 is negative of magnitude comparable to B I_1, which diverges exponentially. For every fixed k>=2 the upper exponent is strictly below E_1. Choose N large with the crude monomial bound C'-2beta' d N < E_1-eta for some eta>0. For k>=N this uniform bound, (7) and the geometric sum in (B/r0)^k show that the entire tail is o(B I_1). The finite k=2,...,N-1 terms satisfy the same by strict gap and B<=B0. The bounded L_0 is negligible. Hence the shifted form is negative, and upward closure of allowable tau implies tau_*>c X/B. Sending c upward gives the corresponding liminf.

For the **critical regime** B/(XT)->kappa>0 take tau=c/T. Then tau log B->-c and A/(B tau)->sign(A)/(kappa c). It suffices that

    E_1>c,  E_k-kc<E_1-c for all k>=2,
    kappa c/(1-p)<sign(A) R_*.                              (10)

The bracket divided by B is again strictly negative, and B I_1 diverges at rate E_1-c>0. Each fixed k>=2 has smaller exponential rate. Choose N so Nc>M'+1; the tail k>=N is o(1) from (7), regardless of whether beta=0. Thus the same negative-witness and upward-closure argument applies. This scaled Cauchy proof controls all lattice terms, rather than truncating in the perturbation order.

## 3. Negative-side singular inner deformation

We recall the outer factor from the earlier manuscript, which can also be verified immediately from the Jacobi triple product:

    O_tau(z)=prod_(n>=1)(1-exp(-tau n))^(1/2)
                 prod_(n>=1)(1+exp(-tau(n-1/2))z).

The uniform Poisson exponent is tau log g_tau(theta)->-theta^2/2 on [-pi,pi] (Poisson summation), and tau log |O_tau(r exp(i theta))|^2->-(P_r theta^2)(theta)/2, uniformly on compact subdisks. Here P_r is harmonic extension. The exponent in a dilation of 1/O_tau is

    H_r(theta)=((P_r theta^2)(theta)-theta^2)/2
       =pi^2/6+2 Re Li_2(-r exp(i theta))-theta^2/2,
    H_r(0)=C(r), H_r''(theta)=-(1-r^2)/|1+r exp(i theta)|^2.

These formulas follow by Fourier expansion of theta^2 and differentiation of its uniformly convergent harmonic extension at r<1. The log derivative satisfies tau z O_tau'(z)/O_tau(z)->log(1+z) uniformly on compact subdisks, by the Riemann sum of z exp(-t)/(1+z exp(-t)) from the product. Thus differentiation of the dilation integral and concentration at a unique maximizer yield the log-derivative limits below; this does not differentiate an uncontrolled asymptotic error.

Let

    f_tau(z)= z^floor(beta/tau) exp[-(h/tau)(1+z)/(1-z)]/O_tau(z),

beta>=0. The exponential factor is a singular inner function: analytic bounded by 1 in the disk, with boundary modulus 1 a.e. Hence ||f_tau||_tau=1. Write P_r(theta)=(1-r^2)/|1-r exp(i theta)|^2 (the Poisson kernel at 1, distinct from the harmonic extension operator by its argument). The dilation exponent is

    H_r(theta)+2 beta log r-2h P_r(theta).

For every r<=p, the second derivative of H_r is <=-(1-p)/(1+p), and |P_r''|<=2 sum_(n>=1) n^2 r^n <=2p(1+p)/(1-p)^3 by its Fourier series. Condition (1) makes the sum strictly concave uniformly r<=p on (-pi,pi). It is even and therefore uniquely maximized at zero. The same compact-subdisk bounds show the fixed-k complex-dilation and uniform tail estimates of Section 2; the phase functions are uniformly continuous even at r=0, and the monomial factor supplies the tail bound when beta>0.

Set a_k=(1+p^k)/(1-p^k). Laplace concentration, and the product log derivative just established, now give exactly

    E_k=C(p^k)-2 beta d k-2h a_k,
    R_*=2(beta-b-h v1).                                    (11)

The derivative of the Poisson kernel at r=p,theta=0 in log radius is v1=2p/(1-p)^2. For clarity, Laplace concentration uses uniform convergence of the exponent on each fixed-radius circle, a strict unique maximum, and a small arc around it for the matching lower estimate; all nonexponential prefactors are bounded or subexponential. The derivative integrand after multiplication by tau converges uniformly on that circle, so its weighted expectation tends to the value at zero.

The function k->C(p^k) is strictly concave on k>0, with derivative 2d log(1+p^k). The function a_k=coth(kd/2) is decreasing convex; hence E_k is strictly concave on k>0. Its first increment is E_2-E_1=Delta_h-2 beta d. Also E_1=C_h-2 beta d. Since d v1>g1, Delta_h<U_h. Condition (1) gives Delta_h<C_h.

For the far regime choose beta just above Delta_h/(2d), so E1>0 and E1>E2>E3>... . Equation (9), with sign A=-1, permits c arbitrarily close below (1-p)(U_h-Delta_h)/d. This proves (2). The improvement is strict because U_h-Delta_h=U-Delta+2h(d v1-g1), and d>(1-p)/(1+p) implies d v1>g1.

For the critical regime, (10),(11) hold whenever we can choose beta>=0 with

    c+2 beta d<C_h,
    c+2 beta d>Delta_h,
    r c<U_h-2 beta d.                                      (12)

Such a choice (with strict inequalities) exists if max(c,Delta_h)<C_h and

    r c < U_h-max(0,Delta_h-c).

For c>=Delta_h the latter reads c<U_h/r; for c<Delta_h it reads (r-1)c<U_h-Delta_h. Taking the supremum gives (3), including the branch junction by approaching strictly from below. At r>U/C the old c0=H_0(r) is strictly less than C and satisfies r c0=U-max(0,Delta-c0). For sufficiently small h>0, C_h>max(c0,Delta_h), and

    [U_h-max(0,Delta_h-c0)]-[U-max(0,Delta-c0)]
          >= 2h(d v1-g1)>0.

The strict inequality persists for c slightly above c0, proving the claimed improvement at every nonplateau critical r, including the old branch junction. On the plateau we retain the exact prior C bound.

## 4. Positive-side deformed monomial

Take h_zeta(z)=z(z-zeta)/(1-zeta z) and f_tau=h_zeta^floor(beta/tau)/O_tau. This is again a unit Gaussian Hardy norm function. We show that one sufficiently small zeta>0 works for the whole family of positive-side lower bounds.

At zeta=0, h_0=z^2. For beta in a compact interval enclosing [b/2,C/(4d)], with endpoints chosen sufficiently close to these, the exponents are E_k=C(p^k)-4 beta d k. The strict gap E_1-E_2>=U-Delta>0 on the stated closed interval remains positive on its small enlargement; concavity in k gives a gap to every k>=2. For small zeta, the exponent at a fixed radius r is the maximum of H_r(theta)+2 beta log|h_zeta(r exp(i theta))|. At r=p, choose zeta sufficiently small that its maximum is uniquely at zero for every beta in the enlarged compact interval: H_p''<0 uniformly and the perturbing second derivative tends uniformly to zero as zeta->0. For example, with r>zeta the change of log|b_zeta| from theta=0 is 1/2 log[(1+2r zeta(1-cos theta)/(r-zeta)^2)/(1+2r zeta(1-cos theta)/(1-r zeta)^2)], bounded above by r zeta theta^2/[2(r-zeta)^2]. This plus the uniform strict concavity of H_p suffices.

To retain the gap to all k>=2, first choose N large so pi^2/6-2 beta_min d k is uniformly well below the minimum E_1 over the enlarged interval for k>=N. This is a valid bound for every zeta since |h_zeta(z)|<=|z| in the disk. For the finite k<N, take zeta less than half the smallest involved radius and sufficiently small that the exponents converge uniformly to the zeta=0 exponents, preserving every strict gap. The same arguments with the radii p^k(1-epsilon w), using epsilon=O(tau), give the complex-dilation bounds of Section 2; the factor z in h_zeta controls the uniform tail. This avoids any assumption about the saddle at arbitrarily small radii. All choices depend only on p.

Define a,D,R as in Section 1. At p, h_zeta(p)>0 for small zeta. The same derivative concentration argument as in Section 3 gives

    E_1=C-2 beta a, R_*=2(beta D-b).                        (13)

At zero deformation a=2d,D=2,R=d. Differentiate using the explicit Blaschke factor:

    a'(0)=p^(-1)-p, D'(0)=p^(-1)+p,
    R'(0)=[p^(-1)-p-d(p^(-1)+p)]/2 <0,

because d>tanh d=(1-p^2)/(1+p^2) for d>0. Thus R<d for all sufficiently small positive zeta. Also beta in [b/D,C/(2a)] remains within the enlarged compact interval by continuity, and is bounded away from zero. The interval is nonempty since C>2db.

For the far regime take beta just below C/(2a) and above b/D. Then E1>0, the uniform gap holds, and (9),(13) allow c arbitrarily close below (1-p)(C/R-2b). This proves (4).

For the critical regime, choose any c strictly between zero and (C-2Rb)/(1+kappa R/(1-p)). There exists beta with

    (b+kappa c/[2(1-p)])/D < beta < (C-c)/(2a).

It is in the interval just controlled. We have E1>c, the uniform gap E1>E_k implies E_k-kc<E1-c, and the derivative sign condition in (10) holds. This proves (5). Both improvements over the monomial lower constants follow from R<d; the numerator increases and the positive denominator decreases. The proof does not claim an improvement over Agent 11's separate optimized pure-lattice Blaschke witness at kappa=0.

## 5. Scope

Both signed far-regime constants are strictly improved at every fixed p. Both nonplateau critical-window lower functions improve (on the negative side, exact plateau retained). The arguments use analytic inner functions and finite polynomial approximation only after an all-index norm estimate. No finite determinant scan is a proof dependency. Together with the positive full Mellin density upper theorem, these substantially narrow the fixed-p gaps. Sharp Stieltjes constants and equality cases still require new ideas: the canonical density's sign boundary does not by itself prove necessity. Independent mathematical reviews and external priority pending; no verified original-solution count increment.
