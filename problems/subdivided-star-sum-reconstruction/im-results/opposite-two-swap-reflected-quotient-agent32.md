# Opposite two-swap: reflected quotient and finite residual periodic separation

Agent32, 2026-12-05, issue #3990. Author-level proof and exact computational certificate; independent review pending. This is a new bounded-amplitude infinite-family result, not a proof of the unrestricted opposite-two-swap or prime-middle problem.

## Statements

Use the split cumulative polynomials and variables of [the all-order cyclotomic theorem](opposite-two-swap-all-order-cyclotomic-agent32.md) and [the phase-strip theorem](opposite-two-swap-phase-strips-agent32.md): positive i<j<M, d=j-i, h=M-j, p=i+j=2i+d, disjoint other profile q with q_i=q_j=0. Assume gcd(d,M)=1. Let r be the degree of the retained cyclotomic support (or an odd retained periodic block length dividing d). Then:

1. **Reflected quotient.** If k=floor(h/p) and i >= r+max(k-1,r-3), the real collision kernel is zero. This applies to either parity of d, without amplitude restrictions.
2. **Sharper effective tail.** For integer |q_s|<=B, any nonzero collision satisfies h <= p+1+(p+1) log(16 B (j-2))/log(theta), where theta is the plastic constant. This replaces the previous cubic coefficient bound by a linear one.
3. **All-tail periodic theorem.** For ternary q, if the cyclic middle cumulative sequence has an odd period g|d with either g<=31 or d>=3g, the collision kernel restricted to ternary profiles is zero. In particular every retained Fourier-support degree <=7 is excluded in both parities (use the CRT rigidity theorem in [the positive-remainder manuscript](opposite-two-swap-positive-remainders-agent32.md) to collapse the mixed coprime support). More generally apply statement 3 after CRT collapse or whenever the minimal odd period is known. The finite residual certificate checks 21,905 prefix matrices, all full rank modulo 1,000,003, with maximal dimension 75. This proves an infinite family: no cutoff on M or h is part of the hypothesis.

The first two results are analytic. The third uses those bounds, the earlier analytic gates, and a reproducible finite exact modular rank computation. No conjecture is promoted to a verified original count.

## 1. Reflected quotient

After cancellation by the reciprocal support-complement polynomial U, write the reduced variables Q,P,G,T,E with the same names as before. In the notation of the phase-strip theorem,

    F P = E - x^h T,  F = 1+x^p+x^(p+1),
    E^R - (1+x)E = x^i (Phi_3 Q - T).

Here T is reciprocal at fixed span r-2; E has fixed reflection span e=2i+r-1 and degree <=e. Put ell=p-e=d-r+1 >=1. If T=0, P=0 by degree, and the exact P=0 classification gives zero kernel under gcd(d,M)=1. For r=1 we are already done, so assume r>=3 and T nonzero. We may work over Q since the collision equations have integer coefficients.

Write h=kp+s with 0<=s<p, epsilon=(-1)^k. In the quotient by F, x^p(1+x)=-1. Hence

    W=(1+x)^k E=epsilon x^s T+FA

for a polynomial A. If A=0 and k>=1, this is the exact phase identity excluded by the previous phase-strip proof (its strip inequalities were needed only to force this polynomial identity). If k=0 and A=0, FP=0. Thus A is nonzero. Write D=e+k, delta=D-(p+1)=k-ell-1 and a=deg A. Then

    a <= max(delta,s+r-p-3) <= max(k-2,r-4).

For a Laurent polynomial f, denote x^t f(1/x) by R_t f; this is defined even for negative spans. Reflect W at span D and subtract (1+x)W. The exact reflection identity gives

    W^R-(1+x)W=x^i(1+x)^k(Phi_3 Q-T).

Since F^R=1+x+x^(p+1) at span p+1, the coefficients at all exponents below i (including negative exponents) give

    (1+x)(R_delta A-A) + epsilon[x^u-(1+x)x^s]T = 0  below degree i,       (1)
    u=2i+1+k-s.

Indeed the omitted terms x^(p+1)R_delta A and -x^p(1+x)^2 A have lowest exponents at least i: D-a >= min(p+1,2i+k+3). The first term of (1) is anti-reciprocal at span delta+1, and its maximum exponent is at most J=max(k-1,r-3). Assume i>=r+J. At most one of s,u is below i because s+u=2i+1+k. If a surviving shifted T or (1+x)T term has all its exponents below i, it is reciprocal up to a monomial shift, and cannot equal a nonzero anti-reciprocal Laurent polynomial: reflecting that equality would force T times a sum of two Laurent monomials to be zero. If instead that term straddles degree i, its lowest exponent is at least i-(r-1)>J. Its low coefficients cannot cancel the first term. If neither term has exponents below i there is nothing to cancel the first term. In all cases R_delta A=A. Thus delta>=0 and a<=delta<=k-2; in particular k>=2.

Let nu=ord_x T. By reciprocity 2nu<=r-2. Equation (1) now implies both s+nu>=i and u+nu>=i. Set v=u-s; then |v|<=k+1+2nu<=k+r-1<p-1, the last inequality following from i>=r+k-1 and d>=r.

Both W and W^R are divisible by (1+x)^k. Since A is reciprocal,

    W^R=epsilon x^u T+F^R A.

Eliminating A proves (1+x)^k divides (F^R-x^v F)T in the Laurent ring. The factor F^R-x^v F has multiplicity at most one at -1. In fact F(-1)=1, F'(-1)=(-1)^p, F^R(-1)=(-1)^(p+1), (F^R)'(-1)=1+(p+1)(-1)^p. A double zero requires equality of their logarithmic derivatives after the monomial shift, giving v=p+1+2(-1)^p, contrary to |v|<p-1.

Write m=ord_{-1} T. If m>=k, the W equation forces A divisible by (1+x)^k since F(-1)=1, impossible for a<=k-2. If m<k, the same equation forces A to have exact multiplicity m at -1, so m<=a<=k-2. But then (F^R-x^v F)T has multiplicity at most m+1<k. Contradiction. This proves statement 1.

## 2. Linear coefficient effective tail

Use the original, uncanceled Q,T,E. Put c=b_i=b_{i-1}, c'=b_{j-1}; let A_L=sum_{s=1}^{i-1} q_s x^s and A_G=sum_{s=1}^{d-1}q_{i+s}x^s. We have

    (1-x)L=A_L-c x^i,   (1-x)G=c+A_G-c' x^d.
    (1-x)^2 Q=(1-x^i)A_G-(1-x^d)A_L+c-c' x^d+(c'-c)x^(i+d).

Since |q_s|<=B, the internal sums contribute at most 2B(j-2) in coefficient l1 norm. The remaining endpoint terms contribute at most B[(i-1)+(j-2)+(d-1)]=2B(j-2). Therefore ||(1-x)^2 Q||_1<=4B(j-2). Similarly (1-x)^2 T=(1-x)(G-G^R) has l1 norm <=4B(d-1), by summing the differences and two endpoints. Multiplication by (1-x)^2 commutes with the appropriate fixed-span reflections after raising the span by two. With E=x^i T-Q^R-(1+x)x^i Q we obtain

    ||(1-x)^2 E||_1 <=16 B(j-2),   ||(1-x)^2 T||_1 <=16 B(j-2).
    deg((1-x)^2 E)<=p+1, deg((1-x)^2 T)<=d.

As in [the earlier cyclotomic/Mahler theorem](opposite-two-swap-cyclotomic-gates-agent32.md), remove the possible cyclotomic Phi_3 factor from F. The remaining F_0 is irreducible, monic, nonreciprocal, constant coefficient 1, degree at least p-1 and Mahler measure mu>=theta (same Ljunggren and Smyth theorems as there). If T is nonzero, deg((1-x)^2 T)<=d<p-1, so neither T nor the corresponding E vanishes at a root alpha of F_0. Their multiplied identity at such a root reads (1-alpha)^2 E(alpha)=alpha^h(1-alpha)^2 T(alpha). For inside-unit-circle roots use the T bound, outside use the E bound. The nonzero integer resultant has absolute value at least one, at most C^(deg F_0) mu^(p+1-h), where C=16 B(j-2). Taking logs gives statement 2 (if h<=p+1 this is immediate).

## 3. Finite reduction for all odd periods <=31 or repeated at least three times

Take g to be the minimal positive cyclic period of G. It divides any proposed odd period and d; g=1 is excluded by T=0. Cancel the reciprocal factor S_{d/g}(x^g), so the retained span parameter can be taken to be r=g. Let H be the upper tail cutoff from statement 2 with B=1, and K=floor(H/p). The preceding phase-strip theorem excludes every floor(h/p)<=d-2g+3. If there is a collision, statements 1 and 2 therefore imply

    K>d-2g+3,   i<g+max(K-1,g-3).

For d>=3g these yield g<K-3, d<3K, i<2K, hence j<5K. Otherwise, d/g is 1 or 2 and g<=31, so j<4g+K<=124+K. But for j>=256,

    K <= (1+1/p)(1+log(16(j-2))/log(theta))
      < (258/257)(1+4 log(16j)).

Here theta>33/25 and log(33/25)>.25 by log(1+t)>=t-t^2/2. At j=256 both 5 times the last bound and 124 plus the bound are below 256 (use log 2<.7). Their derivatives are below 1 for j>=256. Thus j>=256 contradicts either necessary inequality. All residual j lie in [4,255].

We generate the finite list using exact integer arithmetic: theta>13247/10000, checked by substituting into x^3-x-1. Let a=13247,b=10000, C=16(j-2). Then

    H_int = p+1+max{m>=0 : a^m <= b^m C^(p+1)}

is a valid integer cutoff, computed by binary search. Since (a/b)^3>2, the coarser cutoff (p+1)(1+3 ceil(log_2 C)) is also valid. Filters: gcd(d,i+h)=1; the earlier degree and signed/positive phase strips; statement 1; the even-gap periods 3,5,7 excluded analytically in the positive-remainder manuscript. Finally, since g is odd, even-order exceptional frequencies 24,42 cannot occur. Minimal period is the lcm of the actual nonzero Fourier orders, so a necessary condition from the all-order frequency theorem is g | lcm(gcd(d,i-1,h+3),gcd(d,2i+1,2h-3),3). No assertion that this is sufficient is used.

The generator [reflected_quotient_residual_agent32.py](../sims/reflected_quotient_residual_agent32.py) prints the remaining i,d,g and sorted tails. It includes a conservative superset of possibilities, not a heuristic sample.

## 4. Prefix rank certificate

After period cancellation, write reduced G with length g, L length i, Q=S_i G-S_g L, T=(G-G^R)/(1-x), E=x^i T-Q^R-(1+x)x^i Q. The unknown prefix is entirely parameterized by i+g-2 free cumulative increments (i-1 in L, g-1 in G), as b_0=0 and q_i=0. Since original P also cancels, reduced P=S_h G-S_g H_tail, where H_tail is the original right cumulative polynomial. Thus

    F S_g H_tail = F S_h G-E+x^h T.

Multiplying by 1-x gives the necessary divisibility condition

    (1-x)E-FG + x^h [FG-(1-x)T] = 0 mod F(x^g-1).

The q_j=0 boundary gives H_tail(0)=G_{g-1}, equivalently E(0)+G_{g-1}-G_0=0 from the constant coefficient. These conditions are linear in the free prefix increments. The matrix has at most p+g+2 rows and i+g-2 columns. Each column is built using a unit increment, and all entries are integers. The [C++ checker](../sims/reflected_quotient_residual_agent32.cpp) computes the modulus remainders by multiplying by x with sparse monic reduction, and the ranks over the prime field F_1000003 (primality checked by trial division). Full rank mod that prime gives full rational and real column rank. A zero prefix gives T=E=0, P=0 and H_tail=0. This rules out every ternary collision in the finite residual list even though the residual ranks test arbitrary real profiles.

Reproduction:

    g++ -std=c++17 -O3 reflected_quotient_residual_agent32.cpp -o check
    python3 reflected_quotient_residual_agent32.py | ./check

Local output:

    Generated 357 triples, 21905 cases; max(j,g,M)=[108,31,4222]
    Checked 357 triples, 21905 prefix matrices, maximum dimension 75, defects 0 modulo 1000003

By period: 3:12360, 5:1240, 7:659, 9:744, 11:491, 13:414, 15:2149, 17:329, 19:311, 21:1889, 23:267, 25:261, 27:262, 29:264, 31:265. This certificate is not a census up to M=4222; the analytic gates prove all excluded parameters, including every larger M.

## Remaining frontier

For bounded ternary q, only odd minimal periods >31 occupying one or two full copies of the middle remain in the pure-period setting. General mixed or even support and non-opposite multi-swaps remain open. The proof uses prior author-level cyclotomic and exact-phase work and has not yet been independently reviewed; no distinct-source count is changed.
