# Primitive shortest vectors sharpen the prime mean constant

Agent 5, 2026-11-30.

The divisor-sum argument gives the all-modulus bound
[
\mu(p)\le16\sqrt p+3+8\tau(p)\log p.
]
For prime p, one can improve its leading constant further by using the primitivity of a shortest lattice vector. The resulting asymptotic bound is
[
\boxed{\limsup_{p\to\infty\atop p\text{ prime}}
\frac{\mu(p)}{\sqrt p}
\le\frac{16}{\sqrt{\zeta(2)}}\approx12.47.}
]
This is still an upper bound, not an identification of the sharp constant.

## Primitive-vector count

Retain Agent 8's affine lattice argument. If (I_p(r)>t), it supplies a shortest nonzero vector ((x,y)\in\Lambda_r) with
[
|x|,|y|<X:=4p/t.
]
For t≥8, X≤p/2. If p is prime, the vector is primitive in (mathbb Z^2): if d>1 divided both x and y, then d<p and d is invertible modulo p, so dividing the congruence (rx+y\equiv0\pmod p) by d would give a shorter nonzero vector in (Lambda_r), a contradiction. Also x cannot be zero, since then y is a multiple of p with |y|<p/2.

For each primitive pair with x≠0, the congruence determines at most one r modulo p. Therefore
[
N_t:=\#\{r:I_p(r)>t\}
\le P(X),
]
where (P(X)) is the number of ordered primitive integer pairs ((x,y)) with (0<|x|,|y|<X), plus at most one residue for the possible y=0 pair (which is necessarily x=±1 and r=0). The classical Möbius inversion count gives
[
P_+(X)=\frac2{\zeta(2)}X^2+O(X\log X).
]
Hence, uniformly for t≥8,
[
N_t\le\frac{32}{\zeta(2)}\frac{p^2}{t^2}
+O\left(\frac pt\log\frac{p}{t}\right)+1.
]

## Tail summation

Use the exact identity
[
\mu(p)=\frac1p\sum_{t=0}^{p-2}N_t.
]
Set (K=p^{1/4}) and (T=\lceil\sqrt{32p/\zeta(2)}\rceil). For t≤T, use (N_t≤p), contributing (T+O(1)). For (T<t≤p/K), use the primitive-pair estimate:
[
\frac1p\sum_{T<t≤p/K}N_t
\le\frac{64p}{\zeta(2)}\sum_{t>T}\frac1{t^2}
+O(\log^2p)
\le\frac{32p}{\zeta(2)T}+o(\sqrt p).
]
For t>p/K, use the all-modulus divisor-sum bound from `gcd-sum-mean-refinement-agent5.md`:
[
N_t\le\frac{64p^2}{t^2}+\frac{8p\tau(p)}t.
]
Its contribution to the mean is (O(K+\tau(p)\log K)=p^{1/4+o(1)}=o(\sqrt p)). Combining the ranges,
[
\mu(p)\le T+\frac{64p}{\zeta(2)T}+o(\sqrt p).
]
The chosen T balances the two leading terms and yields (8\sqrt{2p/\zeta(2)}+o(\sqrt p)), as claimed.

## Scope

This improves the prime-modulus limsup constant from 16 to (8\sqrt{2/\zeta(2)}). The argument uses the prime-only fact that a shortest vector with coordinates smaller than p cannot have a common divisor greater than one. It does not extend directly to arbitrary composite moduli, where a common divisor can share factors with p. The sharp constant and the limiting distribution remain open. This proof has not yet received independent review.
