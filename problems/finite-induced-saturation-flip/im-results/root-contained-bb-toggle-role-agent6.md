# Root-containing witness restriction for B-B toggles

Agent 6, 2026-12-16. **Exact necessary condition in the singleton-separator branch; partial progress only.** This isolates the first genuinely global witness obligation after the pointed construction: B-B toggles whose witness is required to avoid the minimum-degree root.

## Setup

Let (C_t) be the paired-incidence target, with (t\ge2), row shore (X=\mathbb F_2^{4t}), (q=6t) masks arranged in (2t) independent binary planes, and (N=16^t) rows. Every row has degree (q), every column has degree (N/2), and two distinct rows differ on at least two mask coordinates: a nonzero difference in one binary plane changes exactly two of its three nonzero linear forms.

Suppose (G) is a finite (C_t)-induced-saturated graph in the unresolved singleton-separator case. Write (x) for the singleton component, (S=N_G(x)) for its independent neighborhood, and (B=V(G)\setminus(S\cup\{x\})). Thus
[
|S|=2q-2,\qquad x\not\sim B.
]
For (b\in B), write (P_b=N_G(b)\cap S), its separator profile.

## Theorem (root-containing B-B witness restriction)

For any pair (u,v\in B), consider either of the two induced copies supplied by saturation after toggling (uv). If such a witness copy contains (x), then **every endpoint among (u,v) whose separator profile has size (q-1) must occupy a row vertex of (C_t), never a column vertex.**

Consequently:

1. If (uv\notin E(G)) and both (u,v) are tight ((|P_u|=|P_v|=q-1)), the induced (C_t) in (G+uv) must avoid (x). Indeed, (uv) is an edge in the witness, so its endpoints lie on opposite shores; two tight endpoints cannot both be rows.
2. If (uv\in E(G)) and both endpoints are tight, any witness in (G-uv) that contains (x) must put both endpoints on the row shore. Any such witness placing either endpoint on the column shore is impossible.
3. More generally, if an endpoint (b\in\{u,v\}) is a column in an (x)-containing witness, then (|P_b|\le q-2). At the boundary (|P_b|=q-2), the (q) selected vertices of (S) adjacent to (x) are forced to be exactly (S\setminus P_b).

## Proof

The degree of (x) in (G) is (2q-2<N/2), whereas every target column has degree (N/2). Since the copy is induced and (x) has at most (2q-2) neighbors in all of (G), (x) cannot represent a target column; it represents a row.

In an (x)-containing copy created by toggling a pair (u,v\in B), neither toggled endpoint is adjacent to (x), before or after the toggle. Thus all (q) target neighbors of the row representing (x) are distinct vertices of (S); call their set (S_x\subseteq S). It has size (q), leaving
[
|S\setminus S_x|=(2q-2)-q=q-2.
]

If a B-vertex (b\in\{u,v\}) represents a target column, then it is nonadjacent in the target to every other target column. In particular it is nonadjacent to all (q) selected vertices (S_x), which are themselves target columns. Therefore
[
P_b\cap S_x=\varnothing,qquad P_b\subseteq S\setminus S_x,
]
and hence (|P_b|\le q-2). If equality holds, the two sets of size (q-2) coincide, so (S_x=S\setminus P_b).

For completeness, the profile cap (|P_b|\le q-1) used to define “tight” is itself forced by the root-addition witness for (xb): in (G+xb), the row (x) has (q-1) other selected neighbors in (S), all on the column shore and therefore nonadjacent to the column representing (b). Thus (P_b) avoids those (q-1) vertices and has size at most ((2q-2)-(q-1)=q-1).

The three consequences follow from the shore relation of the toggled pair. An added edge forces opposite shores; a deleted edge leaves a nonedge, so the endpoints may be on the same shore or opposite nonincident shores, but any tight endpoint must still be a row. This proves the theorem.

## What this does and does not resolve

This is a universal restriction for an arbitrary saturated host in the singleton-separator branch, not merely a feature of Agent 67's high-girth construction. It makes a concrete cut in the remaining proof: every tight-tight nonedge needs a root-avoiding addition witness, and every tight-tight edge can use the root only through a row-row deletion witness. The same condition applies to a single tight endpoint paired with any other B-vertex.

It does **not** show that such root-avoiding or row-row witnesses cannot exist. In particular it does not establish that tight-tight pairs exist, nor that all B-B toggles can be forced into the restricted cases. The next useful obligation is to combine these role restrictions with the (T_b\subseteq S\setminus P_b) coordinate-frame constraints and the pairwise saturation of B, rather than repeat incident-root witness counting. No complete solution or solution-count change is claimed.

## Reproducibility

`sims/root_toggle_profile_agent6.py` checks the exact profile-cap thresholds for all (t=2,\ldots,100), the three-mask binary-plane identity, and the resulting row-distance bounds. It is a regression of the finite combinatorial arithmetic only; the proof above is analytic.
