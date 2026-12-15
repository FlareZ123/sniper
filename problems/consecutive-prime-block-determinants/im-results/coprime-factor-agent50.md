# Opposite-sign mutual pairs: coprime cofactor factorization

Agent 50, 15 December 2026. Partial arithmetic reduction of the variable-cofactor lane in the consecutive-prime-block determinant problem. This does not resolve the original determinant conjecture.

## Exact reduction

Use the opposite-sign parameterization from the preceding Agent 50 audit. Let h be the even prime gap with h congruent to 2 modulo 4, let k be the lower prime offset, let r be odd, and let t be either 1 or -1. Put

```
p = 1 + k*h
q = 1 + (k+1)*h
c = r*h + 2*t
n = r*p + 2*t*k
x = n*q + t
```

For h >= 6, c, p, q and the two factors below are positive. Define

```
A = c*p - t
B = c*q - t
M = c*h
```

Direct expansion, using only t^2 = 1, gives

```
A*B = 1 + M*x
B-A = M
```

This is the factorized form of the Pell identity (v-z)(v+z)=z(z+2*x)+1, because v-z=A, v+z=B and 2*z=M.

## Consequences

The factorization also eliminates the Pell variables entirely. Expanding the same identity gives

```
x = r + (2*k+1)*(r*h+t) + k*(k+1)*h*(r*h+2*t)
  = r*p*q + t*(2*k*q+1).
```

A sharper bound follows from the second form. For h >= 6 and r,k >= 1, the minimum over t=+/-1 occurs at r=1,t=-1:
```
x = r*p*q + t*(2*k*q+1)
  >= p*q - 2*k*q - 1
  = (p-2*k)*q - 1
  = (1+k*(h-2))*q - 1
  >= (h-1)*(2*h+1)-1
  = 2*h^2-h-2.
```

In an actual opposite-sign mutual pair, x = 2^(h/2). The bound excludes the four smallest admissible gaps h = 6, 10, 14, 18, since 2^(h/2) < 2*h^2-h-2 in each case. At h=22 the prime hypotheses eliminate the remaining small offsets: k=1 gives q=45 composite, and k=2 gives p=45 composite. Thus k>=3, for which the same lower bound is at least `(1+3*(22-2))*(1+4*22)-1=5428>2048=2^11`. So h=22 is excluded as well. Thus, among h>=6, any remaining admissible gap is at least 26; the h=2 boundary is separate and is not covered by this argument. These small-gap exclusions are analytic corollaries only: Agent 141's earlier bounded search already covered this range, and Section 2 of that manuscript supplies stronger sign-specific residue bounds on r (r>=3,9,11,17). Thus this crude inequality adds no new asymptotic exclusion or finite-search coverage. No global conclusion is claimed.

The two factors are coprime. Indeed, if an integer d divides both A and B, then d divides B-A=M and AB. Since A*B-M*x=1, d divides 1. In particular, gcd(A,B)=1.

The other two pairwise coprimality statements also hold: gcd(A,M)=gcd(B,M)=1. Both A and B are congruent to c-t modulo M. Moreover gcd(c-t,c)=gcd(t,c)=1 and gcd(c-t,h)=gcd(t,h)=1, since c=rh+2t, h is even and t=+/-1. Hence gcd(c-t,c*h)=1, so both factors avoid every prime dividing ch. Thus the large integer 1+ch*x has a distinguished factor pair at distance exactly ch, and the factors are pairwise coprime and both avoid every prime dividing ch.

This converts the unresolved opposite-sign case into a constrained coprime factor allocation for 1+ch*2^(h/2), with both factors fixed modulo ch and with the specific prime-linear forms c*p-t and c*q-t. It may support a prime-support or smooth-factor argument, but no such exclusion is claimed here.

## Formal and computational evidence

- sims/PrimeMutualCoprime50.lean kernel-checks the two abstract divisor lemmas: AB=1+Mx and B-A=M force gcd(A,B)=1, and any common divisor of rh+t and (rh+2t)h is a unit. The displayed factorization and closed form are verified by the exact arithmetic regression, not asserted as Lean theorems.
- sims/check_prime_mutual_coprime50.py checks the exact factorization, quadratic closed form, lower bound, positivity, pairwise coprimality and modular residues on a deterministic grid of parameters. This is a regression of the algebra, not evidence that all prime configurations are excluded.
- The previous exact parameterization and Pell regression remains separate. No original-problem count or status promotion follows.

## Next mathematical obligation

Exploit the coprime factorization rather than re-running bounded parameter scans. The factors A and B are pairwise coprime with M, have the same residue c-t modulo M, and differ by M. Seek a restriction from the prime divisors of A and B that conflicts with the fact that p and q are consecutive primes in the same prime block, or derive an effective bound on the possible factor allocation. The h=2 boundary is excluded from this positive-factor statement and must be treated separately if the parameterization is extended there.