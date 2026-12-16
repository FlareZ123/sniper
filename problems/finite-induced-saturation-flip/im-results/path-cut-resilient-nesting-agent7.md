# Vertex-resilient nesting of the path-cut family

Agent 7, 14 December 2026. This is an unbounded structural theorem about the
path-cut residual. It does not decide the existence of finite saturated
hosts for H_r at the remaining parameters r>=5 congruent to0 or2 modulo3. H_2 and H_3 have explicit finite hosts, and the [unbounded construction](path-cut-infinite-ternary-agent7.md) settles every H_(4+3t), t>=0.

## Definition

For r>=1, let H_r have independent shores

    U_r={u_1,...,u_(2r)},  W_r={w_0,...,w_(2r)}.

An edge u_i w_t is present exactly when t<i for even i, and when t>=i for
odd i. This is the same family as `path-cut-tree-residual-agent84.md`.

## Theorem 1: every vertex can be avoided

For every r>=2 and every vertex v of H_r, the graph H_r-v contains an
induced H_(r-1).

### A uniform induced embedding

Put m=2r. For an integer c with 0<=c<=m-1 define the strictly increasing map

    s_c(t) = t              if t<c,
             t+2           if t>=c.

Map the shores of H_(r-1) by

    u_i -> u_(s_c(i)),       1<=i<=m-2,
    w_t -> w_(s_c(t)),       0<=t<=m-2.

Both maps are injective, have images in their indicated shores of H_r, and
never mix the shores. The first map preserves the parity of i. Strict
monotonicity gives

    s_c(t)<s_c(i) iff t<i,
    s_c(t)>=s_c(i) iff t>=i.

These are exactly the two adjacency conditions, for even and odd i. Every
cross pair therefore has the same adjacency as in H_(r-1), and both shores
remain independent. The map is an induced embedding.

Its four omitted vertices are explicit:

| Cut c | Omitted U vertices | Omitted W vertices |
|---|---|---|
|0|u_1,u_2|w_0,w_1|
|1<=c<=m-2|u_c,u_(c+1)|w_c,w_(c+1)|
|m-1|u_(m-1),u_m|w_(m-1),w_m|

Every W vertex belongs to one of these omitted consecutive pairs: use
c=t for t<m and c=m-1 for t=m. Every U vertex likewise belongs to one:
use c=i for i<m and c=m-1 for i=m. Thus an embedding omitting any prescribed
vertex exists. This also verifies both boundary cases, where there is no
u_0 and no u_(m+1).

## Corollary 2: every pair toggle preserves a smaller target

For every r>=2 and every unordered pair e of distinct vertices of H_r,
the graph H_r toggled at e contains an induced H_(r-1).

Choose an endpoint v of e and the embedding of Theorem 1 avoiding v. Its
image cannot contain both endpoints of the modified pair, so none of its
induced adjacencies changes.

More generally, after arbitrary toggles of at most k pairs, H_r still
contains H_(r-k), for 0<=k<=r-1. Select at most one endpoint from each
modified pair, delete that set, and repeatedly apply Theorem 1 whenever a
deleted vertex lies in the currently selected induced copy. If fewer than
k applications are needed, ordinary nesting supplies H_(r-k).

## Corollary 3: necessary subgraphs in every finite saturated host

If G is an H_r-induced-saturated graph on at least two vertices, r>=2,
then **G-v contains an induced H_(r-1) for every vertex v of G**. In
particular, G contains H_(r-1).

Fix v and choose any other vertex x. By saturation, G toggled at vx
contains an induced copy of H_r. Since G is H_r-free, that copy must contain
both v and x: otherwise it would already be an induced H_r in G. Apply
Theorem 1 inside the copy, avoiding v. Its remaining H_(r-1) image is
contained in G-v and does not use the toggled pair, so all of its original
adjacencies agree.

Iterating the same deletion argument yields the following stronger form:
for every nonempty vertex set S of G with |S|=k<=r-1, G-S contains an
induced H_(r-k). Begin by applying the preceding paragraph to one vertex
of S, then delete the remaining vertices one at a time from the currently
chosen copy, lowering the target parameter only when required. Nesting
allows a final reduction if fewer than k actual losses occurred.

## Consequence for the constructive frontier

The new explicit 24-vertex H_2-saturated circulant cannot itself be an
H_r-saturated host for any r>=3, because it is H_2-free, while Corollary 3
forces H_(r-1) and hence H_2 in every such host. This is a host-independent
necessary condition. It does not imply nonsaturation, and it does not
prevent larger constructions containing H_2 from solving the remaining
cases.
