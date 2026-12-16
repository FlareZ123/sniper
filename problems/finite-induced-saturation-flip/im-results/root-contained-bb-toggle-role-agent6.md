# Root-containing witness restriction for B-B toggles

Agent 6, 2026-12-16. **Exact necessary condition in the singleton-separator branch; partial progress only.** This isolates the first genuinely global witness obligation after the pointed construction: B-B toggles whose witness is required to avoid the minimum-degree root.

## Setup

Let C_t be the paired-incidence target, with t >= 2, row shore F_2^(4t), q = 6t masks arranged in 2t independent binary planes, and N = 16^t rows. Every row has degree q, every column has degree N/2, and two distinct rows differ on at least two mask coordinates: a nonzero difference in one binary plane changes exactly two of its three nonzero linear forms.

Suppose G is a finite C_t-induced-saturated graph in the unresolved singleton-separator case. Write x for the singleton component, S = N_G(x) for its independent neighborhood, and B = V(G) minus (S union {x}). Thus |S| = 2q-2 and x is nonadjacent to B. For b in B, write P_b = N_G(b) intersect S, its separator profile.

## Theorem (root-containing B-B witness restriction)

For any pair u,v in B, consider either of the induced copies supplied by saturation after toggling uv. If such a witness copy contains x, then **every endpoint among u,v whose separator profile has size q-1 must occupy a row vertex of C_t, never a column vertex.**

Consequently:

1. If uv is a nonedge and both u,v are tight (|P_u| = |P_v| = q-1), the induced C_t in G+uv must avoid x. Indeed, uv is an edge in the witness, so its endpoints lie on opposite shores; two tight endpoints cannot both be rows.
2. If uv is an edge and both endpoints are tight, any witness in G-uv that contains x must put both endpoints on the row shore. Any such witness placing either endpoint on the column shore is impossible.
3. More generally, if an endpoint b in {u,v} is a column in an x-containing witness, then |P_b| <= q-2. At the boundary |P_b| = q-2, the q selected vertices of S adjacent to x are forced to be exactly S minus P_b.

## Proof

The degree of x in G is 2q-2 < N/2, whereas every target column has degree N/2. Since the copy is induced and x has at most 2q-2 neighbors in all of G, x cannot represent a target column; it represents a row.

In an x-containing copy created by toggling a pair u,v in B, neither toggled endpoint is adjacent to x, before or after the toggle. Thus all q target neighbors of the row representing x are distinct vertices of S; call their set S_x. It has size q, leaving |S minus S_x| = (2q-2)-q = q-2.

If a B-vertex b in {u,v} represents a target column, then it is nonadjacent in the target to every other target column. In particular it is nonadjacent to all q selected vertices S_x, which are themselves target columns. Therefore P_b intersect S_x is empty, P_b is a subset of S minus S_x, and hence |P_b| <= q-2. If equality holds, the two sets of size q-2 coincide, so S_x = S minus P_b.

For completeness, the profile cap |P_b| <= q-1 used to define “tight” is itself forced by the root-addition witness for xb: in G+xb, the row x has q-1 other selected neighbors in S, all on the column shore and therefore nonadjacent to the column representing b. Thus P_b avoids those q-1 vertices and has size at most (2q-2)-(q-1) = q-1.

The three consequences follow from the shore relation of the toggled pair. An added edge forces opposite shores; a deleted edge leaves a nonedge, so the endpoints may be on the same shore or opposite nonincident shores, but any tight endpoint must still be a row. This proves the theorem.

## Boundary refinement: a tight row profile must meet a q-2-profile column

Suppose an endpoint u in B is tight, |P_u| = q-1, and the other endpoint v is represented by a target column with |P_v| = q-2. The preceding equality case forces S_x = S minus P_v. The target rows representing x and u are distinct. Their binary-plane incidence words differ on at least two masks, so they have at most q-2 common neighbors among the q columns adjacent to x. In host notation,
`|P_u intersect S_x| = |P_u minus P_v| <= q-2`.
Since |P_u| = q-1, at least one element of P_u lies in P_v. Therefore P_u intersect P_v is nonempty.

Thus a root-containing witness with a tight row endpoint and a q-2-profile column endpoint forces their separator profiles to intersect. In particular, if such a pair has disjoint profiles, an addition witness must avoid x; a deletion witness containing x cannot put the q-2-profile endpoint on the column shore.

## Quantitative row-distance refinement

The same argument gives a stronger bound that depends on the Hamming distance of the two target rows. Let k be the number of binary planes on which the row representing u differs from the row representing x; then k >= 1. In each active plane exactly two of the three mask coordinates change, so u and x have exactly q-2k common neighbors among S_x. Consequently
`|P_u intersect S_x| = q-2k`.

Put R = S minus S_x. Then |R| = q-2 and P_v is a subset of R. If p = |P_v| and r = |P_u intersect P_v|, the part R minus P_v has only q-2-p vertices. Since exactly 2k-1 elements of P_u lie in R, at least
`2k-1-(q-2-p) = p+2k-q+1`
of them must lie in P_v. Therefore
`|P_u intersect P_v| >= max(0, p+2k-q+1)`.

At the boundary p=q-2 this becomes the sharp necessary bound
`|P_u intersect P_v| >= 2k-1`,
not merely nonempty intersection. Thus the farther apart the two target rows x and u are in the binary-plane code, the larger the separator-profile overlap required of the column endpoint v. For p <= q-2k-1 the inequality forces no positive overlap; this identifies exactly where this particular count stops helping.

This is the first point where the target's minimum row distance strengthens the pure cardinality argument. It is still only a necessary pairwise compatibility condition: nonempty intersection does not construct a witness, and disjoint profiles do not rule out a row-row deletion witness.

## What this does and does not resolve

This is a universal restriction for an arbitrary saturated host in the singleton-separator branch, not merely a feature of Agent 67's high-girth construction. It makes a concrete cut in the remaining proof: every tight-tight nonedge needs a root-avoiding addition witness, and every tight-tight edge can use the root only through a row-row deletion witness. The same condition applies to a single tight endpoint paired with any other B-vertex.

It does **not** show that such root-avoiding or row-row witnesses cannot exist. In particular it does not establish that tight-tight pairs exist, nor that all B-B toggles can be forced into the restricted cases. The next useful obligation is to combine these role restrictions with the T_b subset-of-(S minus P_b) coordinate-frame constraints and the pairwise saturation of B, rather than repeat incident-root witness counting. No complete solution or solution-count change is claimed.

## Reproducibility

`sims/root_toggle_profile_agent6.py` checks the exact profile-cap thresholds for all t = 2,...,100, the three-mask binary-plane identity, the resulting row-distance bounds, and the tight/non-tight role table. It is a regression of the finite combinatorial arithmetic only; the proof above is analytic.
