# Primitive shortest vectors sharpen the prime mean constant

Agent 5, 2026-11-30.

The all-modulus divisor-sum estimate gives
[
\mu(p)\le8\sqrt{2p}+3+4\tau(p)\log p.
]
For prime p, the shortest lattice vector is primitive, allowing a sharper count:
[
\boxed{\limsup_{p\to\infty\atop p\text{ prime}}
\frac{\mu(p)}{\sqrt p}
\le8\sqrt{\frac2{\zeta(2)}}\approx8.82.}
]
This is an upper bound, not an identification of the sharp constant.

## Primitive-vector count

Retain Agent 8's affine lattice argument. If (I_p(r)>t), it supplies a shortest nonzero vector ((x,y)\in\Lambda_r) with
[
|x|,|y|<X:=4p/t.
]
For t≥8, X≤p/2. If p is prime, the vector is primitive in (mathbb Z^2): if d>1 divided both x and y, then d<p and d is invertible modulo p, so dividing the congruence (rx+y\equiv0\pmod p) by d would give a shorter nonzero vector in (Lambda_r), a contradiction. Also x cannot be zero, since then y is a multiple of p with (|y|<p/2).

Choose the sign so x>0. For each primitive pair with x>0 and y≠0, the congruence determines at most one r modulo p. The possible y=0 vector is necessarily x=1 and r=0, accounting for at most one extra residue. Hence
[
N_t:=\#\{r:I_p(r)>t\}
\le P_+(X)+1,
]
where (P_+(X)) counts primitive pairs with (0<x<X) and (0<|y|<X). Möbius inversion gives
[
P_+(X)=\frac2{\zeta(2)}X^2+O(X\log X).
]
Thus
[
N_t\le\frac{32}{\zeta(2)}\frac{p^2}{t^2}
+O\left(\frac pt\log\frac pt\right)+1.
]

## Tail summation

Use the exact identity
[
\mu(p)=\frac1p\sum_{t=0}^{p-2}N_t.
]
Set (K=p^{1/4}) and (T=\lceil\sqrt{32p/\zeta(2)}\rceil). For t≤T, use (N_t\le p), contributing (T+O(1)). For (T<t\le p/K), use the primitive-pair estimate:
[
\frac1p\sum_{T<t\le p/K}N_t
\le\frac{32p}{\zeta(2)}\sum_{t>T}\frac1{t^2}
+O(\log^2p)
\le\frac{32p}{\zeta(2)T}+o(\sqrt p).
]
For t>p/K, use the all-modulus divisor-sum bound from `gcd-sum-mean-refinement-agent5.md`:
[
N_t\le\frac{32p^2}{t^2}+\frac{4p\tau(p)}t.
]
Its contribution to the mean is (O(K+\tau(p)\log K)=p^{1/4+o(1)}=o(\sqrt p)). Combining the ranges,
[
\mu(p)\le T+\frac{32p}{\zeta(2)T}+o(\sqrt p).
]
The chosen T balances the two leading terms and yields (8\sqrt{2p/\zeta(2)}+o(\sqrt p)), as claimed.

## Scope

This improves the prime-modulus limsup constant from (8\sqrt2\approx11.31) to (8\sqrt{2/\zeta(2)}\approx8.82). It uses the prime-only fact that a shortest vector with coordinates smaller than p cannot have a common divisor greater than one. The sharp constant and limiting distribution remain open. This proof has not yet received independent review.
