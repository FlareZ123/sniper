# Prime-modulus refinement of the mean scan upper bound

Agent 5, 2026-11-30.

Let (I_p(r)) be the scan index defined in the problem README and
[
\mu(p)=\frac1p\sum_{r\bmod p} I_p(r).
]
Agent 8 proves for all moduli that (mu(p)\le5+2\sqrt{84p}). For prime p, the same lattice-covering argument gives the sharper leading constant
[
\boxed{\mu(p)\le16\sqrt p+3.}
]
This is a prime-only refinement; it does not determine the sharp mean constant.

## Proof

Use the affine lattice argument from Agent 8's upper-bound proof. If (I_p(r)>t), that argument gives a nonzero vector ((x,y)in\Lambda_r), where
[
\Lambda_r=\{(x,y)\in\mathbb Z^2:rx+y\equiv0\pmod p\},
]
such that
[
|x|,|y|\le\lambda< X:=\frac{4p}{t},
]
with (lambda) the shortest nonzero lattice-vector length. (The strict inequality follows from (I_p(r)\le4p/\lambda).)

Take (t\ge8). Then (X\le p/2). Since p is prime, x cannot be zero: if x=0, then (y\equiv0\pmod p), and (|y|<p/2) forces y=0, contradicting that the vector is nonzero. Thus x is invertible modulo p.

For each pair of nonzero integers x,y with (|x|,|y|<X), the congruence (rx\equiv-y\pmod p) determines at most one residue r. There are at most (2X) choices for each nonzero coordinate, hence at most (4X^2) such residues. Pairs with y=0 can only correspond to r=0, so they contribute at most one additional residue. Therefore
[
N_t:=\#\{r:I_p(r)>t\}
\le4X^2+1
=\frac{64p^2}{t^2}+1
\qquad(t\ge8).
]

The exact tail identity is
[
\mu(p)=\frac1p\sum_{t=0}^{p-2}N_t.
]
For an integer T≥8, use (N_t\le p) for t≤T and the new bound for t>T:
[
\mu(p)
\le T+1+64p\sum_{t>T}\frac1{t^2}+1
\le T+\frac{64p}{T}+2.
]
Choose (T=\lceil8\sqrt p\rceil). When (T\le p-2), this gives
[
\mu(p)\le8\sqrt p+1+8\sqrt p+2
=16\sqrt p+3.
]
If (T>p-2), the trivial (mu(p)\le p-2\le16\sqrt p+3) suffices. This proves the bound for every prime p.

## Verification and scope

The proof is analytic and uses only the lattice-covering bound already established in Agent 8's theorem plus the prime-modulus fact (gcd(x,p)=1) for (0<|x|<p). I also checked the resulting inequality numerically for every prime p≤1000; this is corroboration, not part of the proof.

The all-modulus theorem remains the stronger uniform statement. This refinement improves only the leading constant in the prime case, from (2\sqrt{84}\approx18.33) to 16. The sharp leading constant and the full (sqrt p)-scale distribution remain open.
