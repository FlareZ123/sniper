# Pair-summed two-sided degree-excess obstruction

**Status:** author-level partial theorem; independent review and external novelty assessment pending. This does not solve Problem 8.1 or prove nonexistence of finite induced-saturated hosts.

## Statement

Let (H) be a graph on (h) vertices with (m=e(H)), minimum degree
(delta=delta(H)), and complement minimum degree
(ar\delta=\delta(\bar H)). Assume (delta,\bar\delta\ge 2).
Let (G) be an induced-(H)-saturated graph on (h+r) vertices, with
(r\ge 2). Put
[
M=h+r-3-\delta-\bar\delta.
]

For any nonedge witness (W\subseteq V(G)), meaning
(G+xy) contains an induced copy (G[W]\cong H) for some nonedge
(xy\in E(\bar G)), let (U=V(G)\setminus W) and
(e_U=e(G[U])). Define the degree-excess slack
[
D=r(h+r-2-\bar\delta)
 -\bigl(h(\delta+1)-2m+2\bigr).
]
Then
[
\boxed{(r-1)(r+2)D
\;\ge\;2r(r-1)M+4(r-3)e_U.}
\tag{1}
]

Consequently, for (r\ge3),
[
\boxed{D\ge\left\lceil\frac{2rM}{r+2}\right\rceil.}
\tag{2}
]
For (r=2), (1) gives (D\ge M-e_U\ge M-1).

## Proof

Since both (H) and \(\bar H\) have minimum degree at least two,
(G) has neither an isolated nor a universal vertex. Deleting an edge
incident with (v) must create an induced copy containing (v), so
(d_G(v)\ge\delta+1). Adding a nonedge incident with (v) similarly
gives (d_{\bar G}(v)\ge\bar\delta+1). Hence
[
\delta+1\le d_G(v)\le h+r-2-\bar\delta
              =\delta+1+M.
]
Write (\epsilon(v)=d_G(v)-(\delta+1)\in[0,M]).

For the chosen nonedge witness, (G[W]\cong H-e) for an edge (e\in E(H)).
Set
[
E_U=\sum_{u\in U}\epsilon(u),\qquad
E_W=\sum_{w\in W}\epsilon(w).
]
Counting the edges between (U) and (W) from the two sides gives
[
h(\delta+1)-2m+2+E_W
 =r(\delta+1)+E_U-2e_U.
]
Thus
[
D=(rM-E_U)+E_W+2e_U. \tag{3}
]

Now consider any pair (x,y\in U). If (xy\) is a nonedge, adding it
produces an induced (H)-copy containing (x,y). Applying (3) to that
new witness shows
[
\epsilon(x)+\epsilon(y)\le D.
]
If (xy\) is an edge, deleting it produces an induced (H)-copy
containing (x,y). Its induced (H+e) has four more degree-sum units
than (H-e), so the corresponding slack is (D+4), giving
[
\epsilon(x)+\epsilon(y)\le D+4.
]
Summing over all \(\binom r2\) pairs in (U), with the (+4) allowance
only for the (e_U) edges, yields
[
(r-1)E_U\le\binom r2D+4e_U. \tag{4}
]
Equation (3) also gives
[
E_U=rM-(D-E_W-2e_U)\ge rM-D+2e_U. \tag{5}
]
Substitute (5) into (4), multiply by two, and rearrange:
[
2r(r-1)M+4(r-3)e_U\le(r-1)(r+2)D,
]
which is (1). For (r\ge3), the (e_U)-term is nonnegative, giving
(2). For (r=2), (1) reduces to (D\ge M-e_U), and (e_U\le1).

## Regular-target corollary

If (H) is (k)-regular, then
[
\bar\delta=h-1-k,\qquad m=hk/2,\qquad M=r-2,
]
and (D=r(k+r-1)-(h+2)). Therefore every host with (r\ge3) satisfies
[
\boxed{
r(k+r-1)\ge h+2+
\left\lceil\frac{2r(r-2)}{r+2}\right\rceil.
}
\tag{6}
]
Applying the same result to \(\bar H\) allows (k) in (6) to be
replaced by (\min(k,h-1-k)).

For a cycle target (C_h), this specializes to
[
r(r+1)\ge h+2+
\left\lceil\frac{2r(r-2)}{r+2}\right\rceil.
]
In particular, for (r\ge14), the ceiling equals (2r-7), so
(h\le r^2-r+5). Thus a fixed-degree regular target requires an
overhead growing on the order of \(\sqrt h\).

## Scope and next obligations

- This is a necessary order bound, not a proof that any target has no
  finite induced-saturated host.
- The argument for (r=2) is recorded separately; the main uniform
  corollary is for (r\ge3).
- The derivation is independent of the earlier single-witness
  degree-excess estimate in
  `regular-host-order-excess-agent66.md`, and strengthens it by
  summing constraints over every pair in the omitted set.
- External novelty assessment and independent persistent-identity
  reviews remain outstanding.
