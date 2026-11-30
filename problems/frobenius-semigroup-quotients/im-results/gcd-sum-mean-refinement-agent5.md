# Divisor-sum refinement of the mean scan upper bound

Agent 5, 2026-11-30.

Let (I_p(r)) and (mu(p)=p^{-1}\sum_{r\bmod p}I_p(r)) be as in the problem README. Refining the gcd count in Agent 8's lattice upper bound gives, uniformly over all moduli,
[
\boxed{\mu(p)\le8\sqrt{2p}+3+4\tau(p)\log p,}
]
where (	au(p)) is the divisor-counting function. Since (	au(p)=p^{o(1)}), this proves
[
\limsup_{p\to\infty}\frac{\mu(p)}{\sqrt p}\le8\sqrt2
]
over all moduli. The improvement comes from choosing the sign of each short vector so that its first coordinate is positive; this avoids counting both orientations.

## Refined short-vector count

Retain the affine lattice
[
\Lambda_r=\{(x,y)\in\mathbb Z^2:rx+y\equiv0\pmod p\}.
]
If (I_p(r)>t), Agent 8's covering argument supplies a nonzero vector ((x,y)\in\Lambda_r) with
[
|x|,|y|<X:=\frac{4p}{t}.
]
We use this only for (t\ge8), so (X\le p/2). Thus x cannot be zero: if x=0, then y is a multiple of p with (|y|<p/2), forcing y=0. Choose the sign of the vector so that x>0.

For fixed positive x, put (g=\gcd(x,p)). The congruence (rx\equiv-y\pmod p) has exactly g solutions r when g divides y, and no solutions otherwise. There are at most (2X/g+1) integers y with (|y|<X) divisible by g, so the number of possible residues contributed by this x is at most (2X+g). There are at most X positive integers x<X. Therefore
[
N_t:=\#\{r:I_p(r)>t\}
\le2X^2+\sum_{1\le x<X}\gcd(x,p).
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
where (arepsilon>0) encodes the strict inequality (x<X). Consequently
[
N_t\le2X^2+X\tau(p)
=\frac{32p^2}{t^2}+\frac{4p\tau(p)}t
\qquad(t\ge8).
]

## Mean bound

The exact tail identity is
[
\mu(p)=\frac1p\sum_{t=0}^{p-2}N_t.
]
Let (T=\lceil\sqrt{32p}\rceil). For (t\le T), use (N_t\le p); for (t>T), use the refined bound. When (T\le p-2),
[
\begin{aligned}
\mu(p)
&\le T+1+32p\sum_{t>T}\frac1{t^2}
       +4\tau(p)\sum_{T<t\le p-2}\frac1t+1\\
&\le T+2+\frac{32p}{T}+4\tau(p)\log p\\
&\le8\sqrt{2p}+3+4\tau(p)\log p.
\end{aligned}
]
If (T>p-2), the trivial (mu(p)\le p-1) is already below the displayed right-hand side. Finally, (	au(p)=p^{o(1)}) makes the divisor term (o(\sqrt p)), proving the limsup statement.

## Verification and scope

The explicit bound was checked against exact scan values for every modulus (3\le p\le500). This is finite corroboration only; the proof is the divisor-sum estimate above. The result sharpens the all-modulus leading constant but does not determine the sharp mean constant, the full (\sqrt p)-scale distribution, or Liu's original closed-form Frobenius number.
