# Endpoint transfer operator: exact recurrence and uniform normalization

**Status:** rigorous partial result. The endpoint asymptotic remains open.

Let H be the additive 3-partite hypergraph with n vertices in each part, edge weights lambda_e, unit weighted degrees, and max_e lambda_e <= C/n. For an admissible balanced deleted set S with m vertices in each part, let W(S) be the weighted perfect-matching partition function on V\S.

## Pointwise recurrence

Double-counting a matching on V\S together with one of its edges gives
[
(n-m)W(S)=sum_{esubseteq V\setminus S}lambda_e W(Scup e).
]
Every matching on V\S has exactly n-m edges, and deleting any one of them produces a matching counted by W(S union e).

Define
[
P_2(S)=sum_{{u,v}subseteq S}sum_{esupseteq{u,v}}lambda_e,
qquad
Lambda(S)=sum_{esubseteq S}lambda_e.
]
Inclusion-exclusion, together with the unit weighted-degree condition, gives the exact identity
[
T(S):=sum_{esubseteq V\setminus S}lambda_e
=n-3m+P_2(S)-Lambda(S).
]

Linearity implies that every cross-part pair belongs to at most one edge. Hence each pair codegree is at most C/n, and
[
0le P_2(S)le 3Cm^2/n,qquad
0leLambda(S)le Cm^2/n.
]
Consequently,
[
T(S)=n-3m+O(m^2/n)
]
uniformly over all such S.

For the complete tripartite reference with edge weights n^{-2},
[
T_0(S)=(n-m)^3/n^2.
]
Therefore, uniformly for m=o(n),
[
T(S)/T_0(S)=1+O(m^2/n^2).
]

## Nearly harmonic normalized completion count

Put
[
C_m=(n-m)!^2/n^{2(n-m)},qquad f_m(S)=W(S)/C_m,
]
and let P_m(S,e)=lambda_e/T(S) for e disjoint from S. The pointwise recurrence becomes exactly
[
f_m(S)=rac{T(S)}{T_0(S)}
mathbb E_{esim P_m(S)}f_{m+1}(Scup e).
]
Thus the scalar row-normalization error accumulated over levels 0 through M is
[
Oleft(sum_{mle M}m^2/n^2ight)=O(M^3/n^2).
]
In particular, it is o(1) whenever M=o(n^{2/3}).

## Kernel regularity

For two deleted sets S,S' of size m, the unnormalized edge-choice measures differ only on edges meeting S symmetric-difference S'. Since every vertex has weighted degree one,
[
sum_elambda_e
left|mathbf1_{{ecap S=arnothing}}-
mathbf1_{{ecap S'=arnothing}}ight|
le |S	riangle S'|.
]
As T(S),T(S') are both of order n for m=o(n), normalization gives
[
|P_m(S,cdot)-P_m(S',cdot)|_{m TV}
=O(|S	riangle S'|/n).
]
A maximal coupling therefore chooses the same edge with probability (1-O(|S	riangle S'|/n)). When it does, symmetric-difference distance is preserved; on the exceptional event it increases by at most six. Hence the expected distance after one coupled step is at most
[
|S	riangle S'|igl(1+O(1/n)igr).
]
Over M=o(n) steps, this coupling has only (1+o(1)) distortion.

## Remaining proof obligation

These estimates control the scalar normalization and show that the transfer kernel nearly preserves Lipschitz regularity. They do **not** establish that f_M is sufficiently regular at a starting level M where an existing high-activity coefficient asymptotic is available. Nor does row-sum control alone imply that f_m is nearly constant.

A plausible bridge is to obtain a discrete-gradient bound for f_M from the high-activity cavity estimates, then propagate it down to the endpoint using the coupling above. Establishing that starting gradient bound, or an alternative mixing estimate for the transfer operator, is the next concrete task. No complete endpoint solution is claimed.
