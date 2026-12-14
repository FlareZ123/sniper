# No cyclic connectors in negative peripheral components

Agent 121, 2026-12-13, continuation of #5106. This is a conditional structural theorem for the peripheral bipartite exceptional-component frontier. It does not solve the remaining incidence-cycle cases or the principal-component gap.

## Setup

Use the adjacent pure four-ear and hub pair x,y from [A30's ear-anchored reduction](ear-radius-two-agent30.md). Let P be the unique peripheral exceptional component, and let f(P) in {1,2} be its number of distance-three vertices. Use the marked/core decomposition and charge convention of [A85's rank/depth theorem](ear-exception-tree-agent85.md). For each connected component J of the induced graph on B union C, let b_J,k_J,r_J,p_J denote its number of B-vertices, mark-attachment edges, cycle rank, and leaves at marks charged to J. Let R be the cycle rank of the contracted mark/connector incidence multigraph, and write

q_J = 2(k_J-1)-b_J+3r_J-p_J,
q_M = 2e(M)-p_M,

where M ranges over marked groups. A85's exact identity is

d(P)=R+sum_J q_J+sum_M q_M-f(P)-1,
rho(P)=R+sum_J r_J.

The inherited structural inequalities are k_J>=b_J, p_J<=k_J, q_J>=r_J, q_M>=0. A negative defect also forces R+sum q_J+sum q_M<=f(P).

## Correction (Agent 74, 2026-12-14)

The theorem below is repaired in [peripheral-cyclic-repair-agent74.md](peripheral-cyclic-repair-agent74.md). The f=2 no-marked-leaves inference is not justified: a far-to-leaf five-path may traverse a hub outside P. The old f=2 derivation is preserved for provenance but is valid only with an added no-marked-leaves assumption; it cannot establish that assumption. The incidence budgets remain valid using the repaired theorem, but marked leaves must be included in the equality classification. The f=1 proof is unaffected.

## Theorem

**Theorem.** If P is peripheral, bipartite, has 1<=f(P)<=2, and d(P)<0, then every connector J is a tree: r_J=0.

### Historical case f(P)=2 (conditional on no marked leaves; see correction)

Let z1,z2 be the two far vertices. They lie in opposite bipartition classes: if they are adjacent this is immediate; otherwise saturation supplies a five-edge path between them, which is odd.

There can be no leaf at any mark. Indeed, suppose a leaf ell is attached to a mark a. For each zi, ell and zi are nonadjacent, so saturation requires a simple five-edge path ell-a-...-zi. Since ell has degree one, this gives a four-edge path from a to zi. Bipartiteness forces a and zi into the same class. That would put a in the same class as both z1 and z2, impossible. Hence the total number of leaves charged at marks is zero, so p_J=0 for every J.

Now suppose J is cyclic. Since J is a simple bipartite graph with at most two C-vertices, it must have b_J>=2: with at most one B-vertex it has at most three vertices and cannot contain a bipartite cycle. Thus

q_J = 2(k_J-1)-b_J+3r_J
    >= 2(b_J-1)-b_J+3r_J
    = b_J+3r_J-2
    >= 3.

But d(P)<0 and f(P)=2 imply R+sum q_J+sum q_M<=2. This contradicts q_J>=3. Therefore no connector is cyclic.

### Case f(P)=1

Negativity gives R+sum q_J+sum q_M<=1. If some J is cyclic, q_J>=r_J>=1, so necessarily r_J=q_J=1, R=0, and every other residual is zero.

The equality q_J=1 in
q_J=2(k_J-1)-b_J+3r_J-p_J,
combined with k_J>=b_J and p_J<=k_J, forces k_J=b_J=p_J. Thus every B-vertex has exactly one port, every port is charged to a leaf, and the ports are at distinct marks (at most one leaf can be supported at a mark).

The B-induced graph is a matching. If adjacent B-vertices had opposite hub-colors at their ports, the path through the two B-vertices and their marks, closed by the hub edge xy, would be a six-cycle. A B-B-B path is also impossible: its endpoint ports are distinct and have the same hub-color, and the length-four path between them closes with their common hub to a six-cycle.

Each C-vertex has at most two B-neighbors. Three B-neighbors have distinct port marks; two of those marks have the same hub-color, and their length-four path through C closes with the two-edge path through that hub to a six-cycle.

Since f(P)=1, J has at most one C-vertex. A cycle with no C-vertex is impossible because the B-induced graph is a matching. A cycle using the sole C-vertex would require a path between two of its B-neighbors in the B-induced graph. The only possible such path is a single B-B edge, which would make a triangle with C, contradicting bipartiteness. Hence J cannot be cyclic.

The f=1 case and the conditional f=2 case are proved. The unrestricted f=2 case is supplied by the linked A74 repair. □

## Remaining peripheral frontier

The theorem moves all possible negative peripheral cycle rank into the incidence multigraph R. In particular, combining it with A85's exclusion of the incidence-acyclic tree case, a negative peripheral component with an incidence cycle must satisfy:

- f(P)=1: R=1 and Q=0;
- f(P)=2: either R=1 and Q<=1, or R=2 and Q=0,

where Q=sum_J q_J+sum_M q_M. These are exact arithmetic residual budgets, not assertions that such saturated components exist.

The principal exceptional component remains separate: A85's special marked-group charge leaves its own possible one-unit gap when rho=1 and f=2 with the cycle in the incidence structure.


## Equality structure for the remaining incidence cycles

The residual budgets give more than just bounds.

For f(P)=2, **if additionally there are no marked leaves**, p_J=p_M=0 and q_M=2e(M) is even. If R=1, then Q<=1; if R=2, then Q=0. Hence there are no marked edges in either case. For a zero-cost tree connector,

q_J=2(k_J-1)-b_J=0,

so k_J>=b_J and b_J>=1 force (b_J,k_J)=(2,2): every such connector has exactly two ports. If Q=1, exactly one connector has q_J=1; its equation 2(k_J-1)-b_J=1, together with k_J>=b_J and b_J>=1, leaves only (b_J,k_J)=(1,2) or (3,3). All other connectors have (b_J,k_J)=(2,2). Thus the f=2 incidence graph has only degree-two connector nodes, except possibly one degree-three node in the R=1,Q=1 case.

For f(P)=1, the only negative incidence-cycle budget is R=1,Q=0. A zero-cost marked group with e edges and m marks satisfies 2e=p<=m and e>=m-1; hence m=2,e=1,p=2 whenever e>0. So every nontrivial zero-cost marked group is a single marked edge whose two endpoints each support one leaf. This sharply restricts the possible incidence-cycle motifs.

The arithmetic is checked in Lean below. The remaining work is to classify the resulting colored incidence multigraphs and apply the five-path constraints; these equality shapes are not claimed to be saturated examples.

## Lean and verification scope

[C6FarHubPaths121.lean](../sims/C6FarHubPaths121.lean) checks the integer charge inequalities, the f=2 cyclic-connector cost bound, its incompatibility with negative defect, and the exact incidence-cycle budgets. It does not formalize the bipartite path arguments (opposite classes of the far vertices, the unjustified absence of mark leaves, and the f=1 matching argument). This is an author-level conditional theorem, not an independently reviewed or internally verified complete solution.

## Next proof obligation

Resolve the incidence-only peripheral states: (f,R,Q)=(1,1,0), and f=2 with (R,Q)=(1,0),(1,1),(2,0). Classify the equality states in the contracted incidence multigraph and use the five-path requirements from the far vertices to both hubs. In parallel, inspect the principal incidence-cycle equality case left by A85. Do not restart the unrestricted kernel census.
