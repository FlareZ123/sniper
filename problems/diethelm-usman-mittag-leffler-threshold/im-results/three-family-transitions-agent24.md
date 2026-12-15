# Three complete real-zero pair-transition sequences and their strict interlacing

Agent 24, 2026-12-15. Analytic companion to [the E_(a,2) transition theorem](phase-transition-agent24.md) and [the 2024 conjectures](full-2024-conjectures-agent24.md). This extends the exact phase-transition mechanism to E_(a,1) and E_(a,a) on the **whole** 1<a<2, including the resonant interval a<3/2. It establishes ordering across the three families. This is a new complete theorem within the dossier, not an additional original-problem count absent explicit source-scope and novelty review.

## Statement
For b=1 or b=a, the function E_(a,b)(-t^a) always has precisely one simple first zero in its initial partial positive cosine lobe. For each later positive lobe j>=1 there is a unique birth parameter a_j^(b) in (1,2). That lobe has no root for a<a_j^(b), exactly one double root at equality, and exactly two simple roots for a>a_j^(b). Every birth is a nondegenerate fold. The birth sequence is strictly increasing to 2. Thus, counting multiplicity, the number of real zeros of E_(a,b)(z) is

    1 + 2 #{ j>=1 : a_j^(b) <= a }.

For b=2 use the negative-lobe births a_j^(2) in the preceding manuscript (with first a_1^(2)=a_c); the count has no initial +1. For each j>=1,

    a_j^(a) < a_j^(1) < a_j^(2).

Index j counts full later positive lobes for b=1,a and full negative lobes for b=2. This is not a relabeling of individual zeros across a double root.

Put p=1 for b=2, p=2 for b=1, and p=3 for b=a, and K=Gamma(p) (K=1,1,2 respectively). As j tends to infinity,

    2-a_j^(b) = [2/(pi^2 j)] *
       [(p+1) log j - log log j
        + log((2pi)^(p+1) pi/(4 K (p+1))) + o(1)].

Equivalently, if delta=2-a and L=log(1/delta), the multiplicity-counted real-zero number satisfies

    N_b(a) = [4/(pi^2 delta)] *
       [(p+1)L + p log L + log((4(p+1)/pi)^p/K) + o(1)].

The three constants in the birth formula are respectively log(pi^3/2), log(2pi^4/3), and log(pi^5/2). The three constants in the count formula are log(8/pi), log((12/pi)^2), and log((16/pi)^3/2).

## 1. Normalization and lobe structure
Write theta=pi/a, s=pi-theta, w=sin(theta)=sin(s)>0, d=-cos(theta)=cos(s)>0, q=pi/a^2, A=a(-sin(pi a))/(2pi), and

    D(u)=1+2u^a cos(pi a)+u^(2a).

For b=1 or b=a, set kappa=0 or 1 respectively. The same Laplace inversion as in the previous manuscript, with transform z^(a-b)/(1+z^a), yields

    F_b(t)=t^(b-1) E_(a,b)(-t^a)
    (a/2)e^(d t)F_b(t)=cos(z)-H(a,t),

where z=wt for b=1 and z=wt-s for b=a, and

    H(a,t)=A e^(d t) integral_0^infty e^(-ut) u^(a-1+kappa)/D(u) du.

Indeed the conjugate poles exp(+-i theta) contribute the cosine with phase wt+(1-b)theta; the jump of z^(a-b)/(1+z^a) across the negative real axis gives the negative cut above. The density is strictly positive. For t>0 all differentiations below are justified by exponential domination at infinity, local power-log integrability at zero, and D>0 for 1<a<2. The cut is integrable at t=0 (tail u^(-a-1+kappa), exponent < -1); H extends continuously there. Evaluating the formula at zero gives H(a,0)=1-a/2 for b=1, and H(a,0)=d for b=a, hence H(a,0)<1 in both cases. Also

    H_tt(a,t) = A integral e^((d-u)t) (d-u)^2 u^(a-1+kappa)/D du > 0.

On a full positive lobe z in [(2j-1/2)pi,(2j+1/2)pi], j>=1, the function G=cos(z)-H(a,t(z)) is strictly concave, negative at both endpoints. Outside the positive cosine intervals it is strictly negative. The initial partial positive lobe has z from 0 to pi/2 for b=1, and from -s to pi/2 for b=a. For b=1, G(0)=a/2>0; for b=a, G(0)=0 but G(t)>0 for small positive t by E_(a,a)(0)=1/Gamma(a)>0. At its right endpoint G<0. Strict concavity gives exactly one positive crossing, with negative derivative and hence a simple root. All other real roots are in the full positive lobes and each such lobe has at most two, counting multiplicity. A zero at its unique maximum has exact multiplicity two, since G_zz<0 there.

For each fixed a<2, H(a,t) tends to infinity as t tends to infinity: integrate only 0<u<d/2 to get a positive constant times exp(d t/2). Hence only finitely many full lobes can have roots.

## 2. Sharp moment bound, including the resonance a<3/2
Write M for the expectation of u under the probability density proportional to e^(-ut) u^(a-1+kappa)/D(u). Integrating the derivative of u^(a+kappa)e^(-ut)/D(u), whose boundary terms vanish for t>0, gives

    t M = a+kappa - E[u D'(u)/D(u)].

For 3/2<=a<2, cos(pi a)>=0 and D' >=0, so t M <= a+kappa.

For 1<a<=3/2 put phi=pi(a-1) in (0,pi/2], k=cos(phi), h=sin(phi)>0, x=u^a. Then D=1-2kx+x^2 and

    -u D'/D = a * 2x(k-x)/(1-2kx+x^2)
             <= a (1/h-1).

The inequality is exact for every x>=0: after multiplying by hD>0 the difference is

    (1+h)x^2 - 2 k x + (1-h) >= 0,

a perfect square because k^2=(1-h)(1+h). Thus

    t M <= kappa+a/h.                                  (1)

This controls the resonant peak without approximating it. Also s=phi/a, so 0<w=sin(s)<=h, d w<=1/2, and w^2<=3/4 on this parameter interval.

## 3. Strict decrease of the normalized cut on every full positive lobe
Use the phase variable z fixed in a full positive lobe, and t=y/w, where y=z (b=1), or y=z+s (b=a). Then w'=q d, d'=-q w, and s'=q. Therefore t'=-q d t/w for b=1, and t'=q(1-dt)/w for b=a.

At fixed u the logarithmic parameter derivative of R=u^(a-1+kappa)/D is

    partial_a log R =
      [(1-u^(2a)) log u + 2pi u^a sin(pi a)]/D < 0.

The first term is nonpositive on either side of u=1, the second is strictly negative. Differentiating log H(a,t(a)) and retaining this negative expectation gives the upper bounds

    b=1:  d_a log H <= A'/A + (q/w)(-t + d t M);
    b=a:  d_a log H <= A'/A + (q/w)(-t + d + M(dt-1)).

To prove strict negativity multiply both by w^2/q>0. The b=1 bound becomes

    -y + d w t M + (w^2/q) A'/A,

and b=a is bounded above by

    -y + d w + d w t M + (w^2/q) A'/A,

using M>=0. For a<=3/2,
A'/A=1/a+pi cot(phi), and

    (w^2/q) A'/A = a w^2/pi + a^2 w^2 cos(phi)/h
       <= 3/8 + 9/8 = 3/2,

using pi>3, w<=h, h cos(phi)<=1/2, a<=3/2, w^2<=3/4 (the first inequality is strict). From (1), the b=1 positive moment term is at most a<=3/2. In b=a, the sum d w + d w t M is at most 2 d w + a <=5/2. Thus the respective total positive contributions are at most 3 and 4, both less than y>=z>=3pi/2>4.5.

For a>=3/2, A'/A<=1/a, so (w^2/q)A'/A<=a/pi<2/3. Here tM<=a+kappa, so the positive moment contribution for b=1 is <=a/2<=1; for b=a the combined terms are <=(a+2)/2<=2. Again y>=3pi/2. These bounds prove the desired strict decrease for every a in (1,2), on every full positive lobe. In particular partial_a G>0 at fixed phase, not just at a double root.

## 4. Unique ordered nondegenerate births
Fix a full positive lobe j. Its maximum G is continuous in a and strictly increasing by section 3 (evaluate the maximizer at the smaller parameter in the function at the larger). As a approaches 2, the cut tends uniformly to zero on this fixed compact phase interval by dominated convergence (A tends to zero and t stays bounded away from zero), so the maximum tends to 1. As a approaches 1 from above, the cut tends to infinity uniformly on this lobe. To see the latter, let eps=a-1. For eps<=1/2, A>=eps/pi by sin(pi eps)>=2eps; d>=1/2. Integrate over u<=1/t, where D<=4 and e^(-ut)>=e^(-1), to obtain

    H >= [eps/(4pi e (a+kappa))] e^(t/2) t^(-(a+kappa)).

On a fixed positive lobe, t is bounded above and below by positive multiples of 1/eps as eps tends to zero, since w=sin(pi eps/a)~pi eps. The displayed lower bound tends uniformly to infinity. Thus the maximum crosses zero at exactly one parameter a_j^(b). At equality the interior maximizer is an exact double zero; on either side the strict-concavity sign pattern gives zero or two simple roots. No hidden other real roots exist by section 1.

At the j-th birth, the cut at its double root is H=cos(z)<=1. At every earlier full positive-lobe center the time lies strictly between 0 and this double-root time. Strict convexity and H(0)<1 give H<1 there; hence all earlier lobes have positive maximum and were born strictly earlier. For fixed a<2 there are finitely many occupied lobes, so the strictly increasing birth parameters tend to 2.

Nondegeneracy follows from G_zz<0 and partial_a G>0 at the birth (all at fixed phase). The implicit function theorem first solves G(a,z)=0 for a as a function of z near the double root: its first derivative is zero and its second derivative is -G_zz/G_a>0. Taylor then yields the two local branches z=z_c +- sqrt(2G_a/(-G_zz)) sqrt(a-a_j)+o(sqrt(a-a_j)). The change between t and z is smooth with positive z derivative, so the time roots have the same nondegenerate square-root law. The transformations to z_original=-t^a preserve multiplicity. For b=1 the lower phase branch strictly decreases after each birth, by strict cut decrease and the left crossing; t=z/w also strictly decreases at fixed phase because w'>0, so every later lower time branch strictly decreases. No assertion about monotonicity of the first partial-lobe zero or the b=a time branch is needed.

## 5. Strict interlacing of the three birth sequences
The termwise derivative identities on t>0 are

    d/dt [t E_(a,2)(-t^a)] = E_(a,1)(-t^a),
    d/dt E_(a,1)(-t^a) = -t^(a-1) E_(a,a)(-t^a).

At the j-th b=2 birth the function F_2 is zero at a strict nondegenerate minimum. Its derivative F_1 is strictly positive immediately to the right. The b=2 negative lobe has wt in [(2j-3/2)pi+theta,(2j-1/2)pi+theta], contained in ((2j-1)pi,(2j+1/2)pi) for theta in (pi/2,pi). Within this interval the only possible full positive cosine lobe of F_1 is j. Since F_1 is positive there, that lobe is already strictly occupied, so a_j^(1)<a_j^(2).

At the j-th b=1 birth, F_1 has a strict nondegenerate maximum zero and F_a=-F_1' is positive immediately to the right. Its phase wt-s for points within the b=1 j-th lobe lies in ((2j-1)pi,(2j+1/2)pi), since s in (0,pi/2). Again the only positive cosine lobe possible is j, so a_j^(a)<a_j^(1). Both comparisons are strict; equality would give no positive interior value at the birth.

## 6. Sharp asymptotics
For b=1,a at the j-th birth write a=a_j, delta=2-a, z_j the double-root phase, t_j the corresponding time. Since a_j approaches 2, z_j=2pi j+O(1) and t_j~2pi j. At the maximum G=G_z=0, H=cos(z_j) and -sin(z_j)=H_z=(d-M)H/w. The a>=3/2 moment bound implies M=O(1/t_j); d tends to zero, H<=1 and w tends to 1. Hence sin(z_j) tends to zero and z_j-2pi j tends to zero (the phase is in the positive lobe). In particular H tends to 1.

Changing variable v=ut_j in the cut integral and using D>=1 for a>=3/2 gives

    integral e^(-ut_j) u^(a-1+kappa)/D(u) du
      = t_j^(-(a+kappa)) [Gamma(2+kappa)+o(1)].

Indeed D(v/t_j) tends to 1 at each fixed v, and v^(a-1+kappa) e^(-v) has an integrable common majorant as a tends to 2. Put p=2+kappa, K=Gamma(p). As A~delta and d~pi delta/4, set Y=d t_j. Taking logarithms of H->1 gives

    Y + log Y = (p+1-delta) log t_j + log(pi/(4K)) + o(1).

The right side tends to infinity, so Y tends to infinity and is O(log t_j); hence delta log t_j=o(1), and Y~(p+1)log t_j. Substituting log Y=log log t_j+log(p+1)+o(1),

    Y = (p+1)log t_j - log log t_j
         + log(pi/(4 K (p+1))) + o(1).

The expansion d=pi delta/4+O(delta^2) and Y=O(log t_j) imply delta^2 t_j=o(1). Since w=1+O(delta^2), t_j=2pi j+O(1)+O(j delta^2)=2pi j+O(1). Thus replacement by 2pi j incurs only o(1) inside the bracket and gives the announced birth formula. The same proof for b=2 uses positive cut density u^(a-2)/D, negative lobe center and p=1,K=1, as in the earlier manuscript.

Finally for a=2-delta let J be the number of occupied full lobes. The strict sequence and birth asymptotic squeeze delta between the J-th and (J+1)-th birth deficits. Consequently

    delta J = (2/pi^2) [(p+1) log J - log log J
                        + log((2pi)^(p+1) pi/(4K(p+1))) + o(1)].

First J~2(p+1)L/(pi^2 delta), L=log(1/delta), then log J=L+log L+log(2(p+1)/pi^2)+o(1). Substitute back, multiply by 2, and add the initial one for b=1,a (absorbed by the o(1)/delta scale). This proves the claimed three-term count asymptotic.

## 7. Direct proof for b=2 on the whole interval; no threshold theorem needed
The sharp moment bound also gives a self-contained construction of the b=2 birth sequence, removing the appeal to the previously known threshold theorem in the earlier manuscript. For b=2 the normalization is G=cos(z)+H, z=wt-theta, and the density in H is u^(a-2)/D. Equivalently use kappa=-1 in the moment formulas. At zero H(0)=d, G(0)=0, and the right derivative in time is a/2>0 because F_2(t)=t+o(t) and the normalization is smooth. Throughout the initial negative partial lobe (-theta<=z<=-pi/2), G is strictly convex, hence positive for t>0 there. No real roots can occur outside the full negative lobes because H>0.

For fixed z>=pi/2, let y=z+theta and t=y/w. Then t'=-q(1+d t)/w. The same negative parameter derivative of R gives

    (w^2/q) d_a log H
      <= -y - wd + w M(1+dt) + C,
    C=(w^2/q) A'/A.

For a<=3/2, the sharp moment bound with kappa=-1 is tM<=a/h-1, h=sin(pi(a-1)). Inserting this yields

    -y - 2wd + (w^2/y)(a/h-1) + a wd/h + C
      <= -y + a w/y + a d + C.

Here w<=h, 0<d<=1, a<=3/2, and C<=3/2 as already proved. Also y>=pi/2+2pi/3=7pi/6>7/2. Therefore the positive part is at most 3/7+3=24/7<7/2, proving strict negativity. For a>=3/2, tM<=a-1<=1, C<=2/pi<2/3 and y>=pi. Consequently the original bound is at most -y+w^2/y+C<=-y+1/y+2/3<0. This proves strict decrease at fixed phase on every full negative lobe for all 1<a<2.

The full negative-lobe minimum G is thus strictly decreasing in a. As a approaches 1 the cut tends uniformly to infinity on any fixed full negative lobe, by the same small-u lower bound in section 4 with exponent a-1; as a approaches 2 it tends uniformly to zero. The minimum crosses zero uniquely, with G_zz>0, G_a<0 at the birth. The first minimum is therefore precisely the existence threshold, derived directly rather than assumed. The order of all births follows by H(0)=d<1 and strict convexity as before. This completes a single self-contained all-parameter construction for all three families.

The algebraic sharp inequality in section 2 is kernel-checked over a general ordered field in [Resonance24.lean](../sims/Resonance24.lean), immutable blob e0e00687d218022362d589bce53b61528c7d4e44, Lean 4.36.0-rc2, only propext, Classical.choice and Quot.sound. The formal theorem `density_bound` is exactly the cross-multiplied inequality h*2x(k-x)<=(1-h)D under h>0 and h^2+k^2=1. The probability/integration and trigonometric identification steps remain analytic.

## Scope and next review
Hanneken, Achar and Vaught (2013), doi:10.1155/2013/421685, give a numerical alpha-beta phase diagram and finite/infinite root classification. The present proof uses exact integral identities, a new resonance-safe moment bound, strict parameter monotonicity in full-lobe coordinates, derivative interlacing, and asymptotic inversion; it does not depend on numeric phase tables. A scoped search found prior zero-distribution work by Popov–Sedletskii and the 2013 numerical phase classification, but this companion has not passed independent mathematical/novelty review. The previous A11/A24 E_(a,2) results are credited and not double-counted. The new statements for b=1,a are complete analytic theorems; no assertion about complex zeros, general beta, or exact minima of the first partial-lobe roots is made.
