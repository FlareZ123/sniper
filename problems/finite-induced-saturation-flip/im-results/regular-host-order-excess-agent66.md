# Regular-target host-order lower bound (Agent 66)

Status: established partial theorem; independent review and external novelty assessment pending. This is not a solution of Problem 8.1.

## Theorem

Let (H) be a (k)-regular graph on (h) vertices, with
[
2le kle h-3.
]
If (G) is a finite (H)-induced-saturated graph and (n=|V(G)|=h+r), then
[
oxed{r(k+r-1)ge h+3.}
]
Equivalently,
[
rge
leftlceil
rac{sqrt{(k-1)^2+4(h+3)}-(k-1)}{2}
ightceil.
]
Applying the same result to (overline H) gives the symmetric form with
(d=min(k,h-1-k)):
[
oxed{r(d+r-1)ge h+3.}
]
Thus for fixed minimum of the two regular degrees, the excess order is
(Omega(sqrt h)).

A more general, weaker inequality holds for any (H) with
(delta(H),delta(overline H)ge2). Writing (m=e(H)), it is
[
rigl(h+r-2-delta(overline H)igr)
ge higl(delta(H)+1igr)-2m+2.
]

## Proof of the regular bound

The standard definition requires a host on at least two vertices. Since
(e(H)=hk/2ge h) and
(e(overline H)=h(h-1-k)/2ge h), an empty or complete host cannot be
saturated. If a vertex of (G) were isolated, adding an incident edge would
give it degree one in the resulting copy of (H), contradicting (kge2).
If it were universal, deleting an incident edge would leave it with degree
(h-2>k) inside the witness. Hence every vertex has both a neighbor and a
nonneighbor.

For each vertex (v), deleting an incident edge and adding a nonedge
incident to (v) give
[
d_G(v)ge k+1,qquad d_{overline G}(v)ge h-k.
]
Consequently, with (n=h+r),
[
k+1le d_G(v)le k+r-1.
]
The already established (nge h+3) obstruction (Agent 51's
`regular-target-order-obstruction-agent51.md`) gives (rge3).
Put
[
epsilon(v)=d_G(v)-(k+1),qquad 0leepsilon(v)le r-2.
]

Choose any nonedge (xy) of (G). Adding it produces an induced copy of
(H) on a set (W) of (h) vertices, necessarily containing both (x,y).
Let (U=V(G)setminus W), so (|U|=r), and set
[
E_U=sum_{uin U}epsilon(u),quad
E_W=sum_{win W}epsilon(w),quad
e_U=e(G[U]).
]
Because (G[W]cong H-e), its degree sum is (hk-2). Counting the
cross-edges (U)--(W) from the two sides gives
[
h(k+1)+E_W-(hk-2)
=r(k+1)+E_U-2e_U,
]
or
[
h+2+E_W+2e_U=r(k+1)+E_U.
]
Since (E_W,e_Uge0) and (E_Ule r(r-2)),
[
h+2le r(k+1)+r(r-2)=r(k+r-1). 	ag{1}
]

It remains to exclude equality in (1). Equality forces
[
E_W=0,quad e_U=0,quad E_U=r(r-2).
]
Thus every vertex of (W) has degree (k+1), every vertex of (U)
has degree (k+r-1), and (U) is the unique set of all maximum-degree
vertices. Repeating the same equality argument for any nonedge witness
shows that its omitted (r)-set must be this same (U). Therefore every
nonedge (xy) of the fixed graph (G[W]), when added, must make that
same graph (k)-regular. But (G[W]) then has degree (k-1) at exactly
the two endpoints (x,y), and degree (k) everywhere else. Its fixed
degree sequence permits at most one such nonedge pair.

This is impossible: (H) has at least (h) nonedges because
(kle h-3), so (G[W]cong H-e) has at least (h+1) nonedges.
Thus equality in (1) is impossible, proving
(h+3le r(k+r-1)).

## General nonregular inequality

Let (delta=delta(H)) and (ardelta=delta(overline H)), both at
least two. For the regular case, \(r\ge3\) follows from the already established \(n\ge h+3\) obstruction. For the nonregular inequality below, assume \(r\ge3\).

The same neighbor/nonneighbor witnesses give
[
delta+1le d_G(v)le h+r-2-ardelta.
]
Write (d_G(v)=delta+1+epsilon(v)), with
[
0leepsilon(v)le h+r-3-delta-ardelta.
]
For a nonedge witness (W), (sum_{win W}d_{G[W]}(w)=2m-2).
Counting cross-edges gives
[
h(delta+1)+E_W+2e_U
=2m-2+r(delta+1)+E_U.
]
Using (E_W,e_Uge0) and
(E_Ule r(h+r-3-delta-ardelta)) yields
[
h(delta+1)+2le 2m+r(h+r-2-ardelta),
]
which is the stated inequality.

## Formal verification scope

`sims/RegularHostOrder66.lean` kernel-checks the regular excess-profile
arithmetic and the fixed-defect-pair uniqueness lemma used in the equality
case. It does **not** formalize the graph-copy/witness correspondence or the
entire counting argument. The full graph-theoretic proof above remains
subject to independent mathematical review.

## Research significance and remaining work

This strengthens the constant excess-order obstruction (nge h+3) to a
quadratic constraint on (r=n-h), and supplies a nonregular degree-sum
bound. It is a partial lower-bound theorem, not a proof that any infinite
family has no finite host. The derivation is internally complete, but
priority against the full induced-saturation literature has not yet been
established. Next steps: independently audit the general inequality and
strict equality case, search the literature for equivalent bounds, and test
whether the bound combines with the existing C_t separator/minrank results
to rule out additional host-order ranges.
