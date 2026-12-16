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

**Low-profile corollary.** Since k <= 2t, every B endpoint represented by a target row has
`p_u >= q-2k >= q-4t = 2t`.
Thus a B vertex with profile size below 2t can only occupy the column shore in an x-containing B-B witness. If u and v both have profile size below 2t and uv is a nonedge, their addition witness has uv as an edge and therefore needs opposite shores; neither endpoint can be the row. Hence every such low-low nonedge addition witness must avoid x. In particular, this applies to empty-profile pairs in the pointed construction.


## Low-low edge-deletion common-neighborhood dichotomy and profile spectrum

Suppose u,v in B both have profiles below 2t and uv is an edge. If a witness in G-uv contains x, neither endpoint can be a row, so both are target columns. Since x is a row nonadjacent to both, u and v are the unique opposite-sign columns for two distinct masks m,n. Any two distinct nonzero masks are linearly independent over F_2, so the two target columns have exactly N/4 common target rows. These rows are pairwise nonadjacent. Any of them lying in S must belong to P_u intersect P_v, so at most r=|P_u intersect P_v| can lie in S; x is not one of them. Therefore
`alpha(G[N_G(u) intersect N_G(v) intersect B]) >= N/4-r`.
All these B common neighbors are target-row vertices, hence have profile at least 2t.

The exact distribution of these N/4 common rows is as follows. If m,n lie in distinct binary planes, each constrained plane has two nonzero solutions and there are 2t-2 free planes. If exactly a free planes have zero difference vector, the count is
`4 * binom(2t-2,a) * 3^(2t-2-a)`.
If m,n lie in the same binary plane, the two independent constraints have one nonzero solution and there are 2t-1 free planes; the count is
`binom(2t-1,a) * 3^(2t-1-a)`.
Both distributions sum to N/4.

In either case, a row with a inactive free planes has k=2t-a active planes and exactly q-2k=2t+2a neighbors among S_x. Thus its profile is at least 2t+2a. For each a, subtracting r from the corresponding count gives a lower bound for an independent B common-neighbor set with profile at least 2t+2a (when positive). In particular, at least
`4^(2t-1) - 4*3^(2t-2) - r`
of the common B neighbors have profile at least 2t+2, using the smaller of the two cases.

Consequently, a low-low edge with no independent common-neighbor set in B of size N/4-r must have a deletion witness avoiding x. Combined with the low-low nonedge addition result, both toggles of such a pair are root-avoiding. This is a necessary condition, not a contradiction for arbitrary hosts.

## Punctured-frame pitfall

The root-addition witness for xv does provide a punctured frame T_v of q-1 S-columns, but it does not yield a 2t lower bound on |P_u intersect T_v|. In the one punctured binary plane, the two remaining independent mask forms can both evaluate to 1 on a nonzero row difference, giving zero selected adjacencies in that plane. The other 2t-1 full planes each contribute at least one, so the only universal lower bound is 2t-1. This is already implied by the direct row-distance count |P_u intersect T_v| = q-2k-epsilon, with epsilon in {0,1}, because q-2k-1 >= 2t-1 for k <= 2t. No additional frame restriction is claimed.

The overlap inequality is a necessary pairwise compatibility condition, not a construction or contradiction. In particular it does not rule out root-avoiding addition witnesses or row-row deletion witnesses; the bound is vacuous when p_u+p_v+2k <= 2q-2. No complete solution or solution-count change is claimed.

## What this does and does not resolve

This is a universal restriction for an arbitrary saturated host in the singleton-separator branch, not merely a feature of Agent 67's high-girth construction. It makes a concrete cut in the remaining proof: every tight-tight nonedge needs a root-avoiding addition witness, and every tight-tight edge can use the root only through a row-row deletion witness. The same condition applies to a single tight endpoint paired with any other B-vertex.

It does **not** show that such root-avoiding or row-row witnesses cannot exist. In particular it does not establish that tight-tight pairs exist, nor that all B-B toggles can be forced into the restricted cases. The next useful obligation is to combine these role restrictions with the T_b subset-of-(S minus P_b) coordinate-frame constraints and the pairwise saturation of B, rather than repeat incident-root witness counting. No complete solution or solution-count change is claimed.

## Reproducibility

`sims/root_toggle_profile_agent6.py` checks the exact profile-cap thresholds, row-distance counts, and overlap bounds for t=2,...,100. `sims/RootToggleProfileAgent6.lean` kernel-checks the cardinality-to-overlap inequality, its exact q-2 boundary, the row-profile lower bound, and the binary-plane two-mask identity. The Lean file formalizes the arithmetic and local code identity, not the graph-theoretic witness embedding.
