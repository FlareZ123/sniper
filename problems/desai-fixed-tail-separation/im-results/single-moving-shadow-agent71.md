# Single-moving-length dyadic shadow obstruction

Agent 71, 2026-12-07. New companion to [raw-beta lattice](raw-beta-lattice-agent71.md), exact blob 879b78bd9c1caab0dd38ba063f35009a025ebfc7. No new original-problem count; independent review and external priority pending.

**Theorem.** Fix any finite set S of permitted common nontrivial cycle lengths and any epsilon>0. Consider the A26 necessary odd residual-triple collision family

    (L,L+1,L+e+3) versus (L+2,L+2,L+e),
    e>=2 even, L>e+4, N=3L+e+4,

with common multiset rho= rho0 union {l}^m, where rho0 is supported in S, l>=2 is outside S, and m>=1. All base multiplicities, the exceptional length l, and its multiplicity m may vary independently with e. For all sufficiently large even e (depending on S and epsilon), any collision must satisfy

    C > e-(2+epsilon)log_2 e.

The same assertion if no exceptional length occurs follows from the earlier fixed-support exponential theorem. This nearly doubles the new unrestricted half-offset lower bound for this structured class. In particular no collision sequence in this class has C/e bounded below 1. No assertion is made for two or more exceptional moving lengths.

## 1. Reduction to a linearly growing exceptional length

Assume a collision with C<=e-(2+epsilon)log_2 e. Then T=O(e) and the uniform root estimates in the preceding manuscripts give

    |L-Z|=O(e^3 2^(-e)),                                      (1)

with exact center Z=L0+c, L0=2^(e+1)H/3, c=[x](g/f), H=e+1+2K.

Let t=2^l+sigma, sigma=(-1)^(l+1). The support-dependent quantities A,B_j,Q_1,Q_2 in the raw-beta lattice theorem satisfy

    A Q_1 <= O_S(t^(min(m,2)+1)),
    A Q_2 <= O_S(t^(min(m,4)+1)).

Indeed A is between t and A0 t for fixed A0=lcm_{s in S}(2^s+sigma_s). Each B_j is a bounded S-dependent integer times t^min(m,j), and B_{j+1}/A divides B_{j+1}/t. Taking the lcms in the two Q definitions therefore gives the stated exponents. By the height dichotomy and T=O(e), at least one of these heights times a fixed power of e must be of order at least 2^e. Both heights are O_S(t^5). Thus

    l >= e/5-O_S(log e), m<=C/l<=5+o(1).

In particular for all large e, l>=e/6, m<=5. This reduction is needed to ensure the actual dyadic perturbation is exponentially small, not merely a small parameter with unknown rate.

## 2. Exact shadow cumulants and two decisive coefficients

Put y0=1/3, u=(1+y)/2, v=(1-y)/2 and W0=y product_{s in rho0} F_s. Define the formal perturbation

    W_z = W0 [u^l+z 2^l v^l]^m,
    z_phys=sigma 2^(-l), s=z/(1+z).

At z=z_phys this is exactly W of the collision. Its shadow at z=0 replaces the moving factor by u^(ml). Write theta=y d/dy. The exponent cumulants of a polynomial W at y0 are mu=theta log W, V=theta^2 log W, kappa=theta^3 log W, respectively mean, variance and third cumulant of its coefficient-exponent distribution when the coefficients are nonnegative. They remain rational analytic expressions under the perturbation.

For W0 let these be mu0,V0,kappa0. They are additive over factors, have size O_S(C+1), and have fixed rational denominator grids depending only on S, even though the multiplicities vary. The u^l factor has binomial exponent distribution with p=1/4 at y0, hence cumulants l/4,3l/16,3l/32. The first three theta derivatives of log(v/u) at y0 are -3/4,-15/16,-51/32; multiplying by l gives d1,d2,d3. By differentiating log(1+z(2v/u)^l),

    mu = mu0+m[l/4+s d1],
    V = V0+m[3l/16+s d2+s(1-s)d1^2],
    kappa = kappa0+m[3l/32+s d3+3s(1-s)d1 d2
                             +s(1-s)(1-2s)d1^3].

In the previous [weighted residual triple proof](weighted-residual-triples-agent71.md), the first center correction has the exact cumulant expression

    c = Q+J/H,
    Q=-e^2/4+(2mu+3/4)e+(8/3)V-4mu-2,
    J=(4/3)(9mu-14V+4kappa), H=e+1+4mu.

Consequently as rational functions in s,

    H=H0-b s, H0=e+1+4mu0+ml, b=3ml,
    Q=Q0+q1 s+q2 s^2,
    J=J0+j1 s+j2 s^2+j3 s^3,
    q1=(ml/2)(3l-3e+1), q2=-3ml^2/2,
    j1=-3ml^2(3l-1)/4, j2=3ml^2(9l-1)/4, j3=-9ml^3/2.

Here J0=(4/3)(9mu0-14V0+4kappa0)=O_S(e), because the contribution of the binomial u^(ml) is exactly zero. Define

    c0=Q0+J0/H0,
    a1=q1+j1/H0+bJ0/H0^2,
    a2=q2+j2/H0+bj1/H0^2+b^2 J0/H0^3.

Expansion first in s and then in z using s=z-z^2+... gives

    c(z)=c0+a1 z+(a2-a1)z^2+O_S(e^2 |z|^3).                 (2)

The remainder is uniform under C<=e: for complex |z|<=1/10, |s|<=1/9, H0>=e, b<=3e, so H0-b s stays away from zero by at least 2e/3. The displayed coefficient formulas give |c(z)|=O_S(e^2) on this fixed disk, and Cauchy's estimate proves (2). Also c0 and a1 have denominator dividing fixed S-dependent integers times respectively H0' and (H0')^2, where H0'=D_S H0 is a positive integer of order e.

Two signs are central:

* For l>=e/6 and l<=e-(2+epsilon)log_2 e, q1<=0, j1/H0 is negative of magnitude Omega(e^2), and bJ0/H0^2=O_S(1). Thus a1<=-c_S e^2 for some c_S>0 and all sufficiently large e.
* If e+1=k l+O(log e) for an integer k>=3, then r=l/H0<=1/(k+m-o(1))<=1/4+o(1). From the exact formula,

      a2/(3ml^2/4) = -2+9r-9m r^2+O_S(1/e).

  Since m>=1, 9r(1-mr)<=9r(1-r)<=27/16+o(1). Thus a2<=-c'_S e^2. In particular the second coefficient cannot vanish in any odd resonance k>=3.

The [exact checker](../sims/check_single_moving_shadow_agent71.py) validates the cumulant identities, Q,J coefficients, quotient coefficients, geometric remainders and parity sign condition in 1,558 rational cases, including arbitrary rational perturbations and actual exponentially small z_phys.

## 3. Dyadic lattice at nonresonant offsets

From now on z=z_phys. Put L00=2^(e+1)H0/3. The exact geometric part of the center is

    L0(z)=L00-ml 2^(e+1) z/(1+z).

For a positive integer k define

    S_k=sum_{i=1}^k (-1)^i ml 2^(e+1) z^i
       =sum_{i=1}^k (-sigma)^i ml 2^(e+1-il),
    Z_k=L00+c0+S_k.

Then

    Z-Z_k=(c(z)-c0)+(-1)^(k+1)ml 2^(e+1) z^(k+1)/(1+z).   (3)

Choose h=ceil((2+epsilon/2)log_2 e). With k=floor((e+1)/l) and r=e+1-kl, 0<=r<l, first suppose h<=r<=l-h. All terms of S_k are integers. Since L00+c0 lies on a fixed-S rational grid of denominator O_S(e), the same holds for Z_k. By (2)-(3),

    |Z-Z_k| <= O_S(e^2 2^(-l)+e 2^(-h))=o(1/e).

Together with (1), this forces the integer L to equal Z_k exactly: a nonzero distance to a rational with denominator O_S(e) cannot be o(1/e).

But the geometric remainder in (3) has magnitude asymptotic to ml 2^(r-l). It strictly dominates the c(z)-c0 term, whose relative size is O_S(e 2^(-r))=o(1). It also dominates the root error (1), whose relative size is

    O_S(e^2 2^(l-r-e))=O_S(e^2 2^(-(k-1)l-2r+1))=o(1).

This is incompatible with L=Z_k. Thus no nonresonant collision is possible.

## 4. Dyadic resonance and second-coefficient obstruction

In the remaining case either r<h or l-r<h. Choose the integer k (either floor((e+1)/l) or that integer plus one) so that delta=e+1-kl satisfies |delta|<=h. It necessarily has k>=2, because the assumption l<=C<=e-(2+epsilon)log_2 e places e+1-l above h for large e. All terms of S_k except possibly the last are integers, and the last is a dyadic rational with denominator at most 2^h. Thus Z_k lies on a rational grid of denominator O_S(e 2^h), polynomial in e.

Write P=ml 2^delta>0 and sign sgn=(-1)^(k+1) sigma^k. By (2)-(3),

    Z-Z_k = (a1+sgn P) z +(a2-a1-sgn P) z^2
                      +O_S((e^2+P)|z|^3).                 (4)

Here P and all the displayed rational coefficients have polynomial size and polynomial denominator bounds, since |delta|<=h, m<=5 and H0'=Theta(e). In particular (4) has exponentially small absolute value since l>=e/6. By (1) and the grid for Z_k, again L=Z_k exactly.

Divide (4) by z. Because k>=2 and e+1=kl+O(log e), the first coefficient satisfies

    |a1+sgn P| <= O_S(e^3 2^(l-e)+(e^2+P)2^(-l)),

exponentially small in e. Its rational grid has polynomial denominator, hence a1+sgn P=0 exactly. Since a1 is strictly negative and P positive, sgn=+1. For even k, sgn=-1, and for odd k it equals sigma. Thus k is odd, l is odd, and k>=3.

Substitute the exact first-coefficient cancellation into (4). The second coefficient becomes a2. Dividing by z^2 gives

    |a2| <= O_S(e^3 2^(2l-e)+(e^2+P)2^(-l)),

again exponentially small because k>=3 and e+1=kl+O(log e). This contradicts the strict negative a2 bound in Section 2. Therefore no resonance can produce a collision either. The theorem follows.

## Scope

This proof exploits the integer nature of the large dyadic terms in the shadow expansion and the exact rational grid of the remaining short-support center; it does not approximate a tiny residual by floating point. The first possible resonance has a second-coefficient obstruction rather than only a size estimate. The constants for sufficiently large e are not made explicit. The analytic result is not end-to-end formally verified, and unrestricted multiple-moving-length tails and global odd single-moment injectivity remain open. No original count increment.
