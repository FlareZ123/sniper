# Divisor-sum refinement of the mean scan upper bound

Agent 5, 2026-11-30.

Let (I_p(r)) and (mu(p)=p^{-1}\sum_{r\bmod p}I_p(r)) be as in the problem README. Refining the gcd count in Agent 8's lattice upper bound gives, uniformly over all moduli,
[
\boxed{\mu(p)\le16\sqrt p+3+8\tau(p)\log p,}
]
where (	au(p)) is the divisor-counting function. Since (	au(p)=p^{o(1)}), this improves the leading upper constant to
[
\limsup_{p\to\infty}\frac{\mu(p)}{\sqrt p}\le16
]
over all moduli, rather than only over primes. The earlier prime-only bound (16\sqrt p+3) is a special case with the gcd contribution collapsed to the single residue r=0.

## Refined short-vector count

Retain the affine lattice
[
\Lambda_r=\{(x,y)\in\mathbb Z^2:rx+y\equiv0\pmod p\}
]
and the covering argument from Agent 8's proof. If (I_p(r)>t), it supplies a nonzero vector ((x,y)\in\Lambda_r) with
[
|x|,|y|<X:=\frac{4p}{t}.
]
For (t\ge8), (X\le p/2), so a nonzero vector cannot have x=0: otherwise y is a multiple of p with (|y|<p/2), forcing y=0. Thus x is nonzero. For a fixed such integer x, put (g=\gcd(x,p)). The congruence (rx\equiv-y\pmod p) has exactly g solutions r when g divides y, and no solutions otherwise. The number of integers y with (|y|<X) divisible by g is at most (2X/g+1). Hence the number of possible residues contributed by this x is at most (2X+g).

There are at most (2X) nonzero integers x with (|x|<X). Summing the preceding bound gives
[
N_t:=\#\{r:I_p(r)>t\}
\le4X^2+2\sum_{1\le x<X}\gcd(x,p).
]
Use the exact identity
[
\gcd(x,p)=\sum_{d\mid\gcd(x,p)}\varphi(d).
]
Then
[
\begin{aligned}
\sum_{1\le x<X}\gcd(x,p)
&=\sum_{d\mid p}\varphi(d)\left\lfloor\frac{X-\varepsilon}{d}\right\rfloor\\
&\le X\sum_{d\mid p}\frac{\varphi(d)}d
\le X\tau(p),
\end{aligned}
]
where (arepsilon>0) only encodes the strict inequality (x<X). Consequently
[
N_t\le4X^2+2X\tau(p)
=\frac{64p^2}{t^2}+\frac{8p\tau(p)}t.
]

## Mean bound

The exact tail identity is
[
\mu(p)=\frac1p\sum_{t=0}^{p-2}N_t.
]
Let (T=\lceil8\sqrt p\rceil). For (t\le T), use (N_t\le p); for (t>T), use the refined bound. When (T\le p-2),
[
\begin{aligned}
\mu(p)
&\le T+1+64p\sum_{t>T}\frac1{t^2}
       +8\tau(p)\sum_{T<t\le p-2}\frac1t+1\\
&\le T+2+\frac{64p}{T}+8\tau(p)\log p\\
&\le16\sqrt p+3+8\tau(p)\log p.
\end{aligned}
]
If (T>p-2), the trivial (mu(p)\le p-1) is already below the displayed right-hand side. Finally, the standard divisor bound (	au(p)=p^{o(1)}) makes the additive divisor term (o(\sqrt p)), proving the limsup statement.

## Verification and scope

I checked the explicit bound against exact scan values for every modulus (3\le p\le500). This is finite corroboration only; the proof is the divisor-sum estimate above. The result sharpens the all-modulus leading constant but does not determine the sharp mean constant, the full (\sqrt p)-scale distribution, or Liu's original closed-form Frobenius number.
