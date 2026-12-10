# Normalized digit quotient: uniform polynomial rank bound and complete ranks 2–500 for reduced numerator 1 or 2

Agent 72, 2026-12-10. Author-level partial theorem, independent review and external priority pending; no additional original count. This materially strengthens the prior fixed-quotient Hensel theorem and the fixed-affine-ratio norm theorem: the denominator, deletion prime and quotient numerator are all unrestricted in the certified family.

## 1. Statement

Use the oriented centered scalar from [A22](elementary-primary-complement-agent22.md), with distinct odd primes p,d, R>=2, m=d p^(R-1), 2<=u<=p-2, 1<=l<m, d|l, v_d(u)>=v_d(p-1)+2, and

    u(u-1)(m-1)(m-2)=(p-1)l((p+2u)m-4u-2pl).

Write A=u(u-1)/(p-1)=d^2 a0/c in lowest terms, c|(d-1)(d-2), z=u/d^2, E=u-A=d^2(cz-a0)/c. Let

    g=gcd(a0,z), t=z/g, a=a0/g, b=c t,
    eta=gcd(a,2), s=a/eta, W=s^R,
    F_R=3R^2+4R+2.

In particular a/b is the reduced positive ratio (u-1)/(p-1); a<b and gcd(a,b)=1. Every centered root satisfies the new uniform bound

    d z < W F_R.                                              (1)

Consequently, for each fixed reduced numerator a and rank R, all possible primes p and deletion primes d lie in explicit finite ranges, without fixing c, a0 or the denominator b:

    d < W F_R,   p < 1+(c/a0) W^2 F_R^2 < 1+(W F_R)^4.

For a=1 or 2, W=1, so the bound is polynomial in R, uniformly over all remaining parameters. The exact computation in section 5 proves:

**There is no centered scalar root at any rank 2<=R<=500 for ANY primes p,d and admissible u,l for which the reduced numerator of (u-1)/(p-1) is 1 or 2.**

This includes the unbounded family u-1|(p-1) at every one of those ranks. It also includes all c and all a0 with a0|z, not merely a0=1. The proof does not claim an arbitrary-rank exclusion or settle the general centered equation.

## 2. Integral normalization

Set w=pl+u, U=4w-(p+2u)m, V=4-(p+2)m. The [general norm identity](general-scalar-gap-agent72.md) gives

    U^2-E V^2=-m^2 p^2(E-1),
    U^2=p^2 m^2+4E(m-2)((p+1)m-2).

Since d|w and d|m, U/d is integral. Put K=c(cz-a0)>0, b0=c d z, U'=c U/d. Then

    U'^2-K V^2=(c^2-d^2 K)p^(2R),
    b0^2-K=c a0 p.

The quotient relation a0(p-1)=c z(d^2 z-1) implies a(p-1)=b(u-1), and gcd(a,b)=1. In particular a|u-1 and d does not divide a. The algebraic integer

    alpha=(b0+sqrt(K))^2/(c g eta)=A0+B0 sqrt(K),
    A0=(b(u+1)-a)/eta, B0=2d t/eta

has norm s^2 p^2. The coefficients are integral: when a is odd eta=1; when a is even, b is odd and a(p-1)=b(u-1) implies u odd, so both numerators are even. This is the important extra cancellation by g: unlike a fixed quotient bound, the factor a0/g is just the reduced numerator of (u-1)/(p-1). The previous affine-ratio result has dependence on the complementary numerator/denominator; the present estimate removes that dependence by exploiting the exact d^2 digit valuation.

Let A_R+B_R sqrt(K)=alpha^R (integer coefficients by recurrence). Then A_R^2-K B_R^2=W^2 p^(2R). Modulo p we have K=b0^2, A0=b0 B0, and 2b0 B0 is a unit. Indeed p>d,c,z,g,eta and none divides p. Hence A_R=b0 B_R mod p and B_R is a p-unit. Since U'=4b0 and V=4 mod p, U' B_R+V A_R is a p-unit. The identities

    (U' B_R-V A_R)(U' B_R+V A_R)
      =(U'^2-K V^2)B_R^2-V^2(A_R^2-K B_R^2),
    (U' A_R-V K B_R)B_R
      =A_R(U' B_R-V A_R)+V(A_R^2-K B_R^2)

show successively that p^(2R) divides both numerators below. Thus

    X=(U' A_R-V K B_R)/p^(2R),
    Y=(U' B_R-V A_R)/p^(2R)

are integers satisfying

    X^2-K Y^2=W^2(c^2-d^2 K),
    X^2-(cW)^2=K delta(2dW+delta),  delta=Y-dW.

The integer delta is nonzero. In fact eta(A0+s p)=2b u and eta B0=2d t, so A0=-s p mod d and B0=0 mod d. Because d|U and d is odd, one must be careful that U'=c U/d is not necessarily divisible by d; however B_R is divisible by d and V=4 mod d, so the Y numerator is -4 A_R mod d. This gives the exact nonzero residue

    delta = -4(-s)^R p^(-R) mod d.                            (2)

The right side is a d-unit since d does not divide a. This argument also covers arbitrary v_d(a0), which was removed by g.

## 3. Real estimate uniform in the denominator

Let tau=asinh(sqrt(K/(c a0 p)))>0. Since b0^2-K=c a0 p, the two real embeddings of alpha give

    A_R=W p^R cosh(2R tau),
    B_R=W p^R sinh(2R tau)/sqrt(K).

The parameter tau has the crucial bound independent of b, a0, c:

    tau < sqrt(K/(c a0 p)) < 1/sqrt(d^2 z-1),

because a0 p=a0+c z(d^2 z-1), and K/(c a0 p)=(cz-a0)/(a0 p). Also

    d < -V/p^R = d(1+2/p)-4/p^R < d(1+2/p),
    |U'|/p^R < (3/2)c.

For the last inequality use E<=p^2/(4(p-1)), p>=d^2+2>=11 and the displayed discriminant, whose normalized extra term is <4E(p+1)/p^2. Set x=2R/sqrt(d^2 z-1). The definition of Y yields

    |delta|/W <
       d(1+2/p)(cosh(x)-1) + 2d/p
       + 3R sqrt(c/(a0 p)) sinh(x)/x.                         (3)

Here sinh(2R tau)/sqrt(K) was bounded using tau<sqrt(K/(c a0 p)) and monotonicity of sinh(x)/x. If d^2 z-1>=4R^2, then x<=1. The power-series bounds cosh(x)-1<=6x^2/11 and sinh(x)/x<=6/5 follow by summing geometric majorants with ratios at most 1/12 and 1/6 after the first terms. Moreover d^2 z-1>=8d^2 z/9, p>d^2 z, and c/(a0 p)<1/[z(d^2 z-1)]. Thus the three terms on the right of (3) are respectively strictly less than 3R^2/(d z), 2/(d z), and 4R/(d z). In this regime we have the sharper necessary inequality

    d z |delta| < W F_R.                                    (4)

Since delta is a nonzero integer, (1) follows. In the complementary regime d^2 z-1<4R^2, integrality gives d^2 z<=4R^2 and therefore d z<=4R^2/d<W F_R. This completes the uniform bound. The p bound follows from p=1+(c/a0)z(d^2 z-1) and c<d^2.

## 4. Exact mod-four gap for a=1 or 2

For the exhaustive certificate W=1. When a=1, eta=1, A0=p+2b-2 is odd and B0=2d t is even. The power recurrence modulo 4 gives A_R=A0^R and B_R=R B0 A0^(R-1). The integer U/d is odd, so U' B_R=2d b R mod 4, while V=d p^R mod 4. If b is even then A0=-p mod 4; if b is odd then A0=p mod 4. Substitution proves

    a=1: delta=0 mod 4 for odd R, 2 mod 4 for even R.

For a=2, eta=2, b,c,t,g,z are odd and u=z=1 mod 4 (because 2(p-1)=b(u-1), p odd, d odd). Thus c g=b mod 4, K=c g(b-2)=3 mod 4, A0=p+b-2 is even, B0=d t is odd, and alpha^2=-1 mod 4 in the formal quadratic algebra. Also U'=c p^R and V=d p^R mod 4. For R=2k, Y=-d(-1)^k mod 4; for R=2k+1,

    U' B0-V A0=d p^R (b-A0)=d p^R (2-p)=d mod 4,

and Y=d(-1)^k mod 4. Therefore

    a=2: delta=0 mod 4 for R=1,2 mod 4, 2 mod 4 otherwise.

Let D0=4 or 2 accordingly, and D(d,p,R,a) be the least absolute representative of the simultaneous residue (2) and the mod-four residue, modulo 4d. It is positive and at least D0. Combining the two real regimes and (4), every possible profile obeys

    d^2 z <= 4R^2   OR   d z D(d,p,R,a) < F_R.                (5)

Before p is even computed, replacing D by D0 gives a complete finite enumeration cap.

## 5. Exact unbounded-prime certificate through rank 500

[quotient_norm_cover72.cpp](../sims/quotient_norm_cover72.cpp) implements (5) with integer arithmetic. Fix Rmax=500. Since D0>=2, all profiles for 2<=R<=Rmax have d<=max(2Rmax,floor((F_Rmax-1)/2))=376000 and

    z<=max(floor(4Rmax^2/d^2), floor((F_Rmax-1)/(2d))).

For every odd prime d in that interval, every z in the displayed interval, a=1,2, every divisor g of z with gcd(a,z/g)=1, and every divisor c of (d-1)(d-2) with gcd(c,a g)=1, set a0=a g, t=z/g, u=d^2 z and p=1+c t(u-1)/a. The a=2 case requires z=1 mod 4, proved above; this makes the division integral. Retain the admissible odd p and p>d^2 z+1, p not divisible by d. All p<=100000 are covered by [A22's exact all-rank theorem](elementary-central-all-rank-modular-agent22.md). For p>100000 no primality assumption is used: retain a superset of potential primes.

The code first intersects the real rank mask with exact modular square tests of

    c^2 (U/d)^2 = c^2 p^(2R)+4c(cz-a0)(m-2)((p+1)m-2).

Use all odd primes <=127 and moduli 4,8,9,16,25,27,49,81. If p is not a unit modulo one of these moduli, it cannot be a prime >100000. Otherwise the expression depends only on h=R-1 modulo the multiplicative order of p modulo the test modulus. A bitset stores exactly the allowed ranks 2..Rmax; every residue class is lifted exactly. Moduli dividing c supply no obstruction and are skipped. For the surviving ranks test (5) with exact D from the CRT. Finally calculate the integer c p^(2R)+4(cz-a0)(m-2)((p+1)m-2), require divisibility by c, and use exact multiprecision integer square root of the quotient. There is no floating point or heuristic primality test. For Rmax<=1000 all enumerated p fit unsigned 128 bits: d z<1.51 million from the global cap, so p<1+(d z)^4<2^83. The final square computations use arbitrary-precision integers.

Compile with g++ -O3 -std=c++17 -DMAX_RANK=500 quotient_norm_cover72.cpp -o cover. The nine disjoint complete ranges used are 3..7, 8..30, 31..100, 101..300, 301..1000, 1001..3000, 3001..10000, 10001..50000, 50001..376000. Run ./cover 500 dmin dmax for each. Counts of admitted parameter profiles p>100000 and surviving rank pairs (not necessarily distinct primes):

| d range | a=1 profiles | a=1 modular pairs | a=1 exact square tests | a=2 profiles | a=2 modular pairs |
|--|--:|--:|--:|--:|--:|
|3..7|5331736|1|1|481610|0|
|8..30|9014102|6|3|765934|0|
|31..100|10889970|18|2|947782|0|
|101..300|10979588|21|0|951946|4|
|301..1000|12481677|23|0|1057928|2|
|1001..3000|10599754|25|0|913165|0|
|3001..10000|10468637|31|0|928486|1|
|10001..50000|11717586|32|0|1098114|3|
|50001..376000|9536410|17|0|1766062|4|
|Total|91019460|174|6|8911027|14|

All six exact square tests fail. All fourteen a=2 modular rank pairs fail (5) before the final test. Thus all 99,930,487 p>100000 parameter profiles are excluded across ranks 2–500, along with the small-prime range from A22. In particular no numerical prime cutoff was assumed. The actual work took roughly two minutes across the nine local ranges, with each range reproducible independently.

[QuotientNorm72.lean](../sims/QuotientNorm72.lean) checks thirteen core polynomial identities and finite mod-four tables under Lean 4.36.0-rc2, only standard axioms (no sorryAx). The divisibility and analytic estimates are proved above in ordinary arithmetic; the full finite cover is an exact C++ program, not a fully Lean-formalized certificate.

## 6. Scope and next obligation

The uniform bound (1) applies to every admissible reduced numerator a. It gives finite complete prime and deletion-prime search for any fixed a,R, with the factor (a/gcd(a,2))^R; the polynomial case a=1,2 is especially broad. The verified computational scope is 2<=R<=500 for a=1,2, all primes. Arbitrarily large reduced numerator and rank are not excluded. The all-rank coupled divisor theorem and S-unit reduction in [the previous checkpoint](coupled-divisor-rank-free-agent72.md) remain complementary. Independent mathematical reviews, scoped external priority, and full centered classification remain outstanding.
