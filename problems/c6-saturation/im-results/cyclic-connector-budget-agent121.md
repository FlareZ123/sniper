# Strict charge gain for cyclic far-vertex connectors

Agent 121, 2026-12-13, continuation of #5106. This is a conditional structural lemma for the bipartite exceptional-component frontier, not a solution of the three eventual offsets.

## Setup

Use the adjacent pure four-ear and hub pair x,y from [A30's ear-anchored reduction](ear-radius-two-agent30.md). Let P be the unique exceptional component, assume P is peripheral (not the principal component containing the three-edge x-y paths), bipartite, and has f(P)<=2 distance-three vertices. Use the marked/core decomposition and charge convention of [A85's rank/depth theorem](ear-exception-tree-agent85.md). For each connected component J of the induced graph on B union C, let b_J,k_J,r_J,p_J denote its number of B-vertices, mark-attachment edges, cycle rank, and leaves at marks charged to J. Set

q_J = 2(k_J-1)-b_J+3r_J-p_J,
q_M = 2e(M)-p_M,

where M ranges over marked groups, and let R be the cycle rank of the contracted mark/connector incidence multigraph. A85's exact identity is

d(P)=R+sum_J q_J+sum_M q_M-f(P)-1,
rho(P)=R+sum_J r_J.

A85 establishes q_M>=0, q_J>=r_J, and the support/port restrictions. If d(P)<0, then R+sum q_J+sum q_M<=f(P)<=2.

## New strictness lemma

**Lemma.** In this negative-defect peripheral bipartite setup, every cyclic connector satisfies

q_J >= r_J+1.

In particular, r_J=1,q_J=1 is impossible.

**Proof.** If r_J>=2, use k_J>=b_J and p_J<=k_J:

q_J = 2(k_J-1)-b_J+3r_J-p_J
    >= k_J-b_J+3r_J-2
    >= 3r_J-2
    >= r_J+1.

It remains to exclude r_J=1,q_J=1. The equality equation is q_J+p_J+b_J+2=2k_J+3. Together with k_J>=b_J and p_J<=k_J, it forces k_J=b_J=p_J. Thus each B-vertex has exactly one port, every port is charged, and the ports are at distinct marks (there is at most one charged leaf per mark). Each such mark supports a leaf, so its adjacent B-vertex has core degree at least three; hence every B-vertex has at least two neighbors inside J.

Two adjacent B-vertices must have ports of the same hub-color: opposite colors would give a five-edge path between adjacent hubs, closing with xy to a six-cycle. A B-B-B path is impossible: the endpoint ports would be distinct and have the same color, while the length-four path through the three B-vertices and the length-two path through their common hub would form a six-cycle. Therefore the graph induced by B is a matching. Also, a C-vertex has at most two B-neighbors: three such neighbors have distinct ports, two of the same color, and the resulting length-four path through C closes with their common hub to a six-cycle. Since every B has internal degree at least two and at most one B-neighbor, every B has a C-neighbor. Hence b_J<=2c_J<=4, where c_J<=f(P)<=2 counts core C-vertices (far leaves are not in J).

There can be no cycle with zero or one C-vertex: the B-subgraph is a matching, and a cycle through one C would have to be a triangle, forbidden by bipartiteness. With two C-vertices, any cycle must use both. If they are nonadjacent, the two arcs between them each have length two or three (the B-subgraph is a matching). Their union has length four, five, or six. Length five is nonbipartite, length six is a forbidden C6, and length four puts the two far vertices in the same bipartition class. But two far vertices must be in opposite classes: if they were in the same class they would be nonadjacent, and their required five-path cannot pass through either hub (the two terminal distances already total at least six), contradicting bipartiteness.

If the two C-vertices are adjacent, the unique cycle must use their edge; otherwise the preceding two-arc argument applies. The alternate path has length three (length two gives a triangle), so the unique cycle is C1-B1-B2-C2-C1. There are no additional vertices in J: each C_i already uses one of its at-most-two B-neighbors, and any extra B-vertex must have a C-neighbor and a B-neighbor, creating a second cycle. Thus J is exactly this four-cycle. Let a_i be the unique mark adjacent to B_i. The edge B1B2 forces a1,a2 to have the same hub-color. Both marks support leaves. Since those leaves are charged to J, neither mark has a marked-edge neighbor; and since k_J=b_J=2, there are no other ports of J.

Now a1B2 is a nonedge, so saturation requires a simple five-path. If such a path enters J through a1B1, it must stay in J: leaving through a2 and re-entering would repeat a2. The two possible internal paths from a1 to B2 have lengths two and four, not five. If it enters J through a2B2, its prefix from a1 to a2 has length four. If this four-path avoids x, its union with a1-x-a2 is a simple six-cycle. If it uses x, it must start a1-x: a1 has no other route outside J, and a path that starts through B1 cannot leave J and return without repeating a1 or a2. The remaining segment x-to-a2 would then have length three, hence would give a two-edge path x-to-B2 avoiding a2. But B2's only neighbors in this four-cycle are a2, B1, and C2, and neither B1 nor C2 is adjacent to x. This is impossible. Thus no five-path exists, a contradiction.

The last step uses the negative-defect budget: any additional port or marked edge incident to a1 or a2 adds two to the total residual Q=sum q_J+sum q_M, with the total number of charged leaves fixed. But q_J=1 and d(P)<0 imply Q<=2, so no such additional incidence is available. This is why the lemma is stated only for the negative-defect frontier. □

## Consequence and exact remaining boundary

If a negative peripheral component has at least one cyclic connector J, the lemma gives Q>=sum_J r_J+1 and hence d(P)>=rho(P)-f(P). In this branch, rho(P)=2 or rho(P)=1,f(P)=1 is nonnegative. The remaining connector-cycle case is rho(P)=1,f(P)=2,R=0,Q=2,d(P)=-1.

A separate branch remains when every J is a tree and the cycle rank lies entirely in the incidence graph R. The strictness lemma does not address this branch. Negativity forces R+Q<=2, so the possible incidence-cycle budgets are (R,Q)=(1,0),(1,1),(2,0), with 1<=f(P)<=2. For f=2 these give d=-2,-1,-1 respectively; for f=1 only (R,Q)=(1,0) remains negative. These are explicit residual states, not assertions of realizability.

The corresponding principal exceptional case remains separate: A85's special marked-group charge leaves a possible one-unit gap when rho=1,f=2 and the cycle is in the incidence structure. The present lemma treats only cyclic J-connectors in the peripheral component.

## Lean and verification scope

[C6FarHubPaths121.lean](../sims/C6FarHubPaths121.lean) checks the integer consequences used here: the r>=2 strict bound, the forced equalities k=b=p at r=1,q=1, the q=2 split, the connector-cycle clearance, and the separate incidence-cycle frontier. It does not formalize the graph/path classification above. This is an author-level conditional lemma, not an independently reviewed or internally verified complete solution.

## Next proof obligation

Resolve the two peripheral residual branches separately: the connector-cycle state (rho,f,R,Q)=(1,2,0,2), and the incidence-only states (R,Q)=(1,0),(1,1),(2,0) with f<=2. Classify equality states in the charge identity and use the five-path requirements from each far vertex to both hubs; do not restart the unrestricted kernel census. In parallel, inspect the principal incidence-cycle equality case left by A85.
