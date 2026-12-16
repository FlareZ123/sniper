# Arbitrary-degree one-step cover-free criterion for three-clique graphs

## Statement

Let (G) be a graph whose vertex set is partitioned into three nonempty cliques (A,B,C). For distinct parts (X,Y), write
[
N_X(y)=N_G(y)cap Xqquad(yin Y).
]
Assume the following two conditions.

**(S) Safe-space condition.** For every part (X) and every pair (u,vin V(G)\setminus X), allowing (u=v),
[
N_X(u)cup N_X(v)\ne X.
]

**(C) Cover-free escape condition.** For every ordering ((X,Y,Z)) of the three distinct parts, every (rin Y), every (cin Y\setminus\{r\}), and every
[
din (Y\setminus\{r\})cup Z,
]
one has
[
N_X(r)\not\subseteq N_X(c)cup N_X(d).
]
In particular, (c=d) is permitted. Thus (C) includes both the case of two cops in (Y\setminus\{r\}) and the case of one cop in (Y\setminus\{r\}) and one in (Z).

Then two cops cannot capture the robber. Consequently, if (G) is connected and its clique-cover number is exactly three, then
[
c(G)=\theta(G)=3.
]

## Proof

Suppose two cops have just moved and the robber is at a vertex (rin Y) that is not occupied or adjacent to either cop. There are two cases.

1. **Neither cop lies in (Y).** Both cops are in (V(G)\setminus Y). By (S), their two neighborhoods in (Y) do not cover (Y). Choose a vertex (r'in Y\setminus(N_Y(c_1)\cup N_Y(c_2))). Since (Y) is a clique, the robber can move from (r) to (r') (or stay if (r'=r)); the new position is safe.

2. **At least one cop lies in (Y).** Since there are three parts and only two cops, some part (X\ne Y) contains no cop. Let (Z) be the remaining part. If both cops lie in (Y), take their vertices as (c,d\in Y\setminus\{r\}). If exactly one lies in (Y), call its vertex (c\in Y\setminus\{r\}), and call the other cop's vertex (d\in Z). Condition (C) gives a vertex
   [
   r'\in N_X(r)\setminus(N_X(c)\cup N_X(d)).
   ]
   The robber moves along the edge (rr'). Because (X) is empty of cops, and (r') is outside the neighborhoods in (X) of both cops, the new position is safe.

A cop cannot move onto the current robber vertex in either case: the current state is safe, so that vertex was outside the closed neighborhoods of the cops before their move. Thus the robber can repeat the strategy indefinitely. Hence (c(G)\ge3).

A cop can be placed in each of the three cliques; after the robber chooses a starting vertex, the cop in its clique can capture it on the first cop move. Hence (c(G)\le3). If the clique-cover number is exactly three, (	heta(G)=3), proving the claim. \(\square\)

## Cyclic specialization

For a cyclic three-part construction with (V_i=\mathbb Z_m) and directed relation sets (D_i\subseteq\mathbb Z_m), put an edge from ((i,x)) to ((i+1,x+d)) for each (d\in D_i), and include all edges within each part. Then
[
N_{V_{i+1}}((i,x))=x+D_i,
\qquad
N_{V_{i-1}}((i,x))=x-D_{i-1}.
]
The safe-space condition (S) is automatic if every (|D_i|\le d) and (2d<m). The cover-free condition (C) becomes the finite set of translate tests
[
D_i\not\subseteq (D_i+s_1)\cup(D_i+s_2)
quad(s_1,s_2\ne0),
]
and
[
D_i\not\subseteq (D_i+s)\cup(-D_{i+1}+t)
quad(s\ne0, t\in\mathbb Z_m),
]
for each (i\pmod 3). These are exact union tests, not merely bounds on maximum pairwise intersections. They can succeed even when a sufficient inequality of the form
(lambda(D_i)+\mu(D_i,-D_{i+1})<|D_i|) fails.

## Status and scope

This is a sufficient one-step robber strategy, not a characterization of all graphs with cop number three. It is intended as an arbitrary-degree extension of the degree-restricted mixed-cover-free tests and as a precise search filter for asymmetric or cyclic three-clique constructions. No new smaller construction is claimed here.
