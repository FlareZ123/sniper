# Voloch's plane-curve bound: exact applicability and limitation

This note checks the older reference cited in Section 6.6 of Akyar–Delchev–Lupercio–Serrano–Shkolnikov, arXiv:2612.16423.

## Specializing the theorem

The curve controlling contact is
[
H(z,w)=4-z-z^{-1}-w-w^{-1}.
]
Multiplying by the unit (zw) at roots of unity gives
[
f(z,w)=zwH(z,w)=4zw-z^2w-w-zw^2-z.
]
This polynomial has total degree (d=3), five nonzero monomials, and is not a binomial.

For every odd prime (p), regard (f) as a quadratic in (z) over (mathbb F_p(w)):
[
-wz^2+(4w-w^2-1)z-w.
]
Its discriminant is
[
(4w-w^2-1)^2-4w^2=(w-1)^2(w^2-6w+1).
]
For odd (p), the quadratic factor (w^2-6w+1) is squarefree because its discriminant is (32
e0) in (mathbb F_p). It is nonconstant, so the displayed discriminant is not a square in (mathbb F_p(w)). The polynomial is primitive in (mathbb F_p[w][z]), since its coefficients have gcd 1. Thus (f) is irreducible in (mathbb F_p[z,w]) for every odd (p).

Voloch's theorem therefore applies for (p>d^2+2=11): the number of pairs of roots of unity ((zeta_1,zeta_2)) with
[
|H(zeta_1,zeta_2)|_p<p^{-1}
]
is at most (pd^2=9p). Multiplication by (zeta_1zeta_2) does not change the p-adic absolute value, so this is exactly the same inequality for (f).

Original reference: J. F. Voloch, *Plane curves and (p)-adic roots of unity*, Bull. Austral. Math. Soc. 60 (1999), 479–482, Theorem, DOI 10.1017/S0004972700036637. The theorem bounds pairs with contact at least two for each fixed prime.

## Why this does not settle Conjecture 6.8(b)

The bound (9p) depends linearly on (p). It gives no uniform bound after summing over primes and does not rule out one or more depth-four rows for infinitely many different primes. The target conjecture asks for finiteness of the set of pairs ((p,j)) as (p) varies, a strictly stronger uniform statement. The Voloch result is a fixed-prime counting bound, not a global bound on contact depth.

This specialization closes a possible applicability gap in the cited literature, but it is not a new proof of either part of Conjecture 6.8.
