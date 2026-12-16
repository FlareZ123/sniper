# Laminar four-cut path-resistance lemma

**Status:** proved partial theorem; profile integration and independent review remain outstanding. This does not solve the d=14 nonbacktracking stationary-hitting problem or close its 1,705-profile residual.

## Setup

Let (H) be the quotient multigraph obtained by contracting the components of a forest in a 4-edge-connected core. Each edge of (H) represents an internally edge-disjoint core path of resistance at least (1). Let (T) be a spanning tree of (H). Assume every global minimum cut of (H) (every 4-edge cut) is laminar with every other such cut.

For a non-tree edge (e=uv), write (d=d_T(u,v)) for its distance in (T), and let (R_e) be the effective resistance between (u,v) in (H-e). All resistance statements below remain valid when the quotient edges have resistance greater than (1).

## Theorem

For every non-tree edge (e),
[
R_e geq ho(d):=
egin{cases}
1/3,&d=1,\
1/2,&d=2,\
\lceil d/2\rceil/3,&d\geq3.
end{cases}
]

In particular, (R_e\geq1/2) whenever (e) crosses at least two selected fundamental 4-cuts, and (R_e\geq2/3) whenever it crosses at least three.

### Proof

The fundamental cut of a tree edge (f\in T) is the cut obtained by deleting (f) from (T). The fundamental cuts corresponding to the (d) edges on the (T)-path from (u) to (v) are nested after orienting each toward (u). Each has size exactly (4), and each is crossed by (e).

If (d=1), deleting (e) leaves three edge-disjoint core paths across this cut. Their total conductance is at most (3), so the cutset resistance bound gives (R_e\geq1/3).

Suppose (d=2). Orient the two nested cuts so that their (u)-sides are (A\subsetneq A\cup M), and put (C=V(H)\setminus(A\cup M)). The three regions (A,M,C) are nonempty. Let
[
x=|E(A,M)|,\qquad y=|E(A,C)|,\qquad z=|E(M,C)|.
]
The two 4-cuts give (x+y=4=y+z), hence (x=z). Since (H) is 4-edge-connected, the cut of (M) has size (x+z=2x\geq4), so (x\geq2). Since (e\in E(A,C)), (y\geq1), and therefore (x\leq3). Thus (x\in\{2,3\}) and (y-1=3-x).

Delete (e), contract each of (A,M,C) to one vertex, and replace every remaining crossing path by a unit-resistance edge. These operations can only decrease effective resistance. The resulting three-vertex network has (x) parallel edges on each of (A-M) and (M-C), and (3-x) direct (A-C) edges. Its total (A-C) conductance is at most
[
(3-x)+\frac{x}{2}=3-\frac{x}{2},
]
because the two (x)-edge bundles through (M) are in series. Consequently
[
R_e\geq\frac{1}{3-x/2}=\frac{2}{6-x}\geq\frac12.
]
This part uses only 4-edge-connectivity, not laminarity.

Now suppose (d\geq3). Choose the fundamental cuts at positions (1,3,5,\ldots) along the (T)-path. There are \(\lceil d/2\rceil\) chosen cuts, and any two chosen positions have at least one intermediate tree edge.

We claim that, after deleting (e), the three-edge cutsets belonging to any two chosen cuts are disjoint. Indeed, orient such a pair as (A\subsetneq A\cup M), with nonempty middle region (M), and let (C) be the remaining region. If an edge (f\ne e) crossed both cuts, then (y=|E(A,C)|\geq2). Since both cuts have size (4), the numbers of (A-M) and (M-C) edges are both (4-y). Hence
[
|\delta(M)|=8-2y\leq4.
]
4-edge-connectivity forces equality, so (M) itself defines a 4-edge cut. An intermediate fundamental cut splits (M) into two nonempty parts while also having vertices on both sides outside (M); it therefore crosses (M). This contradicts the assumption that all minimum cuts are laminar. Thus (e) is the only edge crossing both chosen cuts, and their remaining three-edge cutsets are disjoint.

Each chosen cutset separates (u) from (v), has three paths of resistance at least (1), and is edge-disjoint from the others. Nash-Williams' cutset inequality therefore gives
[
R_e\geq\sum_{j=1}^{\lceil d/2\rceil}\frac{1}{3}
=\frac{\lceil d/2\rceil}{3}.
]
This proves the theorem. \(\square\)

## Consequences for leverage

If the omitted path (e) has resistance \(\ell_e\geq1\), its leverage is
[
w_e=\frac{R_e}{\ell_e+R_e}
\geq\frac{\rho(d)}{\ell_e+\rho(d)}.
]
For a unit path this gives (w_e\geq1/3) for (d=2), (w_e\geq2/5) for (d=3,4), and (w_e\geq1/2) for (d=5,6).

In the existing K4 reserve notation, the unit-path threshold is
[
\frac{84}{305}+\frac{3}{80}=\frac{1527}{4880}.
]
The new (d\geq2) unit-path floor (1/3) exceeds this by exactly
[
\frac13-\frac{1527}{4880}=\frac{299}{14640}>0.
]
Thus a unit omitted path crossing at least two selected 4-cuts can pay the full existing (g=3/80) credit without relying on its endpoint-degree/multiplicity estimate. The (d\geq3) floor is stronger still.

## Distance-incidence identity

If (q_4=|E(T)|) selected fundamental cuts all have size (4), then
[
\sum_{f=xy\in E(H)}d_T(x,y)=4q_4.
]
Each tree edge contributes exactly (1), so the non-tree paths satisfy
[
\sum_{e\in E(H)\setminus E(T)}d_T(u_e,v_e)=3q_4.
]
If there are (M_4) omitted paths, their total excess distance above (1) is (3q_4-M_4). This is a useful input for refining the profile checker; it is not by itself enough to determine the distance distribution.

## Scalar-envelope compatibility

The existing virtual-path class envelope uses (a=1/7), (b_0=6/17), (b=3/5), and \(\lambda=43/200\). For a path with (d=2), the new resistance floor is (h=1/2). The conservative bonus
[
B_h=\lambda(h-a)-\frac{1}{1000}
=\frac{1061}{14000}
]
is compatible with the existing class envelope: the (r\geq3) analytic argument still applies because (h\leq b) and (B_h\leq\lambda(h-a)), while the (r=2) endpoint cases are checked exactly in `verify_laminar_four_cut_scalar_agent43.py`. That script checks all 72 (r=2) endpoint assignments and the finite (r=3,4) endpoint tables using rational arithmetic. The Lean file `NBLaminarFourCutAgent43.lean` checks the three-region integer cases and the exact resistance/credit arithmetic.

## What remains open

The current unrestricted checker still leaves 1,705 profiles. It does not retain the individual quotient-tree distances (d_T(u_e,v_e)), so the new floors have not yet been applied to those profiles. The next mathematical step is to refine the K4 reserve using the distance-incidence identity, distinguish unit from special paths, and combine the laminar interval-overlap restriction with the new resistance floors. No complete d=14 solution is claimed, and the distinct complete-solution count is unchanged.
