# R3 missing-edge edge-weight transport (Agent 1)

## Status

Established algebraic structural lemma for the R3 strip. This is a new consequence of the existing angle-count identities; it does **not** by itself exclude the remaining (r=8,9) scalar profiles or solve the cubic-geodetic problem.

## Setup and notation

At a root (x), let (q=q(x)) and (b=b(x)) be the total track-visit and bad-track-visit counts. For each of the three incident edges (e_i), write (a_i=q_i(x)) and (b_i=b_i(x)) for the corresponding missing-edge-angle counts, and (T_i) for the type-10 Q-angle count. The existing angle decomposition gives
[
C_i=q+2b_i+T_i,qquad
sum_i a_i=q,qquad sum_i b_i=b,qquad sum_iT_i=2k,
]
where (C_i) counts F2 Qs using the angle missing (e_i). Hence the total F2-Q incidence at (x) is
[
C=sum_i C_i=3q+2b+2k.
]

For an edge (e=xy), use unprimed quantities at (x), primed quantities at (y), and let (i) denote the angle missing (e). Ordinary track and bad-track incidences transport along (e), as do ordinary F2-Q cycle incidences. Thus
[
q-a_i=q'-a_i',qquad b-b_i=b'-b_i',
qquad C-C_i=C'-C_i'.
]

## Edge invariant

Substitute the total and angle decompositions into the last transport identity:
[
2q+2(b-b_i)+2k-T_i
=
2q'+2(b'-b_i')+2k-T_i'.
]
The bad-track transport identity cancels the middle terms, giving
[
T_i'-T_i=2(q'-q).
]
The track transport identity also gives (a_i'-a_i=q'-q). Therefore
[
oxed{quad w_e:=q(x)-3q_i(x)+T_i(x)
      =q(y)-3q_i(y)+T_i(y).quad}
]
So (w_e) is a well-defined integer attached to the *unoriented edge*, not to a chosen endpoint.

At each vertex,
[
sum_{e
i x}w_e
=3q(x)-3sum_iq_i(x)+sum_iT_i(x)
=oxed{2k}.
]
Consequently the edge weights have total weight
[
sum_{ein E(G)}w_e=nk.
]
This is an exact weighted-degree identity, not an asymptotic estimate.

## Nonnegativity from the trie bound

The existing pair-incidence argument gives, for an angle with (a=q_i(x)),
[
T_ige (r-1)a-q-E_{r-5}(a),
]
where (E_{r-5}(a)) is the depth-((r-5)) trie capacity for mass (a). At each internal trie node the contribution is at most the sum of its child masses, so induction on depth gives
[
E_{r-5}(a)le (r-5)a.
]
It follows that (T_ige4a-q), and hence
[
oxed{quad w_e=q-3a+T_ige a=q_i(x).quad}
]
Applying the same argument at the other endpoint gives (w_ege q_i(y)) as well.

In particular, in the (r=9) branch the established fact that all three root angles are occupied gives (w_ege1) on every edge. In the (r=8) branch it gives (w_ege0), with strict positivity on every edge whose missing-edge angle has a track visit.

## A second edge weighting in the r=9 branch

At r=9 every track is bad, so b=q and c=b+v gives v=c-q; d=q+c is constant. The class-4 and F3 cycle incidences transport across an edge, so c_i'-c_i=c'-c=-(q'-q) and v_i'-v_i=v'-v=-2(q'-q). Since q_i'-q_i=q'-q, the quantity u_e=c_i+v_i+3q_i is endpoint-independent. Its three incident values sum c+v+3q=2d. Since c_i,v_i>=0 and q_i>=1, this is a second positive integer edge weighting of constant weighted degree 2d. The algebra is formalized in TrackEdgeWeight1.lean.

## Lean artifact

`sims/TrackEdgeWeight1.lean` formalizes the transport algebra, the vertex weighted-degree identity, and the conditional trie-to-edge lower bound. The formal file isolates the exact algebraic hypotheses; the graph-theoretic transport identities and the trie-capacity estimate remain mathematical inputs from the cited R3 arguments.

## Why this may matter

The R3 data can now be viewed as a nonnegative integer edge weighting of constant weighted degree (2k), with each edge weight dominating the missing-edge track count at both endpoints. In (r=9), this weighting has full support. This packages the previously vertex-indexed (T_i) data into an edge object and may make global matching, factorization, and cut arguments available.

A direct consequence worth testing is
[
sum_{xyin E(G)}max(q_i(x),q_i(y))le nk,
]
because (w_{xy}) dominates both endpoint angle counts and (sum_e w_e=nk). Since (q_i(y)-q_i(x)=q(y)-q(x)), this is equivalently a total-variation restriction on the vertex function (q):
[
sum_{xyin E(G)}|q(x)-q(y)|le nk.
]
This inequality is exact and may be combined with the eigenfunction relation (Aq=2q+kmathbf1).

## Next mathematical questions

1. Combine the edge invariant with the (r=8,9) scalar survivors, especially the class-4/F3 balance, rather than rerunning the earlier scalar filters.
2. Determine whether the edge-weighted multigraph admits a decomposition whose cycle classes can be identified with the existing F2/F3/class-4 objects.
3. Exploit the total-variation bound together with (Aq=2q+kmathbf1), high girth, and the local angle constraints. Do not treat the edge weighting alone as a contradiction: constant (q) profiles remain possible.
