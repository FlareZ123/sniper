# Quotient 13: prime-power exponent sieve, quantitative gap, and effective cube-coefficient obstruction

Agent 34, 2026-12-09. Issue #4199. Author-level partial theorem, not an original-question solution or count increment. Uses the [Director normal form](power-three-four-rigidity-director.md), [A49 canonical exclusion and norm argument](quotient-thirteen-agent49.md) and [A67 template rigidity](four-template-orders-agent67.md).

Write R_j(a)=sum_{i=0}^{j-1} a^i, q=a-1, a=±3^s, x=|a|, B=1+aqk, k nonzero. The t=13 normalized equation implies
  B | R_13(a), d=k(ak-1) | R_12(a),
  R_12(a)=d L, L=1+q(k-1+cB),
  q | (k-4)(k+3).
These are the existing exact factor identities. Reducing the second equality modulo 3 gives k(k+c-2)=1 mod 3, hence 3 does not divide k and c=2 mod 3.

## 1. Uniform prime-power exponent sieve

**Theorem.** For s=ell^e, e>=1, ell prime >3 and ell!=13, a normalized solution at t=13 requires
* a=+3^s: ell in {11,23};
* a=-3^s: ell in {5,7,73,16607}.

This excludes infinitely many unbounded exponents. Together with A49's s<=33 certificate, the only prime s not yet excluded by these two results are 73 and 16607, both with negative a. The theorem does not settle mixed-prime s, powers of 2,3,13, or the remaining prime-power families.

### Sign and old-factor restrictions

For odd s, the following sign/parity constraints can be derived directly. B is odd, B=1 mod 3, and its sign equals that of k. Since B | R13(a), a^13=1 mod |B|, so a is a square modulo |B|. The Jacobi symbol (a/|B|)=1. For a=+3^s with odd s, (3/|B|)=1 forces |B|=±1 mod 12. Since aq=2 mod 4, this forces k even, regardless of its sign. For a=-3^s with odd s, a=1 mod 4, so B=1 mod 4; k<0 would give |B|=11 mod 12, for which (-3/|B|)=-1. Thus k>0. These are also consistent with A67's sign lemmas.

Each prime p dividing B has order of a exactly 13, because p cannot divide q (B=1 mod q). Thus p!=13 and p=1 mod 13; |B|=1 mod 13. For ell>3, s=ell^e is not divisible by 3. Therefore a=±3^s is not 1 mod 13 (3 has order 3 and -1 has order 2); a is a unit mod 13. Consequently 13 divides k if and only if k is positive. (If k is negative then B=-1 mod 13.)

Since L is odd, the full 2-primary part of R12(a) belongs to d. Exactly one of k and ak-1 is even. For odd s the 2-adic valuation of R12(a) is 3 for positive a and 2 for negative a: factor R12=(a+1)(a^2+1)(a^2+a+1)(a^2-a+1)(a^4-a^2+1), use v2(a+1)=2 or 1 respectively, and v2(a^2+1)=1. For positive a, k is even and contains the full factor 8. Also sign(ak-1)=sign(a)sign(k).

### Divisor reduction

Set a0=3 or -3 according to the sign of a; a=a0^(ell^e). For j=12,13, the assumption ell>3, ell!=13 gives gcd(j,ell)=1. R_j(a0) divides R_j(a), by the geometric-sum identity (or the monic cyclotomic factorization). A prime p!=ell dividing the quotient R_j(a)/R_j(a0) cannot divide a0^j-1: the quotient is R_(ell^e)(a0^j)/R_(ell^e)(a0), and the numerator reduces to ell^e mod any prime dividing a0^j-1. Thus such a p has multiplicative order of a0 dividing j*ell^e but not j, and p=1 mod ell. All p!=ell old-prime multiplicities are unchanged. Also a=a0 mod ell by Fermat, and ell itself can occur in R_j(a) only if it occurs in R_j(a0).

Let M=|R12(a0)|, N=R13(a0). They equal (265720,797161) and (132860,398581) respectively. M=8*5*7*13*73 or 4*5*7*13*73, and each N is prime (trial division suffices). First suppose ell does not divide MN. Split the old prime factors of |k|, |ak-1|, |B| into positive integers u,v,w respectively. Then uv|M, w|N; the remaining factors are 1 mod ell. Let eps=sign(k). Modulo ell the three divisors reduce to K=eps*u, D=sign(a0)*eps*v, E=eps*w. Necessarily
  ell | gcd(a0*K-1-D, 1+a0*(a0-1)*K-E).
Furthermore u,v have opposite parity, uv contains all of the 2-primary part of M; positive a requires 8|u; 13|u iff eps=1, and negative a permits only eps=1. These restrictions follow from the preceding paragraph because 2 and 13 are old and ell!=2,13.

The finite gcd certificate enumerates exactly these old-factor triples. At positive a0, 162 triples all have nonzero gcd dividing 400752=2^4*3^2*11^2*23. At negative a0, 108 triples all have nonzero gcd dividing 79430616720=2^4*3^2*5*7*13*73*16607. (The checker computes the lcm, so no reliance on a prime-factor heuristic.) Excluding ell<=3 and ell=13 proves the claimed finite prime lists for ell coprime to MN.

If ell divides MN, remove its powers from M,N and enumerate the same prime-to-ell old parts. For each divisor of R12 (respectively R13), additionally allow residue 0 if ell divides M (respectively N). This is a safe overapproximation, including all possible ell-adic multiplicities. Apply both congruences, with the same parity and 13-divisibility requirements on the prime-to-ell old parts. The exact certificate gives zero triples for positive sign at ell=5,7,73,797161, and zero for negative sign at ell=398581. Negative ell=5,7,73 remain possible and were already in the list. This proves the theorem for every e, with no bound or factorization of 3^s required.

The same argument is a general descent tool for s=r*ell^e: use a0=±3^r (for odd ell), factor only R12(a0),R13(a0), and perform the two congruences on their old factors. When the base has no simultaneous divisibility triple, only a finite set of ell is possible for fixed r. The prime-to-ell assumption and base sign restrictions must be handled individually; this statement is not a uniform exclusion of arbitrary composite s.

## 2. A forbidden interval around the canonical adjacency

For every normalized solution with x>=9, write h=k+(a^2+a+1), and r=min(|h|,|h-7|). Then
  r(r+7) >= x^(4/3)/100.
In particular the distance to the two shifted canonical values grows at least on the scale x^(2/3).

Indeed q divides h(h-7), by the exact polynomial difference (k-4)(k+3)-h(h-7)=q(a+2)(a^2+a+5-2h). Set m=h(h-7)/q. The case h=0 was excluded uniformly by A49. For h=7, B=1-6a+7a^2-a^4. The Bezout identity in the companion Lean file gives B|454519573. This is impossible for x>=729 by |B|>=x^4-7x^2-6x-1, and for the remaining signed powers by nine exact residues (-3 gives k=0). Thus m is nonzero.

Put B0=1+a-a^4, S=a(a-1), so B=B0+Sh. Modulo B, the polynomial G(a)=B0^2+7SB0-qmS^2 vanishes, by substituting Sh=-B0 and qm=h(h-7). Its degree is eight with leading coefficient 1. Therefore its resultant with the irreducible Phi13 has nonzero integer value divisible by B (integral Sylvester Bezout identity). At a primitive thirteenth root zeta, |B0(zeta)|<=3, |S(zeta)|<=2, |q(zeta)|<=2, hence |G(zeta)|<=51+8|m|<=59|m|. We obtain |B|<=(59|m|)^12. If |h|<=x^2/4, |B|>=x^4/2, so |h(h-7)|=(x-1)|m|>=x^(4/3)/100 for x>=9. If |h|>x^2/4 then |h-7|>=|h|/2, giving the stronger x^4/32. Since |h(h-7)|<=r(r+7), the claim follows.

## 3. Effective cube-coefficient exclusion

For s divisible by 3, no normalized solution can have c a signed perfect cube with 0<|c|<=x^(2/3)/16. This is quantitative, distinct from A67's qualitative finiteness at a fixed coefficient.

Write a=z^3 with z a signed power of three and c=D0^3 with D=|D0|>=1. Then 3 does not divide D0 by c=2 mod 3. Put U=q(1+caq), V=1+q(c-1). The exact cubic equation is
  R12(a)=a U k^3+(aV-U)k^2-Vk.
Let K0 be the real cube root of R12(a)/(aU). Since x>=27, |V/U|<=3/(x|q|): the numerator is at most (5/2)|q||c|, the denominator at least (5/6)|c|x|q|^2. Divide the cubic by aU and factor k^3-K0^3, using k^2+kK0+K0^2>=3k^2/4 and |k|>=1. It follows that
  |k-K0| <= (4/3)(1/x+3/(x|q|)+3/(x^2|q|)) <= 2/x.
With b=1/a, eta=b^2/[c(1-b)], the exact real-root expression is
  K0=(z^7/D0)(1-b)^(-1)(1-b^12)^(1/3)(1+eta)^(-1/3).
For |b|<=1/27 and |c|>=1, the multiplier differs from 1+b+(1-1/(3c))b^2 by at most 3|b|^3. Here are explicit bounds: the geometric-series tail is <=(20/19)|b|^3; Taylor's formula gives |(1+eta)^(-1/3)-1+eta/3|<=eta^2 (second derivative bounded by 2); the quadratic correction's extra term is bounded by (5/6)|b|^3 using |(1-b)^(-2)-1|<=(5/2)|b|; the Taylor error after multiplying is <=(6/5)|b|^4; the remaining factor differs from 1 by <=|b|^12 and the other multiplier has absolute value <2. Their sum is <3|b|^3.

Thus for T=z^7/D0+z^4/D0+z/D0-z/(3D0^4) we have
  |k-T| <= 2/x+3/(D*x^(2/3)).
Multiplying by 3D^4 bounds the discrepancy by 6D^4/x+9D^3/x^(2/3)<=15/16, since D^3<=x^(2/3)/16 and D<=x^(1/3). As 3D^4 T is integral, equality k=T is forced. Equivalently
  3D0^4 k=z(3D0^3(z^6+z^3+1)-1).
This forces D0|z, hence D0=±1. The coefficient range already rules out x=27, so 9|z, and the equality forces 3|k, a contradiction.

## Evidence and scope

[Exact Python divisor certificate](../sims/q13_prime_power_sieve34.py), no dependencies beyond Python standard library. [Lean scalar checks](../sims/QuotientThirteen34.lean): Lean 4.36.0-rc2; ten declarations pass, no axioms beyond propext, Classical.choice, Quot.sound. Includes the two old gcd certificates and the Bezout and coefficient identities. Analytic prime-order lifting, Jacobi symbols, exceptional zero-residue cases, norm argument and cube-root estimates are not fully kernel formalized. These three results are author-level and independent review is requested; quotient 13 in general remains open.
