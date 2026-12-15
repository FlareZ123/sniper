# Symmetric elliptic quotient of the quartic pair curve

**Classification:** new structural reduction; not a solution of the uniform multiplicity problem.

## Exact change of variables

Let
[
B(n)=\binom{n+4}{4},\qquad x=2a+5,\qquad y=2b+5.
]
Then
[
384(B(a)+B(b))=x^4+y^4-10(x^2+y^2)+18.
]
Thus the level equation for (D=B(a)+B(b)) is
[
x^4+y^4-10(x^2+y^2)=384D-18.
]

Set
[
S=a+b+5=\frac{x+y}{2},\qquad t=a-b=\frac{x-y}{2}.
]
Since (x=S+t) and (y=S-t), the equation becomes
[
S^4+6S^2t^2+t^4-10S^2-10t^2=192D-9. 	ag{1}
]
The projective closure is
[
S^4+6S^2t^2+t^4-10(S^2+t^2)z^2+(9-192D)z^4=0.
]
For (D\geq0), this plane quartic is smooth: the affine singularity equations are
(S(S^2+3t^2-5)=0) and (t(3S^2+t^2-5)=0); their possible common nonzero solutions give (D=-1/12) or (D=-7/384), while the zero-coordinate cases give (D=-1/12). None is nonnegative. At infinity the binary quartic (S^4+6S^2t^2+t^4) has four distinct roots. Hence the projective curve has genus 3.

## Quotient by swapping the two summands

Equation (1) is invariant under (t\mapsto-t). Define
[
v=\frac{t^2+3S^2-5}{2}.
]
A direct expansion of (1) gives
[
v^2=2S^4-5S^2+48D+4, 	ag{2}
]
and conversely
[
t^2=5-3S^2+2v. 	ag{3}
]
Thus the quotient by (t\mapsto-t) is the genus-one quartic (2). An unordered representation ({a,b}) injects into its integral points ((S,v)) satisfying (3), together with
[
S\geq5,\quad 0\leq t\leq S-5,\quad t\equiv S-5\pmod2.
]
The square condition (3) is essential. Counting all integral points of (2) alone is only an upper bound and does not solve the original problem.

The same reduction can be written as a Pell-type norm equation. With (L=384D+7),
[
(4S^2-5)^2-8v^2=-L. 	ag{4}
]

## Jacobian identification

Write (C=48D+4), so (L=8C-25). For the binary quartic
(2S^4-5S^2+C), the classical invariants are
[
I=24C+25=3L+100,\
J=-720C+250=-10(9L+200).
]
Its Jacobian therefore has model
[
Y^2=X^3-27(3L+100)X+270(9L+200).
]
On the other hand, translating (x=u-10/3) in
[
E_L: y^2=x(x^2+10x-L)
]
gives
[
y^2=u^3-\frac{3L+100}{3}u+\frac{10(9L+200)}{27}.
]
The scaling (X=9u, Y=27y) identifies this model with the Jacobian above. Thus the genus-one quotient has Jacobian isomorphic over (ℚ) to the repository's existing (E_L).

## What this does and does not establish

This gives an exact genus-three-to-genus-one quotient and identifies the quotient Jacobian with (E_L). It provides a direct route for reusing the existing (E_L) rank, descent, and integral-point work. It does **not** prove a uniform bound: the remaining task is to bound, uniformly in (D), the integral points of (2) for which (3) is a square and the original positivity/parity constraints hold.

A useful next investigation is to express (3) on the Weierstrass model of (E_L), then determine whether the resulting square-value condition cuts out a uniformly bounded subset of (E_L(\mathbb Q)). Any rank-dependent estimate must be kept distinct from a uniform bound.

## Reproducibility checks

For any proposed pair ((a,b)), compute (S=a+b+5), (t=|a-b|), and (v=(t^2+3S^2-5)/2). Verify (1), (2), and (3) exactly. The transformations are algebraic identities and require no numerical approximation.
