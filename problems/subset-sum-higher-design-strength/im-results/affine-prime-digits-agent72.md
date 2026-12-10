# Affine prime digits in the high-rank centered scalar equation

Agent 72, 10 December 2026. **Author-level analytic reduction/exclusion, not a new original-problem count.** Scope: the zero-complement elementary-primary scalar frontier of [#4276](https://github.com/FlareZ123/sniper/issues/4276). We use A22's exact centered necessary conditions in [elementary-primary-complement-agent22.md](elementary-primary-complement-agent22.md), blob 67f19498b18c02c2c4643530255d9c02a123cce2, and the divisibility plus finite-range cover in [elementary-central-all-rank-modular-agent22.md](elementary-central-all-rank-modular-agent22.md), blob e456899caeefea10b069fb25bcb057fc17379b64. The latter is needed only for the last corollary.

## Theorem

Let p,d be distinct odd primes, p>=5, h=R-1>=2, m=d*p^h, and suppose the A22 centered scalar necessary conditions hold:
    
    2 <= u <= p-2, 1 <= l < m, d^2 <= p-2,
    (p-1) | u(u-1)(d-1)(d-2),
    u(u-1)(m-1)(m-2)=(p-1)l((p+2u)m-4u-2pl).    (1)

These conditions are a relaxation of A22's full system. Suppose p-1=M*q for a prime q. Then

    p <= 400 * (16*M^4)^(h+4).                          (2)

In particular, at every fixed rank R>=3 and fixed cofactor M, there are no solutions at sufficiently large p, for ANY admissible deletion prime d. This is a uniform finite reduction, not a finite-prime experiment. For safe primes p=2q+1 with q prime, the considerably sharper bound

    p < (25/9) * 2^(4(h+1)-2*s2(h+1))                  (3)

holds, where s2 is the binary digit sum. Consequently, assuming A22's finite-range cover, **every safe prime is excluded for ranks R=3 and R=4**, without restriction on the size of p. No conclusion of full high-rank or general elementary exclusion is made.

## 1. Centered affine transformation

If q<=d-1, then p=Mq+1<=Md<=M*sqrt(p), so p<=M^2 and (2) follows. Otherwise q divides u(u-1), since q>d-1. Thus u=aq or aq+1, 1<=a<=M-1. Put w=pl+u. Direct expansion of p times the difference in (1) gives

    2(p-1)w^2-(p-1)(p+2u)mw+p*u(u-1)m^2
       +(p+2)u(p-u)m-2u(p-u)=0.                       (4)

The polynomial on the left is invariant under (u,w) -> (p-u,pm-w). If needed make this substitution, so u=aq+1. Both before and after the substitution 0<w<pm and 2<=u<=p-2. Set b=M-a>0 and T=Mw. Thus u=(ap+b)/M, p-u=b(p-1)/M, T congruent to b mod p and 0<T<M*d*p^(h+1).

Multiplying (4) by M^2/(p-1) yields exactly

    F(T)=2(T^2-C)+m((p+2)C-A*T)+p*a*(ap+b)*m^2=0,    (5)
    C=b(ap+b), A=(3a+b)p+2b.

## 2. A second-order approximate root in the p-adic ring

Work first in the formal power series ring Q[[z]], replacing p by the indeterminate z; eventually m=d*z^h. Define

    S(z)=b*sqrt(1+(a/b)z)=sum c_i*z^i,
    c_0=b, c_i=b*binom(1/2,i)*(a/b)^i  (i>=1),
    R(z)=((3a+b)z+2b-(z+2)S(z))/4=sum r_j*z^j.

Every coefficient has denominator involving only 2 and b, which are p-units because p>M>=b. In particular

    r_0=0, r_1=a/2,
    r_2=a(a-2b)/(16b),
    r_3=a^2(b-a)/(32b^2),
    r_4=a^3(5a-4b)/(256b^3).

Since S^2=C and 4R=A-(z+2)S, substitution in (5) gives the exact formal identity

    F(S+mR)=m^2*(2R^2-A*R+z*a*(az+b)).

The bracket has zero constant and linear coefficients: its linear terms are -2b*(a/2)z+abz=0. Consequently this residual is divisible by z^(2h+2). Choose N=h+4 for h=2 and N=h+5 for h>=3. In both cases N<=2h+2. Let B be the truncation of S+d*z^h*R through degree N-1, evaluated at z=p. Then F(B)=0 mod p^N in the localization Z_(p), and B=b mod p. The exact difference factorization

    F(T)-F(B)=(T-B)*(2(T+B)-mA)

has its second factor congruent to 4b mod p, hence a unit. Therefore

    T = B mod p^N.                                    (6)

The series is used only via finite truncations and algebraic identities, not an unproved assertion about convergence of a real expansion.

## 3. Digit-size bounds force incompatible equalities

Set L=h+4, Q=2^(2L+1)*b^(L-1) and

    K=M+sum_(i=0)^L |c_i|+sum_(j=1)^4 |r_j|.

Q clears all denominators used, by the explicit coefficient formula
c_i=(-1)^(i-1)*Catalan_(i-1)*a^i/(2^(2i-1)*b^(i-1)) for i>=1, and the four formulas for r_j. Assume p>Q*K*(d+1). The integer

    Q*(T-sum_(i=0)^(h+1) c_i*p^i-d*r_1*p^(h+1))

is divisible by p^(h+2), by (6). Its absolute value is strictly less than Q*K*(d+1)*p^(h+1)<p^(h+2), using 0<T<M*d*p^(h+1). Thus this integer vanishes. Successive extraction of the next coefficients in (6) gives the rational equalities

    c_(h+2)+d*r_2=0,
    c_(h+3)+d*r_3=0,
    c_(h+4)+d*r_4=0  (when h>=3).

Indeed each cleared coefficient is an integer of magnitude <p, and reduction modulo p forces zero before division by the next power of p. The coefficients c_i for i>=1 are nonzero, and their consecutive ratio is

    2b(i+1)c_(i+1)=-a(2i-1)c_i.

The first two equalities imply

    (h+3)(b-a)+(2h+3)(a-2b)=0,
    i.e. h*a=3(h+1)b.

The next pair, when h>=3, implies

    (h+4)(5a-4b)+4(2h+5)(b-a)=0,
    i.e. 3h*a=4(h+1)b.

These are incompatible for b>0. For h=2 the first equation gives 2a=9b, and c_4+d*r_2=0 gives 8d*b^2*(a-2b)=5a^3. Substitution yields 32d=729, impossible for an integer d.

We have proved the stronger parameter-dependent necessary bound p<=Q*K*(d+1). For M>=2, |c_i|<=M^(i+1), |r_j|<=M^(j+1) for the four displayed coefficients, and K<=5*M^(L+1). Hence Q*K<=10*(4*M^2)^L. Since d+1<=2*sqrt(p), the asserted (2) follows. This argument excludes unbounded prime ranges uniformly in d, rather than enumerating prime candidates.

## 4. Safe-prime sharpening: an odd extracted digit

For M=2, q=(p-1)/2>d-1 by d^2<=p-2. Thus a=b=1. Write S_h for the truncation of sqrt(1+z) through degree h, evaluated at p. The exact common denominator Q_h of its coefficients is

    Q_h=2^(2h-s2(h)).

For i>=1 this follows from c_i=(-1)^(i-1)*Catalan_(i-1)/2^(2i-1) and v2(Catalan_(i-1))=s2(i)-1 (apply v2(n!)=n-s2(n)). The denominator exponent strictly increases, with Q_(h+1)/Q_h=2^(1+v2(h+1)). By (6), T-S_h is divisible by p^(h+1) in Z_(p). Therefore j=Q_h*(T-S_h)/p^(h+1) is an integer. The coefficient of degree h+1 in (6), with r_1=1/2, gives

    E=(Q_(h+1)/Q_h)*j - Q_(h+1)*d/2 - Q_(h+1)*c_(h+1)
      =0 mod p.

This integer E is odd: the first two terms are even for h>=2 and the last is odd by the exact denominator formula. In particular it cannot be zero. Since 0<T<2d*p^(h+1), |S_h|/p^(h+1)<1/(p-1)<=1/4 and |c_(h+1)|<=1/16 (h>=2), we have

    p<=|E|<Q_(h+1)*(3d/2+1/2)<=(5/3)*d*Q_(h+1).

Use d^2<=p-2 to conclude p<(25/9)*Q_(h+1)^2, proving (3).

For h=2, Q_3=16, yielding p<712. For h=3, Q_4=128, yielding p<45512. The A22 periodic modular cover excludes every p<=100000 at every rank. Hence the safe-prime families at R=3 and R=4 are entirely excluded, including previously uncovered p>100000, conditional on that exact finite-range certificate and the Fourier reduction.

## Verification and limitations

[AffinePrimeDigits72.lean](../sims/AffinePrimeDigits72.lean) checks the centered transformation and complement symmetry, the affine scaling, second-order residual cancellation, Hensel difference factorization, incompatible ratio equations and the h=2 integrality contradiction. Lean 4.36.0-rc2 accepted all named theorems with only propext, Classical.choice, Quot.sound. The formal-series truncation and coefficient denominator argument are proved above in ordinary mathematics; they are not yet a full Lean formalization. No independent review of this new theorem is asserted. For growing rank and cofactor the prime bound may be very large; it does not close the general centered scalar problem. The later [quadratic-norm midpoint theorem](midpoint-pell-agent72.md) supersedes this safe-prime estimate by a polynomial rank bound and excludes all safe primes for ranks 3–170 and all odd ranks 3–307, using the same A22 finite-prime cover. General high ranks below the new bound and other unbounded p-1 factorizations remain open.

The subsequent [normalized affine-norm theorem](normalized-affine-norm-agent72.md) supersedes (2) as well: for p−1=Mq, p<M^(2R)[2+4R²M+4R(1+4M)]², and a polynomial rank bound when the reduced affine numerator is 1 or 2. It also certifies all p−1=4q,6q,8q in the stated bounded rank ranges. The present p-adic derivation remains an independent analytic proof of its older bounds.
