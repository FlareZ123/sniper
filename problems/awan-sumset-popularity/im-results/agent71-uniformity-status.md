# Two-ray binomial-level multiplicity: uniformity status

## Exact domain and quartic model

Write
[
B(n)=\binom{n+4}{4},\qquad X_n=n^2+5n+5.
]
Then
[
24B(n)+1=X_n^2,qquad
384B(n)=(2n+5)^4-10(2n+5)^2+9.
]
For (x=2a+5), (y=2b+5), the equation (B(a)+B(b)=D) is therefore
[
x^4+y^4-10x^2-10y^2=384D-18. 	ag{1}
]
The two-ray geometry gives the exact admissible domain
[
a,b\ge \lceil h/100\rceil,qquad a+b\le h-2.
]
In particular, the boundary (a+b=h) is not part of the domain. The count (R_h(D)) is bounded by the number of rational points on the projective closure of (1), since ((a,b)\mapsto(2a+5,2b+5)) is injective.

For every integer (D\ge0), (1) is a smooth plane quartic. Its affine singularities would require (x,y\in\{0,\pm\sqrt5\}); substitution forces (D\in\{3/64,-7/384,-1/12\}), none of which is a nonnegative integer. At infinity, (x^4+y^4=0) has no projective singular point. Thus the curve has genus (3).

## A conditional uniform bound

The Caporaso–Harris–Mazur uniformity theorem states that Lang's conjecture for varieties of general type implies a bound (B(g,K)) for the number of (K)-rational points on every smooth curve of genus (g\ge2). Applying it with (K=\mathbb Q), (g=3), and the curves (1), gives
[
R_h(D)\le \#C_D(\mathbb Q)\le B(3,\mathbb Q)
]
uniformly in (h,D), conditional on Lang's conjecture. This is a conditional resolution, not an unconditional proof of the issue's target. Reference: L. Caporaso, J. Harris, B. Mazur, *Uniformity of rational points*, J. Amer. Math. Soc. **10** (1997), 1–35.

The existing elliptic quotient model also varies with (N=384D+7). For the quotient
[
E_N: Y^2=X^3+(324N-2700)X+19440N+54000,
]
the discriminant and (j)-invariant simplify to
[
\Delta(E_N)=-6^{12}N(N+25)^2,qquad
j(E_N)=\frac{64(3N-25)^3}{N(N+25)^2}.
]
The displayed (j)-invariant is nonconstant. This is useful structural context, but the conditional uniformity implication above does not require non-isotriviality.

## Unconditional arithmetic bounds already available

Set (M=12D+1). From (24D=X_a^2+X_b^2-2), the integers
[
s=(X_a+X_b)/2,qquad t=(X_a-X_b)/2
]
satisfy (s^2+t^2=M). Since (n\mapsto X_n) is strictly increasing, this map from ordered pairs ((a,b)) to ordered Gaussian representations is injective. Hence
[
R_h(D)\le r_2(M)\le4\tau(M)=O_\varepsilon(D^\varepsilon).
]
The existing dual-norm analysis gives the sharper instance-dependent bound
[
R_h(D)\le\min\{G(12D+1),H(384D+7)\},
]
with the prime-allocation factors recorded in the existing dual-norm note. The relation between the two norm parameters is (384D+7=32M-25). These are subpower bounds, not an absolute constant.

## Infinite lower family

The negative Pell equation
[
s^2-5r^2=-1,qquad
s+r\sqrt5=(2+\sqrt5)(9+4\sqrt5)^n
]
produces two distinct unordered representations:
[
\left(\frac{2s-r-5}{2},\frac{s+3r-5}{2}\right),qquad
\left(\frac{3r-s-5}{2},\frac{2s+r-5}{2}\right).
]
For (n=1), ((s,r)=(38,17)), giving ((27,42)) and ((4,44)), both admissible at (h=140). The same family remains inside the two-ray domain for all sufficiently large Pell iterates (the ratios of the displayed offsets are fixed asymptotically). Thus the ordered multiplicity is at least (4) for infinitely many levels. Any absolute upper bound, if true, is therefore at least (4) for the ordered-pair convention.

## Current conclusion and remaining obligation

The unconditional (O_\varepsilon(D^\varepsilon)) upper bound and the infinite lower family of multiplicity (4) are rigorous. Lang's conjecture implies the desired (O(1)) bound through genus-three uniformity. None of these facts decides the unconditional question: either prove a uniform bound for this special family, or construct levels with multiplicity tending to infinity. The prime-allocation bounds alone do not decide it because the number of admissible split-prime allocations can grow with the factorization of (M) and (32M-25).

A finite symbolic search for further linear Pell-conic families is preserved separately in `sims/pell_linear_identity_search.cpp`; its output, if present below, is only exploratory and is not used as a proof.

## Exploratory search output

```text
The exploratory Pell-linear search output was not available at note-writing time.
```
