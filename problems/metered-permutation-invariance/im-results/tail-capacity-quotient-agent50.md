# Exact first-tail-run quotient for narrow tails

**Status:** established transfer reduction; not a solution of Metered Parking Conjecture 1. No Lean kernel check has yet been performed.

## Scope and motivation

The existing first-tail-run transfer implementation required a tail of length (G=n-L\ge t+2). That restriction excluded the small-(n) 10\(\to\)11 frontier, where a tail can be full or have only one vacancy. The missing cases are not exceptional approximations: they have exact, simpler transition rows and can be handled without retaining the hidden tail order.

Let the low prefix be ([0,L)), the tail be ([L,n)) of length (G), and let (h) be the number of frozen queue ages in the tail. The projection records (i) the exact age at each occupied low-prefix site and (ii) the set (R\) of ages in the maximal occupied run beginning at (L). Write (r=|R|), and let (B\) be the full set of frozen ages in the tail. For the low-prefix holes (y_0<\cdots<y_{K-1}), put
\[
g_j=y_{j+1}-y_j\quad(j<K-1),\qquad g_{K-1}=L-y_{K-1}.
\]
For a terminal potential (f), use (v(S)) for the value with the new age in the far tail, (u(S)) for the value with it in the leading run, and (z_j(S)) for the value with it in low hole (j). Set
\[
P(S)=\sum_{j<K}g_jz_j(S),\qquad z(S)=z_{K-1}(S),\qquad
\operatorname{base}(S)=Gv(S)+P(S),\qquad
\operatorname{slope}(S)=z(S)-v(S).
\]
The row is the minimum over a **single common physical completion** of the whole weighted preference sum; minimising the branches independently would be unsound.

## Exact capacity cases

Feasibility is part of the quotient: (h>G) is impossible; if (h=G), the tail is full and the only possible leading-run set is (R=B). If (h<G), every subset (R\subseteq B) can be realised by ordering the unrecorded ages around the first tail hole.

For a partial predecessor (no departure), the tail contribution beyond the low-prefix term is:
- (h=G): zero; all tail preferences are redirected to the last low hole, already accounted for by (P(B)+Gz(B)).
- (h=G-1): ((G-r)u(B)). There is one tail hole; every preference from that hole to the end fills it, making the tail full.
- (h\le G-2):
\[
Gv(R)+\min_{S\subseteq B\setminus R}(|S|+1)\bigl(u(R\cup S)-v(R)\bigr).
\]
The low-prefix contribution in this last case is (P(R)+r z(R)).

For a full predecessor, the active oldest age may be in a low hole or in the tail:
- If (h+1>G), it cannot be in the tail.
- If (h+1=G), a tail-oldest state has a full tail and necessarily (R=B). Its row is the leading-run formula below with (r+1=G), so the far-tail term vanishes.
- If (h+1=G-1), there is exactly one hole in the full input tail. For an oldest age in the suffix after the first hole, all (G-r) tail preferences fill that unique hole, and the tail contribution is
\[
(G-r)\min_{S\subseteq B\setminus R}u(R\cup S).
\]
- If (h+1\le G-2), the existing two-or-more-hole far-tail formula applies:
\[
Gv(R)+\min_{S\subseteq B\setminus R}\min\left\{
(|S|+1)d_S,\ (|S|+2)d_S,\ (|B\setminus R|+2)d_S
\right\},\quad d_S=u(R\cup S)-v(R).
\]
- If the oldest age is in the leading run, for every feasible (G\) the exact row is
\[
\min_{S\subseteq R}\left(P(S)+(r+1)z(S)+(G-r-1)v(S)\right).
\]
- If it is in low hole (j), the low-prefix term is adjusted by
\[
w_j\bigl(z_{j-1}(R)-z_j(R)\bigr),\quad
w_j=g_j+\mathbf1_{j=K-1}r,
\]
where (z_{-1}=0), and the partial-predecessor tail contribution above is then added.

These cases give a complete finite row formula for the first-tail-run projection; they include the full-tail, one-hole, and two-or-more-hole regimes. In particular, they remove the former (G\ge t+2) restriction. The derivation depends on ordering the unrecorded tail ages to realise each subset (S), while holding that same completion fixed across every preference branch.

## Independent finite validation

A separate literal-queue oracle compared every projected row with the minimum over all concrete queues in its fibre and all successful preferences. The tested grid was:
- (3\le n\le8), (1\le t\le\min(4,n-2));
- (0\le L\le n-t+1), i.e. (G\ge t-1);
- both score signs, one affine terminal score and one deterministic pseudorandom terminal score per configuration;
- five backward transfer steps.

The run passed **352 configurations, 94,460 projected rows, and 445,500 literal queue steps**. This is finite implementation validation, not a proof of the original conjecture. The algebraic case analysis above is the general argument; a Lean formalisation remains desirable.

## Consequence for the open frontier

This removes the state-space restriction that prevented applying the first-tail-run method with (G=t-1), which is available at (n=17) with (L=8) for (t=10) and (L=7) for (t=11). The resulting state spaces are substantially larger than the earlier (G\ge t) runs. No (n=17) cycle inequality or 10\(\to\)11 certificate has yet been established. The next decision is whether the tighter (G=t-1) quotient yields a common growth factor; if not, use a mixed spatial-age quotient or a direct finite-length comparison rather than presenting the hazard-separator route as successful.
