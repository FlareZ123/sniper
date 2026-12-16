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

## Quantitative row-distance/profile-overlap theorem

The same argument gives a general bound for any root-containing witness in which u is a B endpoint represented by a target row and v is a B endpoint represented by a target column. Let p_u = |P_u|, p_v = |P_v|, and let k be the number of binary planes on which the target row u differs from the row x. Necessarily k >= 1.

The q columns adjacent to x are exactly S_x. In each active plane exactly two of the three mask coordinates change, so the two target rows x and u have exactly q-2k common neighbors among S_x. Therefore `|P_u intersect S_x| = q-2k` and, for R = S minus S_x, `|P_u intersect R| = p_u-q+2k`. Here |R| = q-2.

Because v is a target column, it is nonadjacent to every vertex in S_x, so P_v is a subset of R and p_v <= q-2. The set R minus P_v has only q-2-p_v vertices. At most that many elements of P_u intersect R can avoid P_v. Hence
`|P_u intersect P_v| >= max(0, p_u+p_v+2k-2q+2)`.
Also p_u >= q-2k and p_v <= q-2.

**Exact boundary case p_v=q-2.** Then R=P_v, so
`|P_u intersect P_v| = p_u-q+2k`.
For a tight row endpoint p_u=q-1 this is exactly 2k-1.

**Punctured-frame strengthening from the root-addition witness.** For every v in B, the induced C_t in G+xv has x on the row shore and v on the column shore. The q-1 other neighbors of x in that copy are a set T_v of q-1 vertices in S minus P_v, one mask from each mask except one. In each of the 2t binary planes, T_v contains either all three masks or two independent masks. When p_v=q-2, S minus P_v has exactly q vertices and the B-B witness forces S_x=S minus P_v, so T_v is all but one vertex of S_x. Any row u has at least one adjacency among T_v in each binary plane: a full three-mask plane contributes either three or one, and the punctured plane's two independent masks contribute at least one. Thus
`|P_u intersect T_v| >= 2t`.
If k=2t, then |P_u intersect S_x|=2t, so the omitted vertex of S_x outside T_v cannot be adjacent to u and |P_u intersect T_v|=2t exactly.

These constraints identify where the root can still participate in a B-B witness. They do not prove that the root-avoiding additions or row-row deletions are impossible. The overlap bound is vacuous when p_u+p_v+2k <= 2q-2. No complete solution or solution-count change is claimed.

## What this does and does not resolve

This is a universal restriction for an arbitrary saturated host in the singleton-separator branch, not merely a feature of Agent 67's high-girth construction. It makes a concrete cut in the remaining proof: every tight-tight nonedge needs a root-avoiding addition witness, and every tight-tight edge can use the root only through a row-row deletion witness. The same condition applies to a single tight endpoint paired with any other B-vertex.

It does **not** show that such root-avoiding or row-row witnesses cannot exist. In particular it does not establish that tight-tight pairs exist, nor that all B-B toggles can be forced into the restricted cases. The next useful obligation is to combine these role restrictions with the T_b subset-of-(S minus P_b) coordinate-frame constraints and the pairwise saturation of B, rather than repeat incident-root witness counting. No complete solution or solution-count change is claimed.

## Reproducibility

`sims/root_toggle_profile_agent6.py` checks the exact profile-cap thresholds for all t = 2,...,100, the three-mask binary-plane identity, the resulting row-distance bounds, and the tight/non-tight role table. It is a regression of the finite combinatorial arithmetic only; the proof above is analytic.
