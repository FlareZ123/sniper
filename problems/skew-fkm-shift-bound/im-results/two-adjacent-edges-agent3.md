# Adjacent two-edge square-block chains: uniform sharp thresholds

Agent 3, 2026-12-12. Companion to #4441. Author proof; independent review and external priority pending. Pinned dependencies: [A75 serial transfer](serial-square-edge-agent75.md) blob 617c3067e07ce2493f6e64ee0dffe388f0c8693a, [A3 pure cap-three saddle](pure-square-eventual-cap-agent3.md) blob 1af9243b9666e05b97d99cff3525a6c5b798322a, [A3 critical real threshold](pure-square-critical-real-agent3.md) blob 16a6adf61ea8a7ac0b237a927c5f6f77b518f9ab, [A3 one-edge amplitude bound](one-edge-square-eventual-agent3.md) blob 984f55181e59b1ded20beda5e530deccbcd18a75.

## Theorem

For both nonempty square blocks a,b>=1 let d=a+b, n=3d+3. There is one absolute d_0 such that the following hold for every split with d>=d_0.

* Same-direction word D^a ++ D^b (or --) has exact minimum real and unscaled integer shift cap 4.
* Turning word D^a +- D^b (or -+) has exact minimum unscaled integer cap 3. Its exact minimum real cap is

      T_(a,b)=(3d+2)/(d+s_(d+1)/r_(d+1)+r_a r_b/r_(d+1)),

  with r_j=4^j/((2j+1) binom(2j,j)), s_j=sum_(h=1)^j 4^h/(2h^2 binom(2h,h)). Uniformly over splits, sqrt(d)(3-T_(a,b)) -> 3 pi^(3/2)/2.

At the respective real cap, every endpoint coefficient is positive except the forced zeros: indices 0,n in the same-direction case, and 0,2 in the turning case. Exact integer certificates at caps 4 and 3, respectively, cover both classes and every split through d=60. No explicit eventual cutoff is obtained, so the intervening finite gap is not claimed closed. The general repaired skew bound remains open. No original solution count.

## 1. Exact discrete transfer identities

Put x=t+1. For t=m a positive integer let K be the A75 square transfer, K_(i,j)=x min(i,j)-ij, and U_(i,j)=1 if i<=j, else 0. For the all-one vector 1, set f=K^a 1, g=K^b 1; both are symmetric under i->x-i. Thus

    sum_i f_i=Omega_a, sum_i i f_i=(x/2) Omega_a,

and similarly for g. In particular

    sum_(i,j) f_i g_j min(i,j)=Omega_(d+1)/x+(x/4) Omega_a Omega_b.       (1)

Here Omega_j is the order polynomial of D^j. For the turning word, (UU^T)_(i,j)=x-max(i,j). Since min+max=i+j, its bilinear sum is exactly (1). For the same-direction word, reflection permits replacing U^2 by (U^2+(U^T)^2)/2. The latter has entries (|i-j|+1+delta_(i,j))/2. Use |i-j|=i+j-2min(i,j), then (1), and f^T g=Omega_d. Equality at every positive integer proves the polynomial identities

    Omega_turn = (x/4) Omega_a Omega_b + Omega_(d+1)/x,                  (2)
    2 Omega_same = (x/2+1) Omega_a Omega_b + Omega_d - 2 Omega_(d+1)/x.  (3)

Division by x is exact because each pure polynomial has the factor x^(j+1) (A75). Both identities are symmetric in a,b. The same-direction word has a five-element chain through both adjacent edges and the adjacent bottom/top square vertices. Hence Omega_same(-4)=0 by reciprocity and no real cap less than 4 is possible. The turning word has no such root; its lower bound will come from the first two ordinary coefficients.

For general real cap L near 3 or equal to 4, set X=1+(L-1)y, Y=1-y, B=XY^2 and

    H_j(y;L)=4^j Y^(3j+1) Omega_j(Ly/Y)=B^j Y R_j(X/Y).

The mixed transforms H_turn,H_same use the factor 4^d Y^n, so

    4H_turn = X H_a H_b + H_(d+1)/X,                                   (4)
    2H_same = (X/2+Y) H_a H_b + Y^2 H_d - H_(d+1)/(2X).                 (5)

All expressions are polynomials of degree at most n. In particular H_j/X is polynomial by the square-coordinate formula. For a polynomial P of degree n, the coefficients of Y^n P(Ly/Y) are L^n times its unique real endpoint-basis weights at t^i(t+L)^(n-i). Any shift in [0,L] is a nonnegative linear combination of t and t+L, so positivity of this transform is precisely real-cone membership.

## 2. Analytic ingredients and cap elevation

We reuse the pinned pure proof's pole growth and amplitude

    lambda=XY^2/sin^2(pi Y/(2X)), A=2Y^2/X cot^2(pi Y/(2X)).

At every fixed positive r, for L=3,4 (or L sufficiently close to 3 along a convergent sequence), the first size pole is uniformly isolated in a small complex neighborhood of r. Thus H_j/lambda^j=A+O(eta^j) with eta<1. The square-coordinate bound, with u=|X|, v=|Y|, is governed by

    Phi(u,v)=(u^2+2v^2)^(3/2) f(v/u),

where f is strictly decreasing as proved in Section 2 of the pure manuscript. At L=4 the same strict circular maximum and variance hold: on |y|=r,

    u^2+2v^2=3+((L-1)^2+2)r^2+2(L-3)r cos(theta),

and v^2/u^2 strictly decreases as cos(theta) increases. Both factors in Phi are thus maximized at theta=0, with strict quadratic logarithmic gap locally. The sine product still bounds |lambda|<=Phi locally. Therefore psi_L(r)=r(log lambda)' increases from 0 to 3 with variance V_L(r)=r psi_L'(r)>0, and the same interior saddle proof applies. For L=3-O(d^(-1/2)) the compact interior gap and positive saddle persist as in the pinned critical manuscript.

All bounds apply also to H_j/X: in the positive square-coordinate expression remove one power of X, and on compact arcs off the positive real point the remaining prefactor relative to |B|^j is |X^2-Y^2|/v^2, which stays bounded because v is bounded away from zero. At X=0 use continuity of the polynomial. Near a positive saddle, near y=0, or near q=0 in the reversed variable, X (respectively X'=L-1+q) is bounded away from zero, so division is harmless.

For lower growing i=o(d), i->infinity at L=3 or L=3-O(d^(-1/2)), the saddle radius r~sqrt(i/(2c d)), c=9pi^2/4-3, and the pole amplitude is of order r^2. The pure and critical proofs give the whole-circle gap >=c_1 r^2(1-cos theta) and the uniform bound

    |H_j(y;L)|<= C r(r+j^(-1/2)) Phi(u,v)^j.

For a<=b (assume this by symmetry), b>=d/2, hence the Cauchy integral of H_a H_b on this circle is O(r^3 lambda(r)^d/sqrt(i)) before the common r^(-i) factor. This is O(r) relative to the main pure Gaussian scale. At fixed lower index m, the bound [y^k]H_j=O_k(j^(k/2-1)) from the pure proof is valid uniformly for L=3+O(d^(-1/2)) when j<=d+1: for fixed k, use the coefficient transformation from L=3, or the tangent-addition formula and (L-3)j=O(sqrt(j)). For the former method explicitly H_j(y;L)=(1+(L-3)y/3)^(3j+1) H_j(Ly/(3+(L-3)y);3); binomial expansion gives each coefficient bound from the fixed-index L=3 bounds and (L-3)j=O(sqrt(j)). Consequently every fixed coefficient of H_a H_b is o(d^(m/2-1)), as in the one-edge proof.

We will use elevation from cap L_0>0 to cap L_1>=L_0. For any degree-n transform h(y;L), the exact relation is

    h(y;L_1)=(1+(L_1-L_0)y/L_0)^n
                    h(L_1 y/(L_0+(L_1-L_0)y);L_0).

The contribution of each coefficient at index j is a nonnegative scalar times y^j (1+(L_1-L_0)y/L_0)^(n-j). In particular positivity of the initial segment through i at the lower cap implies nonnegativity through i at the larger cap, with strictness if the old index i was positive.

## 3. Turning word: exact eventual real threshold

By (2) and the A75 first-coefficient identities, the first two nonzero ordinary coefficients c_1,c_2 of Omega_turn satisfy

    c_1=4^(-d-1) r_(d+1),
    c_2/c_1=d+s_(d+1)/r_(d+1)+r_a r_b/r_(d+1).

The first endpoint derivative inequality therefore gives the necessary cap T_(a,b) in the theorem, and at that cap [y^2]H_turn=0 exactly. Since r_j~sqrt(pi)/(2sqrt(j)) and s_j->pi^2/4, the ratio r_a r_b/r_(d+1)=O(1) uniformly over splits (b>=d/2). Hence T approaches 3 from below, with the stated square-root limit, uniformly.

Take L=T_(a,b). For any sequence d->infinity, consider potential failures of endpoint strict positivity except indices 0,2. For i/d->alpha in (0,3) use the interior saddle of Section 2. Write S_a=H_a/lambda^a; in a complex neighborhood of the positive saddle, (4) gives

    4H_turn/lambda^d = A (X S_a+lambda/X)+O(eta^b).

Along a subsequence a is fixed or grows to infinity, so S_a converges analytically (to itself or A). At real r>0, S_a(r)>0 because the positive square-coordinate expression has X>0 and X^2>Y^2; the other term lambda/X is positive. Thus the local leading amplitude has a positive limit. The strict quadratic gap and compact off-arc bound of Section 2 yield the same positive Gaussian leading coefficient as in the pure proof with this modified amplitude.

For i=o(d), i->infinity, the product term in (4) is negligible by Section 2 and the critical pure-square saddle for H_(d+1)/X has positive amplitude A lambda/X. For fixed lower index m, that same term has the critical limiting coefficient of the pure theorem: replacing d by d+1 does not change sqrt(d)(3-L), and dividing by X has no effect on the leading scale d^(m/2-1) since all lower coefficients are smaller by at least d^(-1/2). The product term is negligible by Section 2. The pinned critical theorem established positivity of every fixed limiting coefficient except the forced second coefficient; this includes m=1. Thus the lower regime is complete.

For upper indices reverse with q=1/y and tilde H_j=q^(3j+1)H_j(1/q), X'=L-1+q, Y'=q-1. The reversed transform at n is exactly (4) with tildes and X'. At q=0 the pure pole is uniformly isolated for L near 3, tilde lambda(0)>0 and tilde A(0)>0. Its logarithmic derivative tends to beta=3pi/4-3/2>0. The leading amplitude tilde A (X' tilde S_a+tilde lambda/X') is uniformly positive at q=0, since tilde S_a(0)>0 by square-coordinate positivity and L-1>1. Uniform analyticity follows from pole isolation. For fixed k=n-i>=0, Taylor expansion gives positive coefficient asymptotic proportional to tilde lambda(0)^d (beta_L d)^k/k!, where beta_L=(log tilde lambda)'(0)>0. For k->infinity, k=o(d), the small positive reversed saddle q~k/(beta_L d) has angular logarithmic gap >=beta_L q(1-cos theta)/2, by the Taylor series with real coefficients and 1-cos(j theta)<=j^2(1-cos theta). The usual Gaussian window k^(-2/5) and uniform amplitude yield positivity. These are precisely the uniform upper estimates from the critical pure proof.

Subsequence compactness now proves positivity at T for every sufficiently large d, uniformly over splits, except exact zeros 0,2. Necessity of T proves real sharpness. Since 2<T<3 eventually, elevation to cap 3 makes all indices 1..n positive and cap 3 is the only possible minimum integer cap once the integer lift is proved.

## 4. Same direction: a stronger pole-amplitude inequality

For x>=2 recall the pole-normalized pure coefficient s_j^*(x)=rho(x)^j R_j(x), rho=sin^2(pi/(2x)); use s_j^* to distinguish it from the arcsin-square sum s_j. Section 2 of the one-edge proof gives the stronger starting estimate

    s_j^*(x) >= (2/x)(1/rho-1) - pi |sin(pi x)|/(6x^3).                 (6)

It follows by summing positive pole residues and bounding the cut integral. We now show for x>3

    s_j^*(x) > (1/rho-2)/(x-2),                                       (7)

uniformly with a positive linear gap near x=3. Set w=1/rho. Subtract the right side from the first term of (6); the result is

    ((x-4)w+4)/(x(x-2)).

For x>=4 it is >=4/(x(x-2)), greater than the cut bound pi/(6x^3). For 3<=x<=4, w(3)=4 and w'/w=2theta cot(theta)/x<=2/x. Thus ((4-x)w)'<=-w/3<=-4/3. The displayed difference is >=(x-3)/6. Since |sin pi x|<=pi(x-3), the cut bound is <=pi^2(x-3)/162. Therefore the gap in (7) is >=(1/6-pi^2/162)(x-3)>0 throughout 3<x<=4.

For positive-side x>=2, the related inequality

    s_j^*(x) > (w-2)/(x+2)                                            (8)

holds because the first term of (6) minus this target is ((x+4)w-4)/(x(x+2))>=2/x, greater than the same cut bound. These estimates are independent of j. At x=3 the identity tan(3v)=(3tan v-tan^3 v)/(1-3tan^2 v) gives R(3,z)=(3-4z)/(1-4z), hence R_j(3)=2*4^j for j>=1 and s_j^*(3)=2.

## 5. Same direction: interior and reversed saddle at cap 4

Set L=4 and use (5). For b>=d/2 the leading amplitude of 2H_same/lambda^d is A D_a, with error O(eta^b), where

    D_a=Y^2-lambda/(2X)+(X/2+Y) S_a, S_a=H_a/lambda^a.

For 0<r<1 put x=X/Y>1; then S_a=Y s_a^*(x) and

    D_a/Y^2 = 1-w/2+(x/2+1)s_a^*(x).

If x<=2 the first two terms are nonnegative and s_a^*>0 by square-coordinate positivity; if x>=2 use (8). At r>1, x=X/(-Y)>3, and oddness of R_a gives S_a=(-Y)s_a^*(x), so

    D_a/Y^2 = 1-w/2+(x/2-1)s_a^*(x)>0

by (7). At r=1 use the removable values and (6): as x->infinity, s_a^*(x)>= (8/pi^2+o(1)) x, uniformly in a. Since lambda/(2X) tends to 2X^2/pi^2, D_a at r=1 is >=2X^2/pi^2>0. In each compact interior subsequence the amplitude has a positive lower bound; in the x<2 case use the subsequence a fixed or a->infinity and uniform analytic convergence to A. The interior saddle of Section 2 now yields strictly positive coefficients along every i/d->alpha in (0,3).

For the upper end reverse at degree n and use X'=3+q, Y'=q-1. Formula (5) holds with tildes. Put tilde lambda=q^3 lambda(1/q), tilde A=q A(1/q). Then tilde lambda(0)=12, tilde A(0)=2 and

    beta=(log tilde lambda)'(0)=1/3-2+4pi sqrt(3)/9>0.

By R_j(3)=2*4^j, tilde H_j(0)=2*12^j exactly. On a fixed small complex disk, the normalized pole errors e_j=tilde H_j/tilde lambda^j-tilde A satisfy |e_j|<=C eta^j and e_j(0)=0. Thus the reversed amplitude tilde D_a=Y'^2-tilde lambda/(2X')+(X'/2+Y')tilde S_a is zero at 0. For positive small q, x=X'/(-Y')=3+4q/(1-q)>3. The explicit linear gap in (7) proves tilde D_a(q)>=c q with c>0 independent of a. Divide the reversed transform by q: it is polynomial since Omega_same(-4)=0, and

    2 tilde H_same/q=tilde lambda^d [tilde A tilde D_a/q + O(eta^b)].

The error before division vanishes at zero by the exact pole values, so the estimate after division holds on a smaller disk by Cauchy's bound. The leading amplitude is uniformly analytic and has value at zero bounded away from zero. For fixed k=n-i>=1 and growing k=o(d), the reversed coefficient at k-1 is therefore positive eventually by the same upper saddle proof as for the one-edge word (with the stated beta>0). The top coefficient is exactly zero.

## 6. Same direction: lower indices by cap elevation

Directly working at cap 4 near y=0 would make the pole/branch-point regime more delicate, since psi_4 has a nonzero linear term. Instead analyze (5) at cap 3, only at lower indices. For fixed m>=1, the leading term of [y^m](Y^2 H_d-H_(d+1)/(2X)) is (L_m/2)d^(m/2-1)>0 from the pure theorem; the product contribution is lower order by Section 2. For growing i=o(d), the cap-three saddle radius tends to zero with dr^2 asymptotic to i/(2c). The product term is negligible by Section 2, and the leading amplitude of the remaining term is A(Y^2-lambda/(2X)), whose second factor tends to 1/2. The uniform lower saddle estimate from the pure proof gives a positive leading Gaussian. Thus at cap 3 the same-direction word has all lower-index signs eventually positive along every i=o(d), even though it cannot belong to that cone globally.

Now along any sequence i=o(d), every index j<=i also satisfies j=o(d). If there were a nonpositive sign at some 1<=j<=i infinitely often, the preceding lower analysis would contradict it. Hence the entire initial segment through i is eventually strictly positive except the constant zero. Cap elevation from 3 to 4 gives strict positivity at i, with no need for a cap-four coalescing-pole analysis.

Together with Section 5, the subsequence argument proves all endpoint signs at cap 4 strictly positive except indices 0,n, uniformly for large d. The height obstruction proves exact real cap 4.

## 7. Original unscaled integer normalization

By A75, Omega_j has an integral numerator divisible by x, with denominator (2j+1)!2^ceil(j/2). Both (2) and (3) therefore have integral numerators with the common denominator

    D_d=(2d+3)! 2^(ceil(d/2)+3).

This follows since (2a+1)!(2b+1)! divides (2d+3)!, ceil(a/2)+ceil(b/2)<=ceil(d/2)+1, and the extra factors in (2),(3) have denominator at most 4. Let N_d=(3d+3)!/D_d. It is an integer for d>=50: the quotient factorial is a product of d consecutive integers, containing at least floor(d/2) evens and floor(d/4) multiples of 4. Factor t integrally from the turning numerator and t(t+4) from the same-direction numerator. The resulting integer polynomial times N_d has degree e=3d+2 or 3d+1, respectively. All of its endpoint coefficients at L=3 or 4 are positive eventually by the real theorems and cap elevation; each is an integer multiple of N_d/L^e.

At d=50 both exact inequalities N_d>2(3d+2)3^(3d+2) and N_d>3(3d+1)4^(3d+1) hold. They persist for d>=50 because

    N_(d+1)/N_d >= (3d+4)(3d+5)(3d+6)/(2(2d+4)(2d+5)) > (3d+4)/2.

After dividing by at most 4^3 this is still greater than e_(d+1)/e_d for both degrees when d>=50. Thus every strictly positive endpoint weight exceeds (L-1)e. The A60 conductor works with any positive integer cap L: carry signed coefficients in the {0,1} basis by L(t+1)=(L-1)t+(t+L), leaving residues 0..L-1 at every descending level. The endpoint mass consumed at any one level is at most L-1 by the binomial probability bound (Section 7 of the pure proof), hence at most (L-1)e in total. The remaining endpoint words are nonnegative integers. Reinsert t or t(t+4). This proves the claimed integer caps at normalization n!, without multiplying by an extra scaling factor.

## 8. Exact finite certificates and limitation

The [checker](../sims/two_adjacent_edges3.py) constructs integer numerator endpoint arrays from (4),(5), checks all forced zero and positive signs, and explicitly carries signed coefficients to nonnegative integer words for d<50 (with exact endpoint-basis identity verification). At d>=50 the conductor bound suffices. Separate local runs at caps 3 and 4 through d=60 each pass 900 unordered splits and 600 explicit smaller carries, with 112,065 and 111,165 strictly positive endpoint signs respectively. No finite sweep replaces the analytic proof; the explicit eventual cutoff/all-d gap remains open in both classes. The analytic saddle and pole-cut arguments are not claimed Lean-formalized.
