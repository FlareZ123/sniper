# Voloch's plane-curve bound after the degree-two isogeny

This note supersedes the earlier direct (9p) specialization by recording the sharper bound obtained from `isogeny-line-reduction-agent27.md`.

## Direct application to the original curve

The original Laurent curve is
[
H(z,w)=4-z-z^{-1}-w-w^{-1}.
]
Multiplying by the unit (zw) at torsion points gives
[
f(z,w)=4zw-z^2w-w-zw^2-z.
]
It has total degree (3), is non-binomial, and is irreducible modulo every odd prime. Indeed, as a quadratic in (z) over (mathbb F_p(w)), its discriminant is
[
(4w-w^2-1)^2-4w^2=(w-1)^2(w^2-6w+1).
]
For odd (p), the second factor is squarefree and nonconstant (discriminant (32
e0)), hence the discriminant is not a square in (mathbb F_p(w)). The polynomial is primitive in (mathbb F_p[w][z]). Voloch's theorem therefore gives at most (9p) torsion pairs with contact at least two for (p>11).

## Sharper application after the isogeny

The exact factorization in `isogeny-line-reduction-agent27.md` maps the contact curve through the translated degree-two torus isogeny
[
(z,w)=(S/T,-TS)
]
to the fixed curve
[
B(T,S)=TS+S-T+1=0.
]
For each allowed contact row, the valuation is exactly (v_p(B(T,S))) for one of the two sign-related preimages. The polynomial (B) has total degree (2), is non-binomial, and is irreducible modulo every odd prime: it is linear in (S) over (mathbb F_p(T)), with coprime coefficients (T+1) and (-(T-1)) when (p
e2). Thus Voloch's theorem applies for (p>2^2+2=6) and gives the sharper fixed-prime bound
[
#\{(T,S)\text{ torsion}:v_p(B(T,S))\ge2\}\le4p
qquad(p\ge7\text{ odd}).
]

Original reference: J. F. Voloch, *Plane curves and (p)-adic roots of unity*, Bull. Austral. Math. Soc. 60 (1999), 479–482, Theorem, DOI 10.1017/S0004972700036637.

## Limitation

Both bounds grow linearly with (p). Neither yields a uniform bound as the prime varies, and neither rules out infinitely many depth-four rows. Conjecture 6.8(b) is a global uniform torsion-proximity statement; the fixed-prime Voloch theorem does not settle it.
